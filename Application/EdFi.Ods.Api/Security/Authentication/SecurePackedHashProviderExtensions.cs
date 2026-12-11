// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using EdFi.Common.Security;

namespace EdFi.Ods.Api.Security.Authentication;

public static class SecurePackedHashProviderExtensions
{
    /// <summary>
    /// Computes a packed hash of the secret with the algorithm, iterations and salt size of the hash configuration.
    /// </summary>
    public static string ComputePackedHashString(
        this ISecurePackedHashProvider securePackedHashProvider,
        string secret,
        HashConfiguration hashConfiguration)
    {
        return securePackedHashProvider.ComputePackedHashString(
            secret,
            hashConfiguration.GetAlgorithmHashCode(),
            hashConfiguration.Iterations,
            hashConfiguration.GetSaltSizeInBytes());
    }
}
