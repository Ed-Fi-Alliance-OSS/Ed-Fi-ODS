// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Collections.Generic;
using EdFi.Common.Security;
using EdFi.Ods.Api.Security.Authentication;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Authentication;

[TestFixture]
public class FailedVerificationHashingDecoratorTests
{
    private const int Iterations = 1000;
    private const int SaltSizeInBytes = 16;

    private static readonly HashConfiguration _currentConfiguration = new()
    {
        Algorithm = Pbkdf2HmacSha256SecureHasher.ConfigurationAlgorithmName,
        Iterations = Iterations,
        SaltSize = SaltSizeInBytes * 8
    };

    private ISecretVerifier _next;
    private ISecurePackedHashProvider _securePackedHashProvider;
    private FailedVerificationHashingDecorator _decorator;

    [SetUp]
    public void SetUp()
    {
        _next = A.Fake<ISecretVerifier>();
        _securePackedHashProvider = A.Fake<ISecurePackedHashProvider>();

        var hashConfigurationProvider = A.Fake<IHashConfigurationProvider>();
        A.CallTo(() => hashConfigurationProvider.GetHashConfiguration()).Returns(_currentConfiguration);

        _decorator = new FailedVerificationHashingDecorator(
            _next,
            new PackedHashConverter(),
            _securePackedHashProvider,
            hashConfigurationProvider);
    }

    [Test]
    public void UnhashedSecret_WrongSecret_ShouldHashWithTheCurrentConfiguration()
    {
        var actualSecret = new ApiClientSecret { Secret = "right", IsHashed = false };
        A.CallTo(() => _next.VerifySecret("key", "wrong", actualSecret)).Returns(false);

        _decorator.VerifySecret("key", "wrong", actualSecret).ShouldBeFalse();

        A.CallTo(
                () => _securePackedHashProvider.ComputePackedHashString(
                    A<string>._,
                    _currentConfiguration.GetAlgorithmHashCode(),
                    Iterations,
                    SaltSizeInBytes))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public void UnhashedSecret_RightSecret_ShouldNotHash()
    {
        var actualSecret = new ApiClientSecret { Secret = "right", IsHashed = false };
        A.CallTo(() => _next.VerifySecret("key", "right", actualSecret)).Returns(true);

        _decorator.VerifySecret("key", "right", actualSecret).ShouldBeTrue();

        A.CallTo(_securePackedHashProvider).MustNotHaveHappened();
    }

    [Test]
    public void SecretHashedWithTheCurrentConfiguration_WrongSecret_ShouldNotHashAgain()
    {
        var actualSecret = new ApiClientSecret
        {
            Secret = ComputePackedHash(Pbkdf2HmacSha256SecureHasher.ConfigurationAlgorithmName),
            IsHashed = true
        };

        A.CallTo(() => _next.VerifySecret("key", "wrong", actualSecret)).Returns(false);

        _decorator.VerifySecret("key", "wrong", actualSecret).ShouldBeFalse();

        A.CallTo(_securePackedHashProvider).MustNotHaveHappened();
    }

    [Test]
    public void SecretHashedWithEarlierSettings_WrongSecret_ShouldHashWithTheCurrentConfiguration()
    {
        var actualSecret = new ApiClientSecret
        {
            Secret = ComputePackedHash(Pbkdf2HmacSha1SecureHasher.ConfigurationAlgorithmName),
            IsHashed = true
        };

        A.CallTo(() => _next.VerifySecret("key", "wrong", actualSecret)).Returns(false);

        _decorator.VerifySecret("key", "wrong", actualSecret).ShouldBeFalse();

        A.CallTo(
                () => _securePackedHashProvider.ComputePackedHashString(
                    A<string>._,
                    _currentConfiguration.GetAlgorithmHashCode(),
                    Iterations,
                    SaltSizeInBytes))
            .MustHaveHappenedOnceExactly();
    }

    private static string ComputePackedHash(string algorithm)
    {
        var securePackedHashProvider = new SecurePackedHashProvider(
            new PackedHashConverter(),
            new SecureHasherProvider(
                new List<ISecureHasher> { new Pbkdf2HmacSha256SecureHasher(), new Pbkdf2HmacSha1SecureHasher() }));

        return securePackedHashProvider.ComputePackedHashString(
            "right",
            new HashConfiguration { Algorithm = algorithm }.GetAlgorithmHashCode(),
            Iterations,
            SaltSizeInBytes);
    }
}
