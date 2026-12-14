// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using Autofac;
using EdFi.Common.Security;
using EdFi.Ods.Api.Container.Modules;
using EdFi.Ods.Common.Configuration;
using FakeItEasy;
using Microsoft.Extensions.Options;
using Microsoft.FeatureManagement;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Container.Modules;

/// <summary>
/// Builds a container with the registrations the API uses to verify client secrets: ApplicationModule (hashing
/// services) and both secret verifier modules, with a fake secret writer.
/// </summary>
public static class SecretVerifierContainer
{
    public static IContainer Build(
        bool plainTextSecrets,
        IApiClientSecretWriter secretWriter = null,
        Action<ContainerBuilder> configure = null)
    {
        var featureManager = A.Fake<IFeatureManager>();
        var apiSettings = new ApiSettings { PlainTextSecrets = plainTextSecrets };

        var builder = new ContainerBuilder();
        builder.RegisterModule(new ApplicationModule(Options.Create(new SecuritySettings())));
        builder.RegisterModule(new PlainTextSecretVerifierModule(featureManager, apiSettings));
        builder.RegisterModule(new HashedSecretVerifierModule(featureManager, apiSettings));
        builder.RegisterInstance(apiSettings);
        builder.RegisterInstance(secretWriter ?? A.Fake<IApiClientSecretWriter>()).As<IApiClientSecretWriter>();

        configure?.Invoke(builder);

        return builder.Build();
    }
}
