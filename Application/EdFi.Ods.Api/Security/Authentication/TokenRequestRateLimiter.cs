// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Threading;
using System.Threading.RateLimiting;
using System.Threading.Tasks;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Context;

namespace EdFi.Ods.Api.Security.Authentication;

/// <summary>
/// Applies <see cref="ApiSettings.TokenRateLimit"/> with in-memory fixed windows. When the setting is disabled, every
/// request is allowed.
/// </summary>
public sealed class TokenRequestRateLimiter : ITokenRequestRateLimiter, IDisposable
{
    // The length of the Key column of the Admin database's ApiClients table. No client_id is longer, so longer values
    // are cut to it, which also bounds the memory used per key.
    private const int MaxClientIdLength = 50;

    private const string UnknownIpAddress = "unknown";

    private readonly bool _enabled;
    private readonly TimeSpan _window;
    private readonly IContextProvider<TenantConfiguration> _tenantConfigurationContextProvider;
    private readonly PartitionedRateLimiter<string> _ipAddressLimiter;
    private readonly PartitionedRateLimiter<string> _clientIdLimiter;
    private readonly PartitionedRateLimiter<string> _clientIdTurnLimiter;

    public TokenRequestRateLimiter(
        ApiSettings apiSettings,
        IContextProvider<TenantConfiguration> tenantConfigurationContextProvider = null)
    {
        var settings = apiSettings.TokenRateLimit ?? new TokenRateLimitSettings();

        _enabled = settings.Enabled;
        _tenantConfigurationContextProvider = tenantConfigurationContextProvider;

        if (!_enabled)
        {
            return;
        }

        _window = TimeSpan.FromSeconds(settings.WindowSeconds);
        _ipAddressLimiter = CreateFixedWindowLimiter(settings.PermitsPerIpAddress, _window, StringComparer.Ordinal);

        // SQL Server finds the client_id without regard to case or trailing spaces, so the keys are compared the same way
        _clientIdLimiter = CreateFixedWindowLimiter(settings.FailedAttemptsPerClientId, _window, StringComparer.OrdinalIgnoreCase);

        // One authentication at a time per client_id, so that requests sent together can't all be checked against the
        // limit before any of their failures is counted. As many requests as one IP address may send in a window can
        // wait for their turn; more get a 429.
        _clientIdTurnLimiter = PartitionedRateLimiter.Create<string, string>(
            key => RateLimitPartition.GetConcurrencyLimiter(
                key,
                _ => new ConcurrencyLimiterOptions
                {
                    PermitLimit = 1,
                    QueueLimit = settings.PermitsPerIpAddress,
                    QueueProcessingOrder = QueueProcessingOrder.OldestFirst
                }),
            StringComparer.OrdinalIgnoreCase);
    }

    /// <summary>
    /// Returns a warning when the per-IP limit can be avoided because forwarded headers are accepted from any client,
    /// otherwise <b>null</b>.
    /// </summary>
    public static string GetProxyConfigurationWarning(ApiSettings apiSettings)
    {
        bool acceptsForwardedHeadersFromAnyClient = apiSettings.UseReverseProxyHeaders == true
            && !(apiSettings.KnownProxies ?? new List<string>()).Any()
            && !(apiSettings.KnownNetworks ?? new List<string>()).Any();

        if (apiSettings.TokenRateLimit?.Enabled != true || !acceptsForwardedHeadersFromAnyClient)
        {
            return null;
        }

        return $"ApiSettings:{nameof(ApiSettings.TokenRateLimit)} is enabled and ApiSettings:{nameof(ApiSettings.UseReverseProxyHeaders)} is on without ApiSettings:{nameof(ApiSettings.KnownProxies)} or ApiSettings:{nameof(ApiSettings.KnownNetworks)}, so a client can set the IP address used for the per-IP limit with an X-Forwarded-For header. Configure the addresses of the reverse proxies.";
    }

    public bool TryAcquireForIpAddress(IPAddress ipAddress, out TimeSpan retryAfter)
    {
        retryAfter = TimeSpan.Zero;

        if (!_enabled)
        {
            return true;
        }

        return TryAcquire(_ipAddressLimiter, ipAddress?.ToString() ?? UnknownIpAddress, 1, out retryAfter);
    }

    public async ValueTask<IDisposable> WaitForClientIdTurnAsync(
        IReadOnlyCollection<string> clientIds,
        CancellationToken cancellationToken)
    {
        if (!_enabled)
        {
            return NoTurn.Instance;
        }

        // The turns are taken in the same order by every request, so two requests waiting for each other's client_id
        // can't block each other
        var keys = clientIds.Where(clientId => clientId != null)
            .Select(GetClientIdKey)
            .Distinct(StringComparer.OrdinalIgnoreCase)
            .OrderBy(key => key, StringComparer.OrdinalIgnoreCase)
            .ToList();

        var turns = new Turns();

        try
        {
            foreach (var key in keys)
            {
                var lease = await _clientIdTurnLimiter.AcquireAsync(key, 1, cancellationToken);
                turns.Add(lease);

                if (!lease.IsAcquired)
                {
                    turns.Dispose();
                    return null;
                }
            }
        }
        catch
        {
            turns.Dispose();
            throw;
        }

        return turns;
    }

    public bool IsClientIdAllowed(string clientId, out TimeSpan retryAfter)
    {
        retryAfter = TimeSpan.Zero;

        if (!_enabled || clientId == null)
        {
            return true;
        }

        // Acquiring zero permits checks whether any are left without using one
        return TryAcquire(_clientIdLimiter, GetClientIdKey(clientId), 0, out retryAfter);
    }

    public void RecordFailedAuthentication(string clientId)
    {
        if (!_enabled || clientId == null)
        {
            return;
        }

        using var lease = _clientIdLimiter.AttemptAcquire(GetClientIdKey(clientId));
    }

    public void Dispose()
    {
        _ipAddressLimiter?.Dispose();
        _clientIdLimiter?.Dispose();
        _clientIdTurnLimiter?.Dispose();
    }

    // Each tenant has its own clients, so a client_id is limited separately in each tenant
    private string GetClientIdKey(string clientId)
    {
        // Like SQL Server, cut the value to the column's length, then ignore trailing spaces (only spaces)
        var key = clientId.Length > MaxClientIdLength
            ? clientId[..MaxClientIdLength]
            : clientId;

        key = key.TrimEnd(' ');

        var tenantIdentifier = _tenantConfigurationContextProvider?.Get()?.TenantIdentifier;

        return tenantIdentifier == null ? key : $"{tenantIdentifier}/{key}";
    }

    private bool TryAcquire(PartitionedRateLimiter<string> limiter, string key, int permits, out TimeSpan retryAfter)
    {
        using var lease = limiter.AttemptAcquire(key, permits);

        if (lease.IsAcquired)
        {
            retryAfter = TimeSpan.Zero;
            return true;
        }

        retryAfter = lease.TryGetMetadata(MetadataName.RetryAfter, out var leaseRetryAfter)
            ? leaseRetryAfter
            : _window;

        return false;
    }

    private static PartitionedRateLimiter<string> CreateFixedWindowLimiter(
        int permitLimit,
        TimeSpan window,
        StringComparer keyComparer)
        => PartitionedRateLimiter.Create<string, string>(
            key => RateLimitPartition.GetFixedWindowLimiter(
                key,
                _ => new FixedWindowRateLimiterOptions
                {
                    PermitLimit = permitLimit,
                    Window = window,
                    QueueLimit = 0,
                    AutoReplenishment = true
                }),
            keyComparer);

    private sealed class NoTurn : IDisposable
    {
        public static readonly NoTurn Instance = new();

        public void Dispose() { }
    }

    private sealed class Turns : IDisposable
    {
        private readonly List<RateLimitLease> _leases = new();

        public void Add(RateLimitLease lease) => _leases.Add(lease);

        public void Dispose()
        {
            for (int i = _leases.Count - 1; i >= 0; i--)
            {
                _leases[i].Dispose();
            }

            _leases.Clear();
        }
    }
}
