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
/// Compares a presented secret with a secret that isn't hashed in a time that doesn't depend on how many characters
/// match. A hashed secret goes to the hashed secret verifier, or is rejected when there is none.
/// </summary>
/// <remarks>
/// <para>Used in place of the EdFi.Common verifiers' == comparison of a secret that isn't hashed, which stops at the
/// first character that differs. The result is the same as with == (an ordinal comparison, and two null values are
/// equal).</para>
/// <para>The modules register it as the <see cref="ISecretVerifier" /> implementation rather than as a decorator, so
/// a plugin that registers its own verifier replaces it instead of being wrapped by it.</para>
/// </remarks>
public class ConstantTimeUnhashedSecretVerifier : ISecretVerifier
{
    private readonly ISecretVerifier _hashedSecretVerifier;

    /// <param name="hashedSecretVerifier">Verifies hashed secrets. Without it, a hashed secret throws an
    /// <see cref="ArgumentException" />, as with <see cref="PlainTextSecretVerifier" />.</param>
    public ConstantTimeUnhashedSecretVerifier(ISecretVerifier hashedSecretVerifier = null)
    {
        _hashedSecretVerifier = hashedSecretVerifier;
    }

    public bool VerifySecret(string key, string presentedSecret, ApiClientSecret actualSecret)
    {
        if (actualSecret.IsHashed)
        {
            return _hashedSecretVerifier?.VerifySecret(key, presentedSecret, actualSecret)
                ?? throw new ArgumentException("Password is hashed.");
        }

        return SecretsAreEqual(presentedSecret, actualSecret.Secret);
    }

    private static bool SecretsAreEqual(string presentedSecret, string actualSecret)
    {
        if (presentedSecret == null || actualSecret == null)
        {
            return presentedSecret == null && actualSecret == null;
        }

        // Comparing fixed-size hashes of the UTF-16 code units, so the time doesn't depend on how many characters
        // match. The raw code units keep lone surrogates distinct, which an encoding to UTF-8 wouldn't.
        Span<byte> presentedHash = stackalloc byte[SHA256.HashSizeInBytes];
        Span<byte> actualHash = stackalloc byte[SHA256.HashSizeInBytes];

        SHA256.HashData(MemoryMarshal.AsBytes(presentedSecret.AsSpan()), presentedHash);
        SHA256.HashData(MemoryMarshal.AsBytes(actualSecret.AsSpan()), actualHash);

        return CryptographicOperations.FixedTimeEquals(presentedHash, actualHash);
    }
}
