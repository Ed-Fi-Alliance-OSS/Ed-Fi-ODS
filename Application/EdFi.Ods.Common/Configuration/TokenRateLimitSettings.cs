// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

namespace EdFi.Ods.Common.Configuration;

/// <summary>
/// Limits the requests to the token endpoint (oauth/token), so that client secrets can't be guessed at the rate the
/// server sustains and the cost of hashing each presented secret can't be used to exhaust the server's CPU.
/// Disabled by default.
/// </summary>
/// <remarks>
/// The limits use fixed time windows and are kept in memory, so each API instance counts its own requests. A client
/// that exceeds a limit gets a 429 Too Many Requests response with a Retry-After header until the window ends; the
/// Retry-After value is the window length, an upper bound of the time left. The client IP address is the connection's
/// remote address, or the forwarded one when <see cref="ApiSettings.UseReverseProxyHeaders"/> is enabled; configure
/// <see cref="ApiSettings.KnownProxies"/> or <see cref="ApiSettings.KnownNetworks"/> so that clients can't choose
/// their own address. Clients behind one shared address (for example a vendor's or a district's network) share its
/// limit, so size <see cref="PermitsPerIpAddress"/> for them.
/// </remarks>
public class TokenRateLimitSettings
{
    /// <summary>
    /// Whether the token endpoint's requests are limited. Disabled by default.
    /// </summary>
    public bool Enabled { get; set; }

    /// <summary>
    /// The number of token requests accepted from one client IP address in each window.
    /// </summary>
    public int PermitsPerIpAddress { get; set; } = 30;

    /// <summary>
    /// The number of failed client authentications accepted for one client_id in each window. Once reached, further
    /// requests for that client_id are rejected until the window ends, even with the right secret. Successful requests
    /// don't count. Client_ids are not secret, so anyone who knows one can keep that client from getting tokens by
    /// sending wrong secrets; this is the cost of limiting guesses sent from many addresses. Failures are counted per
    /// tenant, and without regard to case or trailing spaces.
    /// </summary>
    public int FailedAttemptsPerClientId { get; set; } = 10;

    /// <summary>
    /// The length of each window, in seconds.
    /// </summary>
    public int WindowSeconds { get; set; } = 60;
}
