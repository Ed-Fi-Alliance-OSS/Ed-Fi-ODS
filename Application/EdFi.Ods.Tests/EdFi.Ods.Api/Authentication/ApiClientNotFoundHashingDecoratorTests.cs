// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Threading.Tasks;
using EdFi.Common.Security;
using EdFi.Ods.Api.Security.Authentication;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Authentication;

[TestFixture]
public class ApiClientNotFoundHashingDecoratorTests
{
    private const string HashAlgorithm = Pbkdf2HmacSha256SecureHasher.ConfigurationAlgorithmName;

    private IApiClientDetailsProvider _next;
    private ISecurePackedHashProvider _securePackedHashProvider;
    private ApiClientNotFoundHashingDecorator _decorator;

    [SetUp]
    public void SetUp()
    {
        _next = A.Fake<IApiClientDetailsProvider>();
        _securePackedHashProvider = A.Fake<ISecurePackedHashProvider>();

        var hashConfigurationProvider = A.Fake<IHashConfigurationProvider>();

        A.CallTo(() => hashConfigurationProvider.GetHashConfiguration())
            .Returns(new HashConfiguration { Algorithm = HashAlgorithm, Iterations = 600000, SaltSize = 128 });

        _decorator = new ApiClientNotFoundHashingDecorator(_next, _securePackedHashProvider, hashConfigurationProvider);
    }

    [Test]
    public async Task KeyNotFound_GetApiClientDetailsForKeyAsync_ShouldHashWithTheCurrentConfigurationAndReturnNull()
    {
        A.CallTo(() => _next.GetApiClientDetailsForKeyAsync("missing")).Returns((ApiClientDetails) null);

        var result = await _decorator.GetApiClientDetailsForKeyAsync("missing");

        result.ShouldBeNull();

        var expectedAlgorithm = new HashConfiguration { Algorithm = HashAlgorithm }.GetAlgorithmHashCode();

        A.CallTo(() => _securePackedHashProvider.ComputePackedHashString(A<string>._, expectedAlgorithm, 600000, 16))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public async Task KeyNotFoundLongerThanTheKeyColumn_GetApiClientDetailsForKeyAsync_ShouldStillHash()
    {
        // SQL Server cuts the parameter to the column's 50 characters and ignores trailing spaces, so a longer value
        // can match an existing client. A missing one must cost the same hash.
        var key = "nokey" + new string(' ', 60);
        A.CallTo(() => _next.GetApiClientDetailsForKeyAsync(key)).Returns((ApiClientDetails) null);

        var result = await _decorator.GetApiClientDetailsForKeyAsync(key);

        result.ShouldBeNull();

        A.CallTo(() => _securePackedHashProvider.ComputePackedHashString(A<string>._, A<int>._, A<int>._, A<int>._))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public async Task KeyFound_GetApiClientDetailsForKeyAsync_ShouldReturnTheDetailsWithoutHashing()
    {
        var apiClientDetails = new ApiClientDetails { ApiKey = "existing" };
        A.CallTo(() => _next.GetApiClientDetailsForKeyAsync("existing")).Returns(apiClientDetails);

        var result = await _decorator.GetApiClientDetailsForKeyAsync("existing");

        result.ShouldBeSameAs(apiClientDetails);
        A.CallTo(_securePackedHashProvider).MustNotHaveHappened();
    }

    [Test]
    public async Task TokenNotFound_GetApiClientDetailsForTokenAsync_ShouldNotHash()
    {
        A.CallTo(() => _next.GetApiClientDetailsForTokenAsync("token")).Returns((ApiClientDetails) null);

        var result = await _decorator.GetApiClientDetailsForTokenAsync("token");

        result.ShouldBeNull();
        A.CallTo(() => _next.GetApiClientDetailsForTokenAsync("token")).MustHaveHappenedOnceExactly();
        A.CallTo(_securePackedHashProvider).MustNotHaveHappened();
    }
}
