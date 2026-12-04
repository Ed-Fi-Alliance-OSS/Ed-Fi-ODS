// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using Autofac;
using EdFi.Ods.Api.Container.Modules;
using EdFi.Ods.Common.Configuration;
using Microsoft.Extensions.Options;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

[TestFixture]
public class ApplicationModuleDefaultPageSizeTests
{
    [TestCase(50, 50)]
    [TestCase(null, 10000)]
    public void ApiSettingsRegistered_ResolveDefaultPageSizeLimitProvider_ShouldUseConfiguredPageSizes(
        int? configuredDefaultPageSize,
        int expectedDefaultPageSize)
    {
        var builder = new ContainerBuilder();
        builder.RegisterModule(new ApplicationModule(Options.Create(new SecuritySettings())));
        builder.RegisterInstance(new ApiSettings { DefaultPageSizeLimit = 10000, DefaultPageSize = configuredDefaultPageSize });

        using var container = builder.Build();
        var provider = container.Resolve<IDefaultPageSizeLimitProvider>();

        provider.ShouldSatisfyAllConditions(
            () => provider.GetDefaultPageSizeLimit().ShouldBe(10000),
            () => provider.GetDefaultPageSize().ShouldBe(expectedDefaultPageSize));
    }
}
