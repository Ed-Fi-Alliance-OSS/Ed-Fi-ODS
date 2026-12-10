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
        /// Gets the message to log at startup when client secrets are compared in plain text, or null when they're
        /// hashed.
        /// </summary>
        public static string GetStartupWarning(ApiSettings apiSettings)
        {
            return apiSettings.PlainTextSecrets
                ? $"ApiSettings:{nameof(ApiSettings.PlainTextSecrets)} is enabled, so the API compares client secrets in plain text and doesn't hash them in the EdFi_Admin database. This is expected for development and sandbox environments. In production, set ApiSettings:{nameof(ApiSettings.PlainTextSecrets)} to false: each client's secret is hashed on its next successful login, and a hashed secret can't be turned back into plain text."
                : null;
        }

        protected override void ApplyConfigurationSpecificRegistrations(ContainerBuilder builder)
        {
            // Registered as the implementation rather than as a decorator, so a plugin's own verifier replaces it.
            // Without a hashed secret verifier, it rejects hashed secrets as PlainTextSecretVerifier does.
            builder.Register(_ => new ConstantTimeUnhashedSecretVerifier())
                .As<ISecretVerifier>()
                .SingleInstance();
        }
    }
}
