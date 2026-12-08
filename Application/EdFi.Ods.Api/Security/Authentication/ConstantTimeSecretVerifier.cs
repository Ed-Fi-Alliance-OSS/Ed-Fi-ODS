// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using EdFi.Common.Security;

namespace EdFi.Ods.Api.Security.Authentication;

/// <summary>
/// Compares a presented secret with a secret stored without a hash in a time that doesn't depend on how many
/// characters match, and passes hashed secrets to the verifier it wraps.
/// </summary>
/// <remarks>The EdFi.Common verifiers compare secrets stored without a hash with ==, which stops at the first character
/// that differs. The result is the same as with == (an ordinal comparison, and two null values are equal).</remarks>
public class ConstantTimeSecretVerifier : ISecretVerifier
{
    private readonly ISecretVerifier _hashedSecretVerifier;

    /// <param name="hashedSecretVerifier">Verifies secrets that are stored hashed.</param>
    public ConstantTimeSecretVerifier(ISecretVerifier hashedSecretVerifier)
    {
        _hashedSecretVerifier = hashedSecretVerifier ?? throw new ArgumentNullException(nameof(hashedSecretVerifier));
    }

    public bool VerifySecret(string key, string presentedSecret, ApiClientSecret actualSecret)
    {
        if (actualSecret.IsHashed)
        {
            return _hashedSecretVerifier.VerifySecret(key, presentedSecret, actualSecret);
        }

        return SecretsAreEqual(presentedSecret, actualSecret.Secret);
    }

    private static bool SecretsAreEqual(string presentedSecret, string actualSecret)
    {
        if (presentedSecret == null || actualSecret == null)
        {
            return presentedSecret == null && actualSecret == null;
        }

        // Comparing hashes of the same length keeps the time from depending on the secrets' lengths
        Span<byte> presentedHash = stackalloc byte[SHA256.HashSizeInBytes];
        Span<byte> actualHash = stackalloc byte[SHA256.HashSizeInBytes];

        SHA256.HashData(MemoryMarshal.AsBytes(presentedSecret.AsSpan()), presentedHash);
        SHA256.HashData(MemoryMarshal.AsBytes(actualSecret.AsSpan()), actualHash);

        return CryptographicOperations.FixedTimeEquals(presentedHash, actualHash);
    }
}
