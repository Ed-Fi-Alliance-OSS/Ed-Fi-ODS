// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Linq;
using System.Threading.Tasks;
using Autofac;
using EdFi.Common.Security;
using EdFi.Ods.Api.Container.Modules;
using EdFi.Ods.Common.Configuration;
using FakeItEasy;
using Microsoft.Extensions.Options;
using Microsoft.FeatureManagement;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

/// <summary>
/// Resolves the API client authenticator with the real secret verifiers and hashers, and counts the packed hashes it
/// computes, so a token request costs a hash with the current configuration whatever the client_id and its secret.
/// </summary>
[TestFixture]
public class SecretVerifierModulesTokenTimingTests
{
    private const int Iterations = 1000;
    private const int SaltSizeInBytes = 16;

    private IApiClientDetailsProvider _apiClientDetailsProvider;
    private IApiClientSecretWriter _apiClientSecretWriter;
    private ISecurePackedHashProvider _countingSecurePackedHashProvider;

    [SetUp]
    public void SetUp()
    {
        _apiClientDetailsProvider = A.Fake<IApiClientDetailsProvider>();
        _apiClientSecretWriter = A.Fake<IApiClientSecretWriter>();
        _countingSecurePackedHashProvider = null;

        A.CallTo(() => _apiClientDetailsProvider.GetApiClientDetailsForKeyAsync(A<string>._))
            .Returns((ApiClientDetails) null);
    }

    [Test]
    public async Task HashedSecrets_MissingKey_ShouldComputeOneHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("missing", "secret");

        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(1);
    }

    [Test]
    public async Task HashedSecrets_UnhashedSecret_WrongSecret_ShouldComputeOneHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);
        SetSecret("key", "right", isHashed: false);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("key", "wrong");

        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(1);
        A.CallTo(_apiClientSecretWriter).MustNotHaveHappened();
    }

    [Test]
    public async Task HashedSecrets_UnhashedSecret_RightSecret_ShouldComputeOnlyTheUpgradedHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);
        SetSecret("key", "right", isHashed: false);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("key", "right");

        result.IsAuthenticated.ShouldBeTrue();
        HashesComputed().ShouldBe(1);
        A.CallTo(() => _apiClientSecretWriter.SetSecret("key", A<ApiClientSecret>.That.Matches(s => s.IsHashed)))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public async Task HashedSecrets_SecretHashedWithTheCurrentConfiguration_WrongSecret_ShouldNotComputeAnotherHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);
        SetSecret("key", ComputePackedHash(Pbkdf2HmacSha256SecureHasher.ConfigurationAlgorithmName), isHashed: true);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("key", "wrong");

        // The verification itself hashes the presented secret
        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(0);
    }

    [Test]
    public async Task HashedSecrets_SecretHashedWithEarlierSettings_WrongSecret_ShouldComputeOneHash()
    {
        using var container = BuildContainer(plainTextSecrets: false);
        SetSecret("key", ComputePackedHash(Pbkdf2HmacSha1SecureHasher.ConfigurationAlgorithmName), isHashed: true);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("key", "wrong");

        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(1);
    }

    [Test]
    public async Task HashedSecrets_WithAnotherDetailsProviderDecorator_MissingKey_ShouldComputeOneHash()
    {
        using var container = BuildContainer(
            plainTextSecrets: false,
            builder => builder.RegisterDecorator<PassThroughApiClientDetailsProvider, IApiClientDetailsProvider>());

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("missing", "secret");

        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(1);
    }

    [Test]
    public async Task PlainTextSecrets_MissingKey_ShouldNotComputeAHash()
    {
        using var container = BuildContainer(plainTextSecrets: true);

        var result = await container.Resolve<IApiClientAuthenticator>().TryAuthenticateAsync("missing", "secret");

        result.IsAuthenticated.ShouldBeFalse();
        HashesComputed().ShouldBe(0);
    }

    private IContainer BuildContainer(bool plainTextSecrets, System.Action<ContainerBuilder> configure = null)
    {
        var apiSettings = new ApiSettings { PlainTextSecrets = plainTextSecrets };
        var featureManager = A.Fake<IFeatureManager>();

        var builder = new ContainerBuilder();
        builder.RegisterModule(new ApplicationModule(Options.Create(new SecuritySettings())));
        builder.RegisterModule(new HashedSecretVerifierModule(featureManager, apiSettings));
        builder.RegisterModule(new PlainTextSecretVerifierModule(featureManager, apiSettings));
        builder.RegisterInstance(apiSettings);

        // Registered after the modules, so these replace their registrations
        builder.RegisterInstance(_apiClientDetailsProvider).As<IApiClientDetailsProvider>();
        builder.RegisterInstance(_apiClientSecretWriter).As<IApiClientSecretWriter>();

        var hashConfigurationProvider = A.Fake<IHashConfigurationProvider>();

        A.CallTo(() => hashConfigurationProvider.GetHashConfiguration())
            .Returns(
                new HashConfiguration
                {
                    Algorithm = Pbkdf2HmacSha256SecureHasher.ConfigurationAlgorithmName,
                    Iterations = Iterations,
                    SaltSize = SaltSizeInBytes * 8
                });

        builder.RegisterInstance(hashConfigurationProvider).As<IHashConfigurationProvider>();

        builder.RegisterDecorator<ISecurePackedHashProvider>(
            (_, _, inner) =>
            {
                _countingSecurePackedHashProvider = A.Fake<ISecurePackedHashProvider>(o => o.Wrapping(inner));
                return _countingSecurePackedHashProvider;
            });

        configure?.Invoke(builder);

        return builder.Build();
    }

    private int HashesComputed()
        => _countingSecurePackedHashProvider == null
            ? 0
            : Fake.GetCalls(_countingSecurePackedHashProvider).Count();

    private void SetSecret(string key, string secret, bool isHashed)
    {
        A.CallTo(() => _apiClientDetailsProvider.GetApiClientDetailsForKeyAsync(key))
            .ReturnsLazily(() => new ApiClientDetails { ApiKey = key, Secret = secret, SecretIsHashed = isHashed });
    }

    private static string ComputePackedHash(string algorithm)
    {
        var securePackedHashProvider = new SecurePackedHashProvider(
            new PackedHashConverter(),
            new SecureHasherProvider([new Pbkdf2HmacSha256SecureHasher(), new Pbkdf2HmacSha1SecureHasher()]));

        return securePackedHashProvider.ComputePackedHashString(
            "right",
            new HashConfiguration { Algorithm = algorithm }.GetAlgorithmHashCode(),
            Iterations,
            SaltSizeInBytes);
    }

    public class PassThroughApiClientDetailsProvider(IApiClientDetailsProvider next) : IApiClientDetailsProvider
    {
        public Task<ApiClientDetails> GetApiClientDetailsForKeyAsync(string key) => next.GetApiClientDetailsForKeyAsync(key);

        public Task<ApiClientDetails> GetApiClientDetailsForTokenAsync(string token)
            => next.GetApiClientDetailsForTokenAsync(token);
    }
}
