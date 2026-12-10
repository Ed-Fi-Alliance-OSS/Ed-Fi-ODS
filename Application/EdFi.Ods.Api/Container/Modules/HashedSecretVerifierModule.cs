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
    public class HashedSecretVerifierModule : ConditionalModule
    {
        private readonly ApiSettings _apiSettings;

        public HashedSecretVerifierModule(IFeatureManager featureManager, ApiSettings apiSettings)
            : base(featureManager)
        {
            _apiSettings = apiSettings;
        }

        protected override bool IsSelected() => !_apiSettings.PlainTextSecrets;

        protected override void ApplyConfigurationSpecificRegistrations(ContainerBuilder builder)
        {
            // A secret that isn't hashed yet is compared in constant time, then hashed by the decorator below.
            // Registered as the implementation rather than as a decorator, so a plugin's own verifier replaces it.
            builder.Register(
                    c => new ConstantTimeUnhashedSecretVerifier(
                        new SecureHashAwareSecretVerifier(
                            c.Resolve<IPackedHashConverter>(),
                            c.Resolve<ISecureHasherProvider>())))
                .As<ISecretVerifier>()
                .SingleInstance();

            builder.RegisterDecorator<AutoUpgradingHashedSecretVerifierDecorator, ISecretVerifier>();

            // Token requests cost a hash with the current configuration whether or not the client_id exists and whatever
            // the state of its secret, so response times don't reveal which client_ids exist. Registered after the
            // auto-upgrade decorator, so it wraps it.
            builder.RegisterDecorator<FailedVerificationHashingDecorator, ISecretVerifier>();
            builder.RegisterDecorator<ApiClientNotFoundHashingDecorator, IApiClientDetailsProvider>();

            builder.RegisterType<SecureHasherProvider>()
                .As<ISecureHasherProvider>()
                .SingleInstance();
        }
    }
}