// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using EdFi.Ods.Common.Configuration;
using Microsoft.IdentityModel.Tokens;

namespace EdFi.Ods.Api.Startup;

public static class JwtTokenValidationParametersFactory
{
    public static TokenValidationParameters Create(SecuritySettings.JwtSettings jwtSettings, SecurityKey verificationKey)
    {
        return new TokenValidationParameters
        {
            ValidateIssuerSigningKey = true,
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,

            IssuerSigningKey = verificationKey,
            ValidIssuer = jwtSettings.Issuer,
            ValidAudiences = jwtSettings.Audiences,

            // Set explicitly; the library default is 5 minutes
            ClockSkew = TimeSpan.FromSeconds(jwtSettings.ClockSkewSeconds),
        };
    }
}
