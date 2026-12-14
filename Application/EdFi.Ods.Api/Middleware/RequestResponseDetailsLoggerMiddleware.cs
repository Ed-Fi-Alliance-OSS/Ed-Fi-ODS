// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.IO;
using System.Linq;
using System.Net;
using System.Threading.Tasks;
using EdFi.Ods.Api.Extensions;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Database;
using EdFi.Ods.Common.ProblemDetails;
using log4net;
using log4net.Appender;
using Microsoft.AspNetCore.Http;

namespace EdFi.Ods.Api.Middleware
{
    public class RequestResponseDetailsLoggerMiddleware : IMiddleware
    {
        private const string RequestResponseDetailsLoggerName = "RequestResponseDetailsLogger";
        private const string RequestResponseContentLoggerName = "RequestResponseContentLogger";

        private static readonly ILog _logger = LogManager.GetLogger(typeof(RequestResponseDetailsLoggerMiddleware));

        // The database appender belongs to the process-wide log4net repository and is shared by every request, so
        // pointing it at the request's ODS database and writing the entry must happen together. The lock is static
        // so that this holds even if more than one instance of the middleware is created.
        private static readonly object _databaseAppenderLock = new();

        private readonly ReverseProxySettings _reverseProxySettings;
        private readonly IEdFiProblemDetailsProvider _problemDetailsProvider;
        private readonly IOdsDatabaseConnectionStringProvider _connectionStringProvider;
        private readonly DateTime _logRequestResponseContentUntil;
        private volatile bool _logRequestResponseContent;
        private ILog _requestResponseDetailsLogger;
        private ILog _requestResponseContentLogger;

        public RequestResponseDetailsLoggerMiddleware(
            ReverseProxySettings reverseProxySettings,
            int logRequestResponseContentForMinutes,
            IEdFiProblemDetailsProvider problemDetailsProvider,
            IOdsDatabaseConnectionStringProvider connectionStringProvider)
        {
            _reverseProxySettings = reverseProxySettings;
            _problemDetailsProvider = problemDetailsProvider;
            _connectionStringProvider = connectionStringProvider;

            if (logRequestResponseContentForMinutes <= 0)
            {
                return;
            }

            if (!TryGetContentDatabaseAppender(out var contentDatabaseAppender))
            {
                _logger.Warn(
                    $"LogRequestResponseContentForMinutes is set, but request and response bodies will not be logged: the {RequestResponseContentLoggerName} logger must have exactly one appender, an AdoNetAppender.");

                return;
            }

            // The appender opens a connection when it is pointed at another ODS database. Without this, a failed open
            // (e.g. a database that is briefly unavailable) would stop the logging to that database until the
            // appender is pointed at another one.
            contentDatabaseAppender.ReconnectOnError = true;

            _logRequestResponseContent = true;
            _logRequestResponseContentUntil = DateTime.UtcNow.AddMinutes(logRequestResponseContentForMinutes);

            _logger.Warn(
                $"Request and response bodies for /data and /composites, which can include student data, will be written to each request's ODS database for {logRequestResponseContentForMinutes} minutes, until {_logRequestResponseContentUntil:yyyy-MM-dd HH:mm:ss} UTC (LogRequestResponseContentForMinutes). Use this only for debugging, and delete the logged entries when done. The {RequestResponseContentLoggerName} appender's table must exist in every ODS database, its connection string is replaced with the request's ODS connection string, and it must not be attached to any other logger.");
        }

        public async Task InvokeAsync(HttpContext context, RequestDelegate next)
        {
            if (_logRequestResponseContent && DateTime.UtcNow > _logRequestResponseContentUntil)
            {
                EndRequestResponseContentLogging();
            }

            if (_logRequestResponseContent)
            {
                context.Request.EnableBuffering();
                string requestBodyContent = await GetRequestBodyContent();

                var originalResponseBodyStream = context.Response.Body;
                context.Response.Body = new MemoryStream();

                await next(context);

                string responseBodyContent = await GetResponseBodyContent(originalResponseBodyStream);

                AddLoggerDetailProperties(context.Request.Method, context.Response.StatusCode, context);
                AddLoggerContentProperties(requestBodyContent, responseBodyContent, context);

                try
                {
                    lock (_databaseAppenderLock)
                    {
                        if (TryGetContentDatabaseAppender(out var contentDatabaseAppender))
                        {
                            PointAtTheRequestOdsDatabase(contentDatabaseAppender);

                            switch (context.Response.StatusCode)
                            {
                                case StatusCodes.Status500InternalServerError:
                                    if (context.Items["Exception"] is Exception exception)
                                        LogRequestResponseContentOnException(exception);
                                    break;
                                case >= StatusCodes.Status400BadRequest:
                                    LogRequestResponseContentInfo(context);
                                    break;
                                default:
                                    LogRequestResponseContentDebug(context);
                                    break;
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    // The response has already been sent; the request details are still logged below
                    _logger.Warn("The request and response bodies were not logged to the ODS database.", ex);
                }
            }
            else
            {
                await next(context);
                AddLoggerDetailProperties(context.Request.Method, context.Response.StatusCode, context);
            }

            switch (context.Response.StatusCode)
            {
                case StatusCodes.Status500InternalServerError:
                    if (context.Items["Exception"] is Exception exception)
                        LogRequestResponseDetailsOnException(exception);
                    break;
                case >= StatusCodes.Status400BadRequest:
                    LogRequestResponseDetailsInfo(context);
                    break;
                default:
                    LogRequestResponseDetailsDebug(context);
                    break;
            }

            void PointAtTheRequestOdsDatabase(AdoNetAppender adoNetAppender)
            {
                var connectionString = _connectionStringProvider.GetConnectionString();

                if (adoNetAppender.ConnectionString == connectionString)
                    return;

                // Write the buffered entries to the database they came from before switching databases
                adoNetAppender.Flush();
                adoNetAppender.ConnectionString = connectionString;
                adoNetAppender.ActivateOptions();
            }

            async Task<string> GetRequestBodyContent()
            {
                context.Request.Body.Position = 0;
                var requestBody = await new StreamReader(context.Request.Body).ReadToEndAsync();
                context.Request.Body.Position = 0;

                return requestBody;
            }

            async Task<string> GetResponseBodyContent(Stream originalBodyStream)
            {
                context.Response.Body.Position = 0;
                var responseBody = await new StreamReader(context.Response.Body).ReadToEndAsync();
                context.Response.Body.Position = 0;

                await context.Response.Body.CopyToAsync(originalBodyStream);
                context.Response.Body = originalBodyStream;

                return responseBody;
            }
        }

        private void EndRequestResponseContentLogging()
        {
            lock (_databaseAppenderLock)
            {
                if (!_logRequestResponseContent)
                {
                    return;
                }

                _logRequestResponseContent = false;

                // Write the buffered entries now instead of when the appender is closed
                if (TryGetContentDatabaseAppender(out var contentDatabaseAppender))
                {
                    contentDatabaseAppender.Flush();
                }
            }

            _logger.Warn("Request and response bodies are no longer logged (LogRequestResponseContentForMinutes has elapsed).");
        }

        private static string TryGetStatusCodeDescription(int statusCode)
        {
            var httpStatusCodeParsed = Enum.TryParse(statusCode.ToString(), out HttpStatusCode httpStatusCode);

            return httpStatusCodeParsed
                ? httpStatusCode.ToString()
                : "Unknown";
        }

        private void LogRequestResponseContentInfo(HttpContext context)
        {
            RequestResponseContentLogger.Info(TryGetStatusCodeDescription(context.Response.StatusCode));
        }

        private void LogRequestResponseContentDebug(HttpContext context)
        {
            if (!RequestResponseContentLogger.IsDebugEnabled)
                return;

            RequestResponseContentLogger.Debug(TryGetStatusCodeDescription(context.Response.StatusCode));
        }

        private void LogRequestResponseContentOnException(Exception exception)
        {
            var problemDetails = _problemDetailsProvider.GetProblemDetails(exception);

            RequestResponseContentLogger.Error(problemDetails, exception);
        }

        private void LogRequestResponseDetailsInfo(HttpContext context)
        {
            // Check the Appender exists to avoid duplicated log messages on both controller(root) and detailed loggers
            if (!RequestResponseDetailsFileAppenderExists())
                return;

            RequestResponseDetailsLogger.Info(TryGetStatusCodeDescription(context.Response.StatusCode));
        }

        private void LogRequestResponseDetailsDebug(HttpContext context)
        {
            // Check the Appender exists to avoid duplicated log messages on both controller(root) and detailed loggers
            if (!RequestResponseDetailsFileAppenderExists() ||
                !RequestResponseDetailsLogger.IsDebugEnabled)
                return;

            RequestResponseDetailsLogger.Debug(TryGetStatusCodeDescription(context.Response.StatusCode));
        }

        private void LogRequestResponseDetailsOnException(Exception exception)
        {
            // Check the Appender exists to avoid duplicated log messages on both controller(root) and detailed loggers
            if (!RequestResponseDetailsFileAppenderExists())
                return;

            var problemDetails = _problemDetailsProvider.GetProblemDetails(exception);
            string logMessage = string.Concat("Detail: ", problemDetails.Detail, ", Errors: ", string.Join(' ', problemDetails.Errors ?? Array.Empty<string>()));

            RequestResponseDetailsLogger.Error(logMessage, exception);
        }

        protected ILog RequestResponseDetailsLogger
        {
            get => _requestResponseDetailsLogger ??= LogManager.GetLogger(RequestResponseDetailsLoggerName);
        }

        protected ILog RequestResponseContentLogger
        {
            get => _requestResponseContentLogger ??= LogManager.GetLogger(RequestResponseContentLoggerName);
        }

        private void AddLoggerDetailProperties(string requestMethod, int responseCode, HttpContext context)
        {
            LogicalThreadContext.Properties["RequestUrl"] = context.Request.ResourceUri(_reverseProxySettings);
            LogicalThreadContext.Properties["RequestMethod"] = requestMethod;
            LogicalThreadContext.Properties["ResponseCode"] = responseCode;
        }

        private void AddLoggerContentProperties(string requestBodyContent, string responseBodyContent, HttpContext context)
        {
            LogicalThreadContext.Properties["RequestUrlWithQueryString"] = $"{context.Request.ResourceUri(_reverseProxySettings)}{context.Request.QueryString}";
            LogicalThreadContext.Properties["RequestBody"] = requestBodyContent;
            LogicalThreadContext.Properties["ResponseBody"] = responseBodyContent;
        }

        private static AppenderCollection GetAppenders(string loggerName)
            => ((log4net.Repository.Hierarchy.Logger)LogManager.GetAllRepositories().FirstOrDefault()?.GetLogger(loggerName))?.Appenders;

        private static bool RequestResponseDetailsFileAppenderExists()
            => (GetAppenders(RequestResponseDetailsLoggerName)?.OfType<FileAppender>() ?? Array.Empty<FileAppender>()).Any();

        private static bool TryGetContentDatabaseAppender(out AdoNetAppender appender)
        {
            var appenders = GetAppenders(RequestResponseContentLoggerName);

            appender = appenders?.Count == 1 ? appenders[0] as AdoNetAppender : null;

            return appender != null;
        }
    }
}
