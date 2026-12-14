// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using EdFi.Common.Security;

namespace EdFi.Ods.Api.Security.Authentication;

/// <summary>
/// Equalizes token endpoint timing for a wrong secret: when verification fails and no hash with the current hash
/// configuration was computed, it computes one.
/// </summary>
/// <remarks>A secret that isn't hashed (new and regenerated secrets, until their client's first successful login) is
/// compared without a hash, and a secret hashed with earlier settings costs less than the current ones. Without this
/// decorator, a wrong secret for those clients answers faster than a client_id that doesn't exist (see
/// <see cref="ApiClientNotFoundHashingDecorator" />), which tells a caller those client_ids exist. Registered with
/// hashed secrets only, around the other verifier decorators.</remarks>
public class FailedVerificationHashingDecorator : ISecretVerifier
{
    private const string StandInSecret = "FailedVerification";

    private readonly ISecretVerifier _next;
    private readonly IPackedHashConverter _packedHashConverter;
    private readonly ISecurePackedHashProvider _securePackedHashProvider;
    private readonly HashConfiguration _hashConfiguration;

    public FailedVerificationHashingDecorator(
        ISecretVerifier next,
        IPackedHashConverter packedHashConverter,
        ISecurePackedHashProvider securePackedHashProvider,
        IHashConfigurationProvider hashConfigurationProvider)
    {
        _next = next;
        _packedHashConverter = packedHashConverter;
        _securePackedHashProvider = securePackedHashProvider;
        _hashConfiguration = hashConfigurationProvider.GetHashConfiguration();
    }

    public bool VerifySecret(string key, string presentedSecret, ApiClientSecret actualSecret)
    {
        // Read before verifying: a successful verification can replace the secret with an upgraded hash
        bool isHashedWithCurrentConfiguration = IsHashedWithCurrentConfiguration(actualSecret);

        if (_next.VerifySecret(key, presentedSecret, actualSecret))
        {
            return true;
        }

        if (!isHashedWithCurrentConfiguration)
        {
            // Computed only to take the time a verification with the current configuration takes
            _ = _securePackedHashProvider.ComputePackedHashString(StandInSecret, _hashConfiguration);
        }

        return false;
    }

    private bool IsHashedWithCurrentConfiguration(ApiClientSecret actualSecret)
    {
        if (!actualSecret.IsHashed)
        {
            return false;
        }

        var packedHash = _packedHashConverter.GetPackedHash(actualSecret.Secret);

        return packedHash.HashAlgorithm == _hashConfiguration.GetAlgorithmHashCode()
            && packedHash.Iterations == _hashConfiguration.Iterations
            && packedHash.Salt?.Length == _hashConfiguration.GetSaltSizeInBytes();
    }
}
