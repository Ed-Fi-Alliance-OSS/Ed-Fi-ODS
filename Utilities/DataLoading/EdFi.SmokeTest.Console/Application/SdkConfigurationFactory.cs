// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Reflection;
using EdFi.LoadTools.ApiClient;
using EdFi.LoadTools.Common;
using EdFi.LoadTools.Engine;
using log4net;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Logging.Abstractions;

namespace EdFi.SmokeTest.Console.Application
{
    public class SdkConfigurationFactory : ISdkConfigurationFactory
    {
        private static readonly ILog Log = LogManager.GetLogger(typeof(SdkConfigurationFactory));

        private readonly Type _configType;
        private readonly IOAuthTokenHandler _tokenHandler;
        private readonly IServiceProvider _serviceProvider;
        private readonly bool _isHostConfiguration;
        public object SdkConfig;

        public SdkConfigurationFactory(IApiConfiguration apiConfiguration,
                                       ISdkLibraryConfiguration sdkLibraryConfiguration, IOAuthTokenHandler tokenHandler)
        {
            _tokenHandler = tokenHandler;

            var sdkGenerationBasePath = sdkLibraryConfiguration.Path;

            // The data-management API URL. In -b mode Program resolves it from the version endpoint's
            // "dataManagementApi" (ODS/API advertises ".../data/v3/", DMS ".../data"); in legacy mode it is
            // the -a value. Both SDK generators build request URLs from it, so it is used as advertised.
            var owinServerUrl = apiConfiguration.Url;

            // New-generator SDKs ship Client.HostConfiguration (DI-based); old-generator SDKs ship
            // only Client.Configuration. Probe for the new type first and select the mode by which
            // type is present - do NOT rely on catching exceptions for control flow.
            var hostConfigurationName =
                $"{sdkLibraryConfiguration.SdkNamespacePrefix}.{EdFiConstants.SdkConfigurationClassName}";
            var hostConfigType = TryGetTypeFromAssembly(sdkGenerationBasePath, hostConfigurationName);

            if (hostConfigType != null)
            {
                _isHostConfiguration = true;
                _configType = hostConfigType;
                _serviceProvider = ConfigureHostConfiguration(sdkGenerationBasePath, owinServerUrl);
            }
            else
            {
                // Pre-net10 (old-generator) fallback: construct Client.Configuration directly.
                _isHostConfiguration = false;

                var legacyConfigurationName =
                    $"{sdkLibraryConfiguration.SdkNamespacePrefix}.{EdFiConstants.SdkConfigurationClassNameLegacy}";
                _configType = GetTypeFromAssembly(sdkGenerationBasePath, legacyConfigurationName);

                var defaultHeader = new Dictionary<string, string>
                {
                    { "Content-Type", "application/json" }
                };

                // 4-arg ctor: (defaultHeaders, apiKey, apiKeyPrefix, basePath). The old-generator SDK's
                // operation paths OMIT the /data/v3 segment - they look like "/ed-fi/schools", not
                // "/data/v3/ed-fi/schools" - so the base path must already be the data-management API
                // URL (e.g. http://localhost:8765/data/v3), not the server root. Program resolves
                // OdsApi:ApiUrl from the version endpoint's "dataManagementApi" to exactly that URL and
                // surfaces it here as apiConfiguration.Url, so it is passed through as-is. Do NOT
                // normalize it back to the server root.
                object[] args =
                {
                    defaultHeader, new Dictionary<string, string>(), new Dictionary<string, string>(), owinServerUrl
                };

                SdkConfig = Activator.CreateInstance(_configType, args);
            }
        }

        public object SdkConfiguration
        {
            get
            {
                if (_isHostConfiguration)
                {
                    // Return the service provider for API instantiation (DI path).
                    return _serviceProvider;
                }

                // Old-generator path: set the bearer token on the Configuration and return it.
                var accessTokenProperty = _configType.GetProperty(EdFiConstants.AccessToken);
                var token = _tokenHandler.GetBearerToken();

                accessTokenProperty?.SetValue(SdkConfig, token);

                return SdkConfig;
            }
        }

        private IServiceProvider ConfigureHostConfiguration(string sdkGenerationBasePath, string owinServerUrl)
        {
            // Configure service collection for DI
            var services = new ServiceCollection();

            // Add logging
            services.AddSingleton<ILoggerFactory>(NullLoggerFactory.Instance);
            services.AddSingleton(typeof(ILogger<>), typeof(NullLogger<>));

            // Register the OAuth token handler as singleton
            services.AddSingleton(_tokenHandler);

            // Get the SDK assembly
            var sdkAssembly = Assembly.LoadFrom(sdkGenerationBasePath);

            // Register IOAuthTokenHandler so it can be used by TokenProvider
            services.AddSingleton(_tokenHandler);

            // Create and register TokenProvider that gets tokens from IOAuthTokenHandler
            var tokenProvider = TokenProviderFactory.CreateTokenProvider(sdkAssembly, _tokenHandler);
            if (tokenProvider != null)
            {
                var tokenProviderType = tokenProvider.GetType().BaseType;
                services.AddSingleton(tokenProviderType, tokenProvider);
            }

            // Create HostConfiguration instance and use its proper methods
            var hostConfiguration = Activator.CreateInstance(_configType, new object[] { services });

            // Call AddApiHttpClients with our HTTP client configuration
            var addApiHttpClientsMethod = _configType.GetMethod("AddApiHttpClients");
            if (addApiHttpClientsMethod != null)
            {
                // Create delegate for configuring HttpClient
                var baseAddress = CreateSdkBaseAddress(owinServerUrl);
                Log.Info($"SDK base address: {baseAddress}");

                Action<HttpClient> configureClient = (client) =>
                {
                    client.BaseAddress = baseAddress;
                };

                // Call AddApiHttpClients(configureClient, null)
                var parameters = addApiHttpClientsMethod.GetParameters();
                if (parameters.Length == 2)
                {
                    hostConfiguration = addApiHttpClientsMethod.Invoke(hostConfiguration, new object[] { configureClient, null });
                }
            }

            // Build the service provider AFTER calling AddApiHttpClients
            var serviceProvider = services.BuildServiceProvider();
            SdkConfig = hostConfiguration;

            return serviceProvider;
        }

        /// <summary>
        ///     Builds the new-generator SDK's HttpClient BaseAddress from the data-management API URL as the
        ///     API advertises it. The SDK constructs request URLs by concatenating BaseAddress.AbsolutePath with
        ///     operation paths like "/ed-fi/...", so only a trailing slash is removed (otherwise
        ///     "/data/v3//ed-fi/..."); no path segment is added or replaced, which keeps the tool working
        ///     against any data-path convention (ODS/API "/data/v3", DMS "/data", virtual directories).
        /// </summary>
        public static Uri CreateSdkBaseAddress(string dataManagementApiUrl)
        {
            var baseUri = new Uri(dataManagementApiUrl);

            return new UriBuilder(baseUri) { Path = baseUri.AbsolutePath.TrimEnd('/') }.Uri;
        }

        private static Type TryGetTypeFromAssembly(string sdkAssemblyPath, string typeToRetrieve)
        {
            var assembly = Assembly.LoadFrom(sdkAssemblyPath);

            return assembly.GetExportedTypes()
                .FirstOrDefault(type => type.FullName != null && type.FullName.Contains(typeToRetrieve));
        }

        private static Type GetTypeFromAssembly(string sdkAssemblyPath, string typeToRetrieve)
        {
            var configType = TryGetTypeFromAssembly(sdkAssemblyPath, typeToRetrieve);

            if (configType == null)
            {
                // LoadFrom returns the already-loaded assembly, so this is cheap on the failure path.
                var assembly = Assembly.LoadFrom(sdkAssemblyPath);

                var availableTypes = string.Join(Environment.NewLine,
                    assembly.GetExportedTypes()
                        .Where(t => t.FullName != null && t.Namespace != null && t.Namespace.Contains("Client"))
                        .Select(t => $"  - {t.FullName}")
                        .OrderBy(s => s));

                throw new InvalidOperationException(
                    $"Could not find type '{typeToRetrieve}' in assembly '{sdkAssemblyPath}'.{Environment.NewLine}" +
                    $"Assembly: {assembly.FullName}{Environment.NewLine}" +
                    $"Available types in 'Client' namespace:{Environment.NewLine}{availableTypes}");
            }

            return configType;
        }
    }
}
