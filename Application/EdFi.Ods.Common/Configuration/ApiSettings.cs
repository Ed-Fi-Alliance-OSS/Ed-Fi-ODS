// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Linq;
using EdFi.Common.Configuration;
using EdFi.Common.Extensions;

namespace EdFi.Ods.Common.Configuration
{
    public class ApiSettings
    {
        private readonly Lazy<DatabaseEngine> _databaseEngine;
        private string _odsContextRoutePath;
        private string[] _odsContextRouteTemplateKeys;
        private string _odsConnectionStringEncryptionKey;
        private Lazy<byte[]> _odsConnectionStringEncryptionKeyBytes;

        public ApiSettings()
        {
            _databaseEngine = new Lazy<DatabaseEngine>(() => DatabaseEngine.TryParseEngine(Engine));
            _odsConnectionStringEncryptionKeyBytes = new Lazy<byte[]>(GetEncryptionKeyBytes);
        }

        public int BearerTokenTimeoutMinutes { get; set; } = 60;
        
        public int BearerTokenPerClientLimit { get; set; } = 15;

        public int DefaultPageSizeLimit { get; set; } = 500;

        public int? DefaultPageSize { get; set; }

        public int DefaultPartitionCount { get; set; } = 10;

        public int LogRequestResponseContentForMinutes { get; set; } = 0;

        public string Engine { get; set; }

        public bool PlainTextSecrets { get; set; }

        public int[] Years { get; set; }

        public List<ScheduledJobSettings> ScheduledJobs { get; set; } = new();

        public List<string> ExcludedExtensions { get; set; } = new();

        public bool? UseReverseProxyHeaders { get; set; }

        public string OverrideForForwardingHostServer { get; set; }

        public int? OverrideForForwardingHostPort { get; set; }

        /// <summary>
        /// Origins (e.g. "https://swagger.example.org") allowed to make cross-origin requests to the API. When empty,
        /// requests from any origin are allowed.
        /// </summary>
        public List<string> CorsAllowedOrigins { get; set; } = new();

        /// <summary>
        /// IP addresses of the reverse proxies whose X-Forwarded-* headers are trusted when
        /// <see cref="UseReverseProxyHeaders"/> is enabled. When neither this nor <see cref="KnownNetworks"/>
        /// is set, the headers are accepted from any client.
        /// </summary>
        public List<string> KnownProxies { get; set; } = new();

        /// <summary>
        /// Networks (in CIDR notation, e.g. "10.0.0.0/8") of the reverse proxies whose X-Forwarded-* headers are
        /// trusted when <see cref="UseReverseProxyHeaders"/> is enabled. When neither this nor
        /// <see cref="KnownProxies"/> is set, the headers are accepted from any client.
        /// </summary>
        public List<string> KnownNetworks { get; set; } = new();

        /// <summary>
        /// Adds the X-Content-Type-Options and X-Frame-Options headers to every response. Enabled by default.
        /// </summary>
        public bool EnableSecurityHeaders { get; set; } = true;

        /// <summary>
        /// Redirects HTTP GET and HEAD requests to HTTPS (307 Temporary Redirect), and rejects other HTTP requests with
        /// a 400 Bad Request, so that a client that sends data over HTTP is told to use HTTPS instead of silently
        /// resending it. The health check endpoint is not affected. Disabled by default, because the API is usually
        /// hosted behind a reverse proxy or IIS that already does this.
        /// </summary>
        /// <remarks>
        /// Behind a reverse proxy that terminates TLS, also enable <see cref="UseReverseProxyHeaders"/> and make sure
        /// the proxy is trusted (see <see cref="KnownProxies"/> and <see cref="KnownNetworks"/>); otherwise every
        /// request is seen as HTTP and is redirected again. The redirect uses <see cref="OverrideForForwardingHostServer"/>
        /// when set, otherwise the request's Host header, so also restrict the accepted host names with the
        /// top-level AllowedHosts setting. The port comes from <see cref="HttpsRedirectionPort"/>.
        /// Keep this disabled when hosting in IIS with the shipped web.config, which already redirects to HTTPS.
        /// </remarks>
        public bool EnableHttpsRedirection { get; set; }

        /// <summary>
        /// The HTTPS port that <see cref="EnableHttpsRedirection"/> redirects to. When not set, the
        /// <see cref="OverrideForForwardingHostPort"/> is used if <see cref="UseReverseProxyHeaders"/> is enabled,
        /// otherwise the default HTTPS port (443).
        /// </summary>
        public int? HttpsRedirectionPort { get; set; }

        /// <summary>
        /// Adds the Strict-Transport-Security header (max-age of one year) to HTTPS responses. Disabled by default,
        /// because the API is usually hosted behind a reverse proxy or IIS that already does this. Behind a reverse
        /// proxy, also enable <see cref="UseReverseProxyHeaders"/>. The header is never sent to localhost.
        /// Keep this disabled when hosting in IIS with the shipped web.config, which already sends this header.
        /// </summary>
        public bool EnableHsts { get; set; }

        /// <summary>
        /// Limits the requests to the token endpoint per client IP address and failed authentications per client_id.
        /// Disabled by default; see <see cref="TokenRateLimitSettings"/>.
        /// </summary>
        public TokenRateLimitSettings TokenRateLimit { get; set; } = new();

        public string PathBase { get; set; }

        public string OdsContextRouteTemplate { get; set; }

        public string OdsCorrelationIdHttpHeaderName { get; set; }

        public NotificationSettings Notifications { get; set; } = new();

        public CacheSettings Caching { get; set; } = new();

        public Behaviors Behaviors { get; set; } = new();

        public ServiceSettings Services { get; set; } = new();

        public string DomainsExcludedFromOpenApi { get; set; }

        public string OneRosterVersionUrl { get; set; }

        public string OdsConnectionStringEncryptionKey
        {
            get => _odsConnectionStringEncryptionKey;
            set
            {
                _odsConnectionStringEncryptionKey = value;
                _odsConnectionStringEncryptionKeyBytes = new Lazy<byte[]>(GetEncryptionKeyBytes);
            }
        }

        /// <summary>
        /// Gets the symmetric encryption key as a byte array if configured; otherwise <b>null</b>.
        /// </summary>
        public byte[] OdsConnectionStringEncryptionKeyBytes
        {
            get => _odsConnectionStringEncryptionKeyBytes.Value;
        }

        private byte[] GetEncryptionKeyBytes() => string.IsNullOrEmpty(_odsConnectionStringEncryptionKey)
            ? null
            : Convert.FromBase64String(_odsConnectionStringEncryptionKey);

        public ReverseProxySettings GetReverseProxySettings()
        {
            return new ReverseProxySettings(
                UseReverseProxyHeaders,
                OverrideForForwardingHostServer,
                OverrideForForwardingHostPort);
        }

        public DatabaseEngine GetDatabaseEngine() => _databaseEngine.Value;

        /// <summary>
        /// Gets the raw path from the route template, removing any ASP.NET route constraints defined in the configured route template defined in <see cref="OdsContextRouteTemplate"/>.
        /// </summary>
        /// <returns>The path that can be presented to API clients in a manner consistent with URI templates.</returns>
        public string GetOdsContextRoutePath()
        {
            return _odsContextRoutePath ??= new(OdsContextRouteTemplateHelpers.GetOdsContextPathChars(OdsContextRouteTemplate).ToArray());
        }

        /// <summary>
        /// Gets the array of route key names defined in the configured route template defined in <see cref="OdsContextRouteTemplate"/>.
        /// </summary>
        /// <returns>An array of keys for extracting values from the route values associated with an API request.</returns>
        public string[] GetOdsContextRouteTemplateKeys()
        {
            if (OdsContextRouteTemplate != null)
            {
                return _odsContextRouteTemplateKeys ??= OdsContextRouteTemplateHelpers.GetRouteTemplateKeys(OdsContextRouteTemplate);
            }

            return Array.Empty<string>();
        }
    }
}
