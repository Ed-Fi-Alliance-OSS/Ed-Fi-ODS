// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using Autofac;
using EdFi.Common.Security;
using EdFi.Ods.Api.Security.Authentication;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Container;
using Microsoft.FeatureManagement;

namespace EdFi.Ods.Api.Container.Modules
{
    public class PlainTextSecretVerifierModule : ConditionalModule
    {
        private readonly ApiSettings _apiSettings;

        public PlainTextSecretVerifierModule(IFeatureManager featureManager, ApiSettings apiSettings)
            : base(featureManager)
        {
            _apiSettings = apiSettings;
        }

        protected override bool IsSelected() => _apiSettings.PlainTextSecrets;

        /// <summary>
        /// Gets the warning to log at startup when secrets are stored without a hash, or null when they're hashed.
        /// </summary>
        public static string GetStartupWarning(ApiSettings apiSettings)
        {
            return apiSettings.PlainTextSecrets
                ? $"ApiSettings:{nameof(ApiSettings.PlainTextSecrets)} is enabled, so API client secrets are stored in the EdFi_Admin database without a hash. This is expected for development and sandbox environments. Turn it off in production."
                : null;
        }

        protected override void ApplyConfigurationSpecificRegistrations(ContainerBuilder builder)
        {
            // Compares the secrets in constant time; PlainTextSecretVerifier still rejects secrets that are hashed
            builder.Register(c => new ConstantTimeSecretVerifier(new PlainTextSecretVerifier()))
                .As<ISecretVerifier>()
                .SingleInstance();
        }
    }
}
