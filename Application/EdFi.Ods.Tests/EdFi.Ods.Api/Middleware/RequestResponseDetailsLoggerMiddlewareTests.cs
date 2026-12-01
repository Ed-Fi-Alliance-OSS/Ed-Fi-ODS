// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Api.Middleware;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Database;
using EdFi.Ods.Common.ProblemDetails;
using FakeItEasy;
using log4net;
using log4net.Appender;
using log4net.Core;
using log4net.Repository.Hierarchy;
using Microsoft.AspNetCore.Http;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Middleware;

[TestFixture]
[NonParallelizable]
public class RequestResponseDetailsLoggerMiddlewareTests
{
    private const string ContentLoggerName = "RequestResponseContentLogger";

    // Each simulated request carries the connection string of its own ODS instance, the way the
    // ODS instance context flows with the request in the API
    private readonly AsyncLocal<string> _currentOdsConnectionString = new();

    private Logger _contentLogger;
    private RecordingAdoNetAppender _appender;
    private MemoryAppender _middlewareLogAppender;
    private Logger _middlewareLogger;

    [SetUp]
    public void SetUp()
    {
        var hierarchy = (Hierarchy)LogManager.GetRepository(typeof(RequestResponseDetailsLoggerMiddleware).Assembly);
        LogManager.GetAllRepositories().First().ShouldBeSameAs(hierarchy);

        _contentLogger = (Logger)hierarchy.GetLogger(ContentLoggerName);
        _contentLogger.RemoveAllAppenders();
        _contentLogger.Additivity = false;
        _contentLogger.Level = Level.Debug;

        _middlewareLogAppender = new MemoryAppender();
        _middlewareLogger = (Logger)hierarchy.GetLogger(typeof(RequestResponseDetailsLoggerMiddleware).FullName);
        _middlewareLogger.RemoveAllAppenders();
        _middlewareLogger.Additivity = false;
        _middlewareLogger.Level = Level.All;
        _middlewareLogger.AddAppender(_middlewareLogAppender);

        hierarchy.Configured = true;
    }

    [TearDown]
    public void TearDown()
    {
        _contentLogger.RemoveAllAppenders();
        _middlewareLogger.RemoveAllAppenders();
    }

    private void UseContentAppender(int bufferSize)
    {
        _appender = new RecordingAdoNetAppender { BufferSize = bufferSize };
        _appender.ActivateOptions();
        _contentLogger.AddAppender(_appender);
    }

    private RequestResponseDetailsLoggerMiddleware CreateMiddleware(int logRequestResponseContentForMinutes = 10)
    {
        var connectionStringProvider = A.Fake<IOdsDatabaseConnectionStringProvider>();
        A.CallTo(() => connectionStringProvider.GetConnectionString()).ReturnsLazily(() => _currentOdsConnectionString.Value);

        return new RequestResponseDetailsLoggerMiddleware(
            new ReverseProxySettings(false, null, null),
            logRequestResponseContentForMinutes,
            A.Fake<IEdFiProblemDetailsProvider>(),
            connectionStringProvider);
    }

    private async Task SendRequest(
        RequestResponseDetailsLoggerMiddleware middleware,
        string odsConnectionString,
        string requestBody,
        Func<Task> whileProcessing = null)
    {
        _currentOdsConnectionString.Value = odsConnectionString;

        var context = new DefaultHttpContext();
        context.Request.Method = "POST";
        context.Request.Scheme = "https";
        context.Request.Host = new HostString("localhost");
        context.Request.Path = "/data/v3/ed-fi/students";
        context.Request.Body = new MemoryStream(Encoding.UTF8.GetBytes(requestBody));
        context.Response.Body = new MemoryStream();

        await middleware.InvokeAsync(
            context,
            async ctx =>
            {
                if (whileProcessing != null)
                {
                    await whileProcessing();
                }

                ctx.Response.StatusCode = StatusCodes.Status201Created;
            });
    }

    [Test]
    public async Task Concurrent_requests_to_different_ODS_instances_are_logged_to_their_own_databases()
    {
        UseContentAppender(bufferSize: 1);
        var middleware = CreateMiddleware();

        var firstRequestStarted = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        var releaseFirstRequest = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);

        var firstRequest = Task.Run(
            () => SendRequest(
                middleware,
                "Database=EdFi_Ods_A",
                "student from instance A",
                async () =>
                {
                    firstRequestStarted.SetResult();
                    await releaseFirstRequest.Task;
                }));

        await firstRequestStarted.Task;

        // A second request to another ODS instance completes while the first one is still running
        await Task.Run(() => SendRequest(middleware, "Database=EdFi_Ods_B", "student from instance B"));

        releaseFirstRequest.SetResult();
        await firstRequest;

        _appender.Written.ShouldBe(
            [
                ("Database=EdFi_Ods_B", "student from instance B"),
                ("Database=EdFi_Ods_A", "student from instance A")
            ],
            ignoreOrder: true);
    }

    [Test]
    public async Task Buffered_entries_are_written_to_the_database_of_the_request_they_came_from()
    {
        UseContentAppender(bufferSize: 10);
        var middleware = CreateMiddleware();

        await SendRequest(middleware, "Database=EdFi_Ods_A", "student from instance A");
        await SendRequest(middleware, "Database=EdFi_Ods_B", "student from instance B");

        _appender.Flush();

        _appender.Written.ShouldBe(
            [
                ("Database=EdFi_Ods_A", "student from instance A"),
                ("Database=EdFi_Ods_B", "student from instance B")
            ],
            ignoreOrder: true);
    }

    [Test]
    public async Task Requests_to_the_same_ODS_instance_share_the_database_connection()
    {
        UseContentAppender(bufferSize: 1);
        var middleware = CreateMiddleware();

        await SendRequest(middleware, "Database=EdFi_Ods_A", "first");
        await SendRequest(middleware, "Database=EdFi_Ods_A", "second");

        _appender.Written.ShouldBe(
        [
            ("Database=EdFi_Ods_A", "first"),
            ("Database=EdFi_Ods_A", "second")
        ]);

        _appender.ConnectionsCreated.ShouldBe(["Database=EdFi_Ods_A"]);
    }

    [Test]
    public void A_warning_is_logged_when_request_and_response_content_logging_is_enabled()
    {
        UseContentAppender(bufferSize: 1);

        CreateMiddleware(logRequestResponseContentForMinutes: 15);

        var warning = _middlewareLogAppender.GetEvents().ShouldHaveSingleItem();
        warning.Level.ShouldBe(Level.Warn);
        warning.RenderedMessage.ShouldContain("15 minutes");
        warning.RenderedMessage.ShouldContain("ODS database");
    }

    [Test]
    public void No_warning_is_logged_when_request_and_response_content_logging_is_disabled()
    {
        UseContentAppender(bufferSize: 1);

        CreateMiddleware(logRequestResponseContentForMinutes: 0);

        _middlewareLogAppender.GetEvents().ShouldBeEmpty();
    }

    [Test]
    public async Task Nothing_is_written_to_the_database_when_request_and_response_content_logging_is_disabled()
    {
        UseContentAppender(bufferSize: 1);
        var middleware = CreateMiddleware(logRequestResponseContentForMinutes: 0);

        await SendRequest(middleware, "Database=EdFi_Ods_A", "student from instance A");

        _appender.Written.ShouldBeEmpty();
    }

    /// <summary>
    /// An <see cref="AdoNetAppender"/> that records which database each entry would be written to, instead of
    /// writing to a database.
    /// </summary>
    private class RecordingAdoNetAppender : AdoNetAppender
    {
        private readonly object _lock = new();

        public List<(string ConnectionString, string RequestBody)> Written { get; } = new();

        public List<string> ConnectionsCreated { get; } = new();

        protected override Type ResolveConnectionType() => typeof(RecordingConnection);

        protected override IDbConnection CreateConnection(Type connectionType, string connectionString)
        {
            lock (_lock)
            {
                if (!string.IsNullOrEmpty(connectionString))
                {
                    ConnectionsCreated.Add(connectionString);
                }
            }

            return new RecordingConnection { ConnectionString = connectionString };
        }

        protected override void SendBuffer(LoggingEvent[] events)
        {
            lock (_lock)
            {
                foreach (var loggingEvent in events)
                {
                    Written.Add((Connection?.ConnectionString, loggingEvent.LookupProperty("RequestBody") as string));
                }
            }
        }
    }

    private class RecordingConnection : IDbConnection
    {
        public string ConnectionString { get; set; }

        public int ConnectionTimeout => 0;

        public string Database => null;

        public ConnectionState State { get; private set; }

        public IDbTransaction BeginTransaction() => throw new NotSupportedException();

        public IDbTransaction BeginTransaction(IsolationLevel il) => throw new NotSupportedException();

        public void ChangeDatabase(string databaseName) => throw new NotSupportedException();

        public void Close() => State = ConnectionState.Closed;

        public IDbCommand CreateCommand() => throw new NotSupportedException();

        public void Open() => State = ConnectionState.Open;

        public void Dispose() => Close();
    }
}
