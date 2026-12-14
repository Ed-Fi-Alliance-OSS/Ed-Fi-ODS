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
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

[TestFixture]
public class PlainTextSecretVerifierModuleTests
{
    [Test]
    public void ResolveSecretVerifier_ShouldCompareInConstantTimeAndRejectHashedSecrets()
    {
        using var container = SecretVerifierContainer.Build(plainTextSecrets: true);
        var verifier = container.Resolve<ISecretVerifier>();

        verifier.ShouldBeOfType<ConstantTimeUnhashedSecretVerifier>();
        verifier.VerifySecret("key", "secret", new ApiClientSecret { Secret = "secret" }).ShouldBeTrue();
        verifier.VerifySecret("key", "wrong", new ApiClientSecret { Secret = "secret" }).ShouldBeFalse();

        Should.Throw<ArgumentException>(
            () => verifier.VerifySecret("key", "secret", new ApiClientSecret { Secret = "hash", IsHashed = true }));
    }

    [Test]
    public void PluginRegistersItsOwnVerifier_ResolveSecretVerifier_ShouldReturnThePluginVerifier()
    {
        var pluginVerifier = A.Fake<ISecretVerifier>();

        using var container = SecretVerifierContainer.Build(
            plainTextSecrets: true,
            configure: builder => builder.RegisterInstance(pluginVerifier).As<ISecretVerifier>());

        container.Resolve<ISecretVerifier>().ShouldBeSameAs(pluginVerifier);
    }

    [Test]
    public void PlainTextSecretsEnabled_GetStartupWarning_ShouldSayHowToTurnItOffAndThatItIsOneWay()
    {
        var warning = PlainTextSecretVerifierModule.GetStartupWarning(new ApiSettings { PlainTextSecrets = true });

        warning.ShouldContain("set ApiSettings:PlainTextSecrets to false");
        warning.ShouldContain("next successful login");
        warning.ShouldContain("can't be turned back into plain text");
    }

    [Test]
    public void PlainTextSecretsDisabled_GetStartupWarning_ShouldReturnNull()
    {
        PlainTextSecretVerifierModule.GetStartupWarning(new ApiSettings { PlainTextSecrets = false }).ShouldBeNull();
    }
}
