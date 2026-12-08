// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Threading.Tasks;
using Autofac;
using EdFi.Common.Security;
using EdFi.Ods.Api.Container.Modules;
using EdFi.Ods.Common.Configuration;
using FakeItEasy;
using Microsoft.Extensions.Options;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

[TestFixture]
public class ApplicationModuleApiClientAuthenticatorTests
{
    private IApiClientDetailsProvider _apiClientDetailsProvider;
    private ISecurePackedHashProvider _securePackedHashProvider;
    private ISecretVerifier _secretVerifier;

    [SetUp]
    public void SetUp()
    {
        _apiClientDetailsProvider = A.Fake<IApiClientDetailsProvider>();
        _securePackedHashProvider = A.Fake<ISecurePackedHashProvider>();
        _secretVerifier = A.Fake<ISecretVerifier>();

        A.CallTo(() => _apiClientDetailsProvider.GetApiClientDetailsForKeyAsync(A<string>._))
            .Returns((ApiClientDetails) null);
    }

    [Test]
    public async Task HashedSecrets_AuthenticateMissingKey_ShouldComputeAHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("missing", "secret");

        result.IsAuthenticated.ShouldBeFalse();

        A.CallTo(() => _securePackedHashProvider.ComputePackedHashString(A<string>._, A<int>._, A<int>._, A<int>._))
            .MustHaveHappenedOnceExactly();

        A.CallTo(_secretVerifier).MustNotHaveHappened();
    }

    [Test]
    public async Task PlainTextSecrets_AuthenticateMissingKey_ShouldNotComputeAHash()
    {
        using var container = BuildContainer(plainTextSecrets: true);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("missing", "secret");

        result.IsAuthenticated.ShouldBeFalse();
        A.CallTo(_securePackedHashProvider).MustNotHaveHappened();
    }

    [Test]
    public void HashedSecrets_ResolveApiClientDetailsProvider_ShouldNotBeDecorated()
    {
        using var container = BuildContainer(plainTextSecrets: false);

        container.Resolve<IApiClientDetailsProvider>().ShouldBeSameAs(_apiClientDetailsProvider);
    }

    private IContainer BuildContainer(bool plainTextSecrets)
    {
        var builder = new ContainerBuilder();
        builder.RegisterModule(new ApplicationModule(Options.Create(new SecuritySettings())));
        builder.RegisterInstance(new ApiSettings { PlainTextSecrets = plainTextSecrets });

        // Registered after the module, so these replace its registrations
        builder.RegisterInstance(_apiClientDetailsProvider).As<IApiClientDetailsProvider>();
        builder.RegisterInstance(_securePackedHashProvider).As<ISecurePackedHashProvider>();
        builder.RegisterInstance(_secretVerifier).As<ISecretVerifier>();

        return builder.Build();
    }
}
