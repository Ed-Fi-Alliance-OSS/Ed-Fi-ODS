// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Security.Cryptography;
using EdFi.Ods.Api.Startup;
using EdFi.Ods.Common.Configuration;
using Microsoft.IdentityModel.Tokens;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Startup;

[TestFixture]
public class JwtTokenValidationParametersFactoryTests
{
    private const string Issuer = "http://localhost:54746";
    private const string Audience = "http://localhost:54746";

    private RSA _rsa;
    private RsaSecurityKey _key;

    [SetUp]
    public void SetUp()
    {
        _rsa = RSA.Create(2048);
        _key = new RsaSecurityKey(_rsa);
    }

    [TearDown]
    public void TearDown() => _rsa.Dispose();

    private static SecuritySettings.JwtSettings CreateJwtSettings(int? clockSkewSeconds = null)
    {
        var settings = new SecuritySettings.JwtSettings { Issuer = Issuer, Audiences = [Audience] };

        if (clockSkewSeconds.HasValue)
        {
            settings.ClockSkewSeconds = clockSkewSeconds.Value;
        }

        return settings;
    }

    private string CreateToken(DateTime notBefore, DateTime expires)
    {
        var handler = new JwtSecurityTokenHandler();

        var token = handler.CreateJwtSecurityToken(
            new SecurityTokenDescriptor
            {
                Issuer = Issuer,
                Audience = Audience,
                Subject = new ClaimsIdentity([new Claim(JwtRegisteredClaimNames.Jti, "token")]),
                NotBefore = notBefore,
                Expires = expires,
                SigningCredentials = new SigningCredentials(_key, SecurityAlgorithms.RsaSha256)
            });

        return handler.WriteToken(token);
    }

    private bool IsValid(string token, SecuritySettings.JwtSettings jwtSettings)
    {
        var parameters = JwtTokenValidationParametersFactory.Create(jwtSettings, _key);

        try
        {
            new JwtSecurityTokenHandler().ValidateToken(token, parameters, out _);
            return true;
        }
        catch (SecurityTokenException)
        {
            return false;
        }
    }

    [Test]
    public void Clock_skew_defaults_to_30_seconds()
    {
        JwtTokenValidationParametersFactory.Create(CreateJwtSettings(), _key)
            .ClockSkew.ShouldBe(TimeSpan.FromSeconds(30));
    }

    [TestCase(0)]
    [TestCase(120)]
    public void Clock_skew_comes_from_the_setting(int clockSkewSeconds)
    {
        JwtTokenValidationParametersFactory.Create(CreateJwtSettings(clockSkewSeconds), _key)
            .ClockSkew.ShouldBe(TimeSpan.FromSeconds(clockSkewSeconds));
    }

    [Test]
    public void A_token_that_expired_a_minute_ago_is_rejected_with_the_default_clock_skew()
    {
        // The library's 5 minute default would accept it
        var token = CreateToken(DateTime.UtcNow.AddMinutes(-10), DateTime.UtcNow.AddMinutes(-1));

        IsValid(token, CreateJwtSettings()).ShouldBeFalse();
    }

    [Test]
    public void A_token_that_expired_within_the_clock_skew_is_accepted()
    {
        var token = CreateToken(DateTime.UtcNow.AddMinutes(-10), DateTime.UtcNow.AddSeconds(-10));

        IsValid(token, CreateJwtSettings()).ShouldBeTrue();
    }

    [Test]
    public void A_token_that_expired_seconds_ago_is_rejected_with_no_clock_skew()
    {
        var token = CreateToken(DateTime.UtcNow.AddMinutes(-10), DateTime.UtcNow.AddSeconds(-10));

        IsValid(token, CreateJwtSettings(clockSkewSeconds: 0)).ShouldBeFalse();
    }

    [Test]
    public void A_token_issued_by_a_server_whose_clock_is_a_few_seconds_ahead_is_accepted()
    {
        var token = CreateToken(DateTime.UtcNow.AddSeconds(5), DateTime.UtcNow.AddMinutes(30));

        IsValid(token, CreateJwtSettings()).ShouldBeTrue();
    }

    [Test]
    public void A_token_issued_by_a_server_whose_clock_is_two_minutes_ahead_is_rejected_with_the_default_clock_skew()
    {
        // The library's 5 minute default would accept it
        var token = CreateToken(DateTime.UtcNow.AddMinutes(2), DateTime.UtcNow.AddMinutes(30));

        IsValid(token, CreateJwtSettings()).ShouldBeFalse();
    }

    [Test]
    public void The_other_validation_settings_are_unchanged()
    {
        var parameters = JwtTokenValidationParametersFactory.Create(CreateJwtSettings(), _key);

        parameters.ValidateIssuerSigningKey.ShouldBeTrue();
        parameters.ValidateIssuer.ShouldBeTrue();
        parameters.ValidateAudience.ShouldBeTrue();
        parameters.ValidateLifetime.ShouldBeTrue();
        parameters.IssuerSigningKey.ShouldBe(_key);
        parameters.ValidIssuer.ShouldBe(Issuer);
        parameters.ValidAudiences.ShouldBe([Audience]);
    }
}
