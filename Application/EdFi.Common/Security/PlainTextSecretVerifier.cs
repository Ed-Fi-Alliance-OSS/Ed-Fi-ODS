// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;

namespace EdFi.Common.Security
{
    public class PlainTextSecretVerifier : ISecretVerifier
    {
        public bool VerifySecret(string key, string presentedSecret, ApiClientSecret actualSecret)
        {
            if (actualSecret.IsHashed)
            {
                throw new ArgumentException("Password is hashed.");
            }

            // Not a constant-time comparison. The ODS / API uses ConstantTimeUnhashedSecretVerifier (EdFi.Ods.Api)
            // instead of this verifier.
            return presentedSecret == actualSecret.Secret;
        }
    }
}
