// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using EdFi.Ods.Common.Configuration;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Common.Configuration;

[TestFixture]
public class DefaultPageSizeLimitProviderTests
{
    [Test]
    public void DefaultPageSizeNotConfigured_GetDefaultPageSize_ShouldReturnDefaultPageSizeLimit()
    {
        var provider = new DefaultPageSizeLimitProvider(10000);

        provider.ShouldSatisfyAllConditions(
            () => provider.GetDefaultPageSizeLimit().ShouldBe(10000),
            () => provider.GetDefaultPageSize().ShouldBe(10000));
    }

    [Test]
    public void DefaultPageSizeConfigured_GetDefaultPageSize_ShouldReturnConfiguredValue()
    {
        var provider = new DefaultPageSizeLimitProvider(10000, 50);

        provider.ShouldSatisfyAllConditions(
            () => provider.GetDefaultPageSizeLimit().ShouldBe(10000),
            () => provider.GetDefaultPageSize().ShouldBe(50));
    }

    [Test]
    public void DefaultPageSizeZero_GetDefaultPageSize_ShouldReturnDefaultPageSizeLimit()
    {
        var provider = new DefaultPageSizeLimitProvider(10000, 0);

        provider.GetDefaultPageSize().ShouldBe(10000);
    }

    [Test]
    public void ImplementationWithoutDefaultPageSize_GetDefaultPageSize_ShouldReturnDefaultPageSizeLimit()
    {
        IDefaultPageSizeLimitProvider provider = new LimitOnlyProvider();

        provider.GetDefaultPageSize().ShouldBe(10000);
    }

    private class LimitOnlyProvider : IDefaultPageSizeLimitProvider
    {
        public int GetDefaultPageSizeLimit() => 10000;
    }
}
