// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Threading.Tasks;
using EdFi.Common.Security;
using log4net;

namespace EdFi.Ods.Api.Security.Authentication;

/// <summary>
/// Equalizes token endpoint timing for a client_id that doesn't exist: it computes a secret hash, so the request takes
/// about as long as one with a wrong secret for an existing client_id. Without it, the difference tells a caller which
/// client_ids exist.
/// </summary>
/// <remarks>
/// <para>Registered with hashed secrets only (with plain-text secrets both cases cost the same). Only the API client
/// authenticator looks up clients by key; lookups by token pass through. <see cref="FailedVerificationHashingDecorator" />
/// covers the other side: a wrong secret for a client whose secret isn't hashed with the current configuration.</para>
/// <para>The hash isn't computed in <see cref="ApiClientAuthenticator" />, which is in the EdFi.Common package, and it
/// isn't computed through <see cref="ISecretVerifier" />, whose decorators log a failed verification and store
/// upgraded secrets. Its cost doesn't depend on the secret, so a fixed value is hashed.</para>
/// </remarks>
public class ApiClientNotFoundHashingDecorator : IApiClientDetailsProvider
{
    // The length of the Key column of the Admin database's ApiClients table. No client_id is longer, so a longer
    // value can't match a client and needs no hash.
    private const int MaxClientIdLength = 50;

    private const string StandInSecret = "ApiClientNotFound";

    private readonly ILog _logger = LogManager.GetLogger(typeof(ApiClientNotFoundHashingDecorator));
    private readonly IApiClientDetailsProvider _next;
    private readonly ISecurePackedHashProvider _securePackedHashProvider;
    private readonly HashConfiguration _hashConfiguration;

    public ApiClientNotFoundHashingDecorator(
        IApiClientDetailsProvider next,
        ISecurePackedHashProvider securePackedHashProvider,
        IHashConfigurationProvider hashConfigurationProvider)
    {
        _next = next;
        _securePackedHashProvider = securePackedHashProvider;
        _hashConfiguration = hashConfigurationProvider.GetHashConfiguration();
    }

    public Task<ApiClientDetails> GetApiClientDetailsForTokenAsync(string token)
        => _next.GetApiClientDetailsForTokenAsync(token);

    public async Task<ApiClientDetails> GetApiClientDetailsForKeyAsync(string key)
    {
        var apiClientDetails = await _next.GetApiClientDetailsForKeyAsync(key);

        if (apiClientDetails == null)
        {
            // The client_id isn't logged: it comes from the caller
            _logger.Debug("No API client has the client_id of the token request.");

            if (key == null || key.Length <= MaxClientIdLength)
            {
                // Computed only to take the time a secret verification takes
                _ = _securePackedHashProvider.ComputePackedHashString(StandInSecret, _hashConfiguration);
            }
        }

        return apiClientDetails;
    }
}
