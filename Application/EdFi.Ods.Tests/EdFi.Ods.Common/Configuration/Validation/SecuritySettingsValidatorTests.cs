// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Collections.Generic;
using System.Linq;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Configuration.Validation;
using Microsoft.Extensions.Configuration;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Common.Configuration.Validation;

[TestFixture]
public class SecuritySettingsValidatorTests
{
    private static SecuritySettings CreateSecuritySettings(int clockSkewSeconds)
    {
        return new SecuritySettings
        {
            AccessTokenType = SecuritySettings.AccessTokenTypeJwt,
            Jwt = new SecuritySettings.JwtSettings
            {
                Issuer = "http://localhost:54746",
                Audiences = ["http://localhost:54746"],
                SigningKey = new SecuritySettings.SigningKeySettings { PublicKey = "public", PrivateKey = "private" },
                ClockSkewSeconds = clockSkewSeconds
            }
        };
    }

    [TestCase(0)]
    [TestCase(SecuritySettings.DefaultClockSkewSeconds)]
    [TestCase(SecuritySettings.MaxClockSkewSeconds)]
    public void Clock_skew_within_range_is_valid(int clockSkewSeconds)
    {
        new SecuritySettingsValidator().Validate(CreateSecuritySettings(clockSkewSeconds)).IsValid.ShouldBeTrue();
    }

    [TestCase(-1)]
    [TestCase(SecuritySettings.MaxClockSkewSeconds + 1)]
    public void Clock_skew_out_of_range_is_invalid(int clockSkewSeconds)
    {
        var result = new SecuritySettingsValidator().Validate(CreateSecuritySettings(clockSkewSeconds));

        result.IsValid.ShouldBeFalse();
        result.Errors.Select(e => e.PropertyName)
            .ShouldContain($"{nameof(SecuritySettings.Jwt)}.{nameof(SecuritySettings.JwtSettings.ClockSkewSeconds)}");
    }

    [Test]
    public void Clock_skew_binds_from_the_Security_Jwt_ClockSkewSeconds_setting()
    {
        var configuration = new ConfigurationBuilder()
            .AddInMemoryCollection(new Dictionary<string, string> { ["Security:Jwt:ClockSkewSeconds"] = "120" })
            .Build();

        var securitySettings = new SecuritySettings();
        configuration.GetSection("Security").Bind(securitySettings);

        securitySettings.Jwt.ClockSkewSeconds.ShouldBe(120);
    }
}
