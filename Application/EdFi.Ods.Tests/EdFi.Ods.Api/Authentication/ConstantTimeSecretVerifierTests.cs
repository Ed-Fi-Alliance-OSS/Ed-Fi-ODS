// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using Autofac;
using EdFi.Common.Security;
using EdFi.Ods.Api.Container.Modules;
using EdFi.Ods.Api.Security.Authentication;
using EdFi.Ods.Common.Configuration;
using FakeItEasy;
using Microsoft.FeatureManagement;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Authentication;

[TestFixture]
public class ConstantTimeSecretVerifierTests
{
    private ISecretVerifier _hashedSecretVerifier;
    private ConstantTimeSecretVerifier _verifier;

    [SetUp]
    public void SetUp()
    {
        _hashedSecretVerifier = A.Fake<ISecretVerifier>();
        _verifier = new ConstantTimeSecretVerifier(_hashedSecretVerifier);
    }

    // Same results as the == comparison the EdFi.Common verifiers use
    [TestCase("secret", "secret", true)]
    [TestCase("secret", "secreT", false)]
    [TestCase("secret", "secret ", false)]
    [TestCase("secret", "", false)]
    [TestCase("", "", true)]
    [TestCase("ñandú", "ñandú", true)]
    [TestCase("ñandú", "nandu", false)]
    [TestCase(null, null, true)]
    [TestCase(null, "secret", false)]
    [TestCase("secret", null, false)]
    public void SecretNotHashed_VerifySecret_ShouldMatchAnOrdinalComparison(
        string presentedSecret,
        string actualSecret,
        bool expected)
    {
        var result = _verifier.VerifySecret("key", presentedSecret, new ApiClientSecret { Secret = actualSecret });

        result.ShouldBe(expected);
        result.ShouldBe(presentedSecret == actualSecret);
        A.CallTo(_hashedSecretVerifier).MustNotHaveHappened();
    }

    [TestCase(true)]
    [TestCase(false)]
    public void SecretHashed_VerifySecret_ShouldReturnTheHashedSecretVerifierResult(bool hashedResult)
    {
        var actualSecret = new ApiClientSecret { Secret = "hash", IsHashed = true };
        A.CallTo(() => _hashedSecretVerifier.VerifySecret("key", "secret", actualSecret)).Returns(hashedResult);

        _verifier.VerifySecret("key", "secret", actualSecret).ShouldBe(hashedResult);
    }

    [Test]
    public void PlainTextSecretsModule_VerifyHashedSecret_ShouldStillThrowAsPlainTextSecretVerifierDoes()
    {
        using var container = BuildContainer(plainTextSecrets: true);
        var verifier = container.Resolve<ISecretVerifier>();

        verifier.ShouldBeOfType<ConstantTimeSecretVerifier>();
        verifier.VerifySecret("key", "secret", new ApiClientSecret { Secret = "secret" }).ShouldBeTrue();

        Should.Throw<ArgumentException>(
            () => verifier.VerifySecret("key", "secret", new ApiClientSecret { Secret = "hash", IsHashed = true }));
    }

    [Test]
    public void HashedSecretsModule_VerifySecretNotYetHashed_ShouldVerifyAndThenStoreItHashed()
    {
        var secretWriter = A.Fake<IApiClientSecretWriter>();
        using var container = BuildContainer(plainTextSecrets: false, secretWriter);
        var verifier = container.Resolve<ISecretVerifier>();

        verifier.ShouldBeOfType<AutoUpgradingHashedSecretVerifierDecorator>();

        verifier.VerifySecret("key", "wrong", new ApiClientSecret { Secret = "secret" }).ShouldBeFalse();
        A.CallTo(secretWriter).MustNotHaveHappened();

        verifier.VerifySecret("key", "secret", new ApiClientSecret { Secret = "secret" }).ShouldBeTrue();
        A.CallTo(() => secretWriter.SetSecret("key", A<ApiClientSecret>.That.Matches(s => s.IsHashed)))
            .MustHaveHappenedOnceExactly();
    }

    [TestCase(true, true)]
    [TestCase(false, false)]
    public void PlainTextSecretsSetting_GetStartupWarning_ShouldWarnOnlyWhenEnabled(bool plainTextSecrets, bool expectWarning)
    {
        var warning = PlainTextSecretVerifierModule.GetStartupWarning(new ApiSettings { PlainTextSecrets = plainTextSecrets });

        if (expectWarning)
        {
            warning.ShouldContain("ApiSettings:PlainTextSecrets");
        }
        else
        {
            warning.ShouldBeNull();
        }
    }

    private static IContainer BuildContainer(bool plainTextSecrets, IApiClientSecretWriter secretWriter = null)
    {
        var featureManager = A.Fake<IFeatureManager>();
        var apiSettings = new ApiSettings { PlainTextSecrets = plainTextSecrets };

        var builder = new ContainerBuilder();
        builder.RegisterModule(new PlainTextSecretVerifierModule(featureManager, apiSettings));
        builder.RegisterModule(new HashedSecretVerifierModule(featureManager, apiSettings));

        // The hashing services ApplicationModule registers
        builder.RegisterType<PackedHashConverter>().As<IPackedHashConverter>().SingleInstance();
        builder.RegisterType<SecurePackedHashProvider>().As<ISecurePackedHashProvider>().SingleInstance();
        builder.RegisterType<DefaultHashConfigurationProvider>().As<IHashConfigurationProvider>().SingleInstance();
        builder.RegisterType<Pbkdf2HmacSha256SecureHasher>().As<ISecureHasher>().SingleInstance();
        builder.RegisterInstance(secretWriter ?? A.Fake<IApiClientSecretWriter>()).As<IApiClientSecretWriter>();

        return builder.Build();
    }
}
