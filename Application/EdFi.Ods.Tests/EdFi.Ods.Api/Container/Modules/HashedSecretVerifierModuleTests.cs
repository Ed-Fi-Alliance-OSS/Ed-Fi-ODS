// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Linq;
using Autofac;
using Autofac.Core;
using EdFi.Common.Security;
using EdFi.Ods.Api.Security.Authentication;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

[TestFixture]
public class HashedSecretVerifierModuleTests
{
    [Test]
    public void SecretVerifierRegistration_ShouldBeTheConstantTimeVerifier()
    {
        using var container = SecretVerifierContainer.Build(plainTextSecrets: false);

        container.ComponentRegistry.RegistrationsFor(new TypedService(typeof(ISecretVerifier)))
            .Single()
            .Activator.LimitType.ShouldBe(typeof(ConstantTimeUnhashedSecretVerifier));

        // The failed-verification decorator wraps the auto-upgrade decorator, which wraps this verifier
        container.Resolve<ISecretVerifier>().ShouldBeOfType<FailedVerificationHashingDecorator>();
    }

    [Test]
    public void SecretNotYetHashed_VerifySecret_ShouldVerifyItAndThenVerifyItHashed()
    {
        var secretWriter = A.Fake<IApiClientSecretWriter>();
        using var container = SecretVerifierContainer.Build(plainTextSecrets: false, secretWriter);
        var verifier = container.Resolve<ISecretVerifier>();
        var actualSecret = new ApiClientSecret { Secret = "secret" };

        verifier.VerifySecret("key", "wrong", actualSecret).ShouldBeFalse();
        A.CallTo(secretWriter).MustNotHaveHappened();

        verifier.VerifySecret("key", "secret", actualSecret).ShouldBeTrue();
        actualSecret.IsHashed.ShouldBeTrue();

        // The secret is now hashed with the current configuration, so no further upgrade
        verifier.VerifySecret("key", "secret", actualSecret).ShouldBeTrue();
        verifier.VerifySecret("key", "wrong", actualSecret).ShouldBeFalse();

        A.CallTo(() => secretWriter.SetSecret("key", A<ApiClientSecret>.That.Matches(s => s.IsHashed)))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public void PluginRegistersItsOwnVerifier_VerifySecret_ShouldUseThePluginVerifierInsideTheAutoUpgrade()
    {
        var pluginVerifier = A.Fake<ISecretVerifier>();
        var actualSecret = new ApiClientSecret { Secret = "secret" };
        A.CallTo(() => pluginVerifier.VerifySecret("key", "secret", actualSecret)).Returns(false);

        using var container = SecretVerifierContainer.Build(
            plainTextSecrets: false,
            configure: builder => builder.RegisterInstance(pluginVerifier).As<ISecretVerifier>());

        var verifier = container.Resolve<ISecretVerifier>();

        verifier.ShouldBeOfType<FailedVerificationHashingDecorator>();
        verifier.VerifySecret("key", "secret", actualSecret).ShouldBeFalse();
        A.CallTo(() => pluginVerifier.VerifySecret("key", "secret", actualSecret)).MustHaveHappenedOnceExactly();
    }
}
