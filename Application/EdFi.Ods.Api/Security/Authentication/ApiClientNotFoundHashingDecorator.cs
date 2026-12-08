// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Threading.Tasks;
using EdFi.Common.Security;

namespace EdFi.Ods.Api.Security.Authentication;

/// <summary>
/// Computes a secret hash when no API client has the requested key, so that a token request for a key that doesn't
/// exist takes about as long as one with a wrong secret. Without it, the difference tells a caller which keys exist.
/// </summary>
/// <remarks>Used only by the API client authenticator, and only when secrets are hashed (with plain-text secrets both
/// cases cost the same). The hash uses the current hash configuration, which is how the secrets of existing API clients
/// are hashed. Its cost doesn't depend on the secret, so a fixed value is hashed.</remarks>
public class ApiClientNotFoundHashingDecorator : IApiClientDetailsProvider
{
    // Hashed in place of the presented secret, which this provider doesn't receive
    private const string StandInSecret = "ApiClientNotFound";

    private readonly IApiClientDetailsProvider _next;
    private readonly ISecurePackedHashProvider _securePackedHashProvider;
    private readonly Lazy<HashConfiguration> _hashConfiguration;

    public ApiClientNotFoundHashingDecorator(
        IApiClientDetailsProvider next,
        ISecurePackedHashProvider securePackedHashProvider,
        IHashConfigurationProvider hashConfigurationProvider)
    {
        _next = next;
        _securePackedHashProvider = securePackedHashProvider;
        _hashConfiguration = new Lazy<HashConfiguration>(hashConfigurationProvider.GetHashConfiguration);
    }

    public Task<ApiClientDetails> GetApiClientDetailsForTokenAsync(string token)
        => _next.GetApiClientDetailsForTokenAsync(token);

    public async Task<ApiClientDetails> GetApiClientDetailsForKeyAsync(string key)
    {
        var apiClientDetails = await _next.GetApiClientDetailsForKeyAsync(key);

        if (apiClientDetails == null)
        {
            var hashConfiguration = _hashConfiguration.Value;

            _securePackedHashProvider.ComputePackedHashString(
                StandInSecret,
                hashConfiguration.GetAlgorithmHashCode(),
                hashConfiguration.Iterations,
                hashConfiguration.GetSaltSizeInBytes());
        }

        return apiClientDetails;
    }
}
