// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Collections.Generic;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Features.OpenApiMetadata.Factories;
using EdFi.Ods.Features.OpenApiMetadata.Models;
using EdFi.TestFixture;
using Microsoft.Extensions.Configuration;
using NUnit.Framework;
using Shouldly;
using Test.Common;

namespace EdFi.Ods.Tests.EdFi.Ods.Features.OpenApiMetadata.Factories
{
    [TestFixture]
    public class OpenApiMetadataParametersFactoryTests
    {
        private static IConfiguration GetConfiguration()
        {
            return new ConfigurationBuilder()
                .SetBasePath(TestContext.CurrentContext.TestDirectory)
                .AddJsonFile("appsettings.json", optional: true)
                .AddEnvironmentVariables()
                .Build();
        }

        public class When_creating_parameters_for_a_single_instance_or_year_specific_ods : TestFixtureBase
        {
            private IDictionary<string, Parameter> _swaggerParameters;

            protected override void Act()
            {
                var defaultPageSieLimitProvider = new DefaultPageSizeLimitProvider(GetConfiguration().GetValue<int>("DefaultPageSizeLimit"));

                _swaggerParameters =
                    new OpenApiMetadataParametersFactory(defaultPageSieLimitProvider).Create(false);
            }

            [Assert]
            public void Should_contain_offset() => _swaggerParameters.Keys.ShouldContain("offset");

            [Assert]
            public void Should_contain_limit() => _swaggerParameters.Keys.ShouldContain("limit");

            [Assert]
            public void Should_contain_MinChangeVersion() => _swaggerParameters.Keys.ShouldContain("MinChangeVersion");

            [Assert]
            public void Should_contain_MaxChangeVersion() => _swaggerParameters.Keys.ShouldContain("MaxChangeVersion");

            [Assert]
            public void Should_contain_if_none_match() => _swaggerParameters.Keys.ShouldContain("If-None-Match");

            [Assert]
            public void Should_contain_fields() => _swaggerParameters.Keys.ShouldContain("fields");

            [Assert]
            public void Should_contain_queryExpression() => _swaggerParameters.Keys.ShouldContain("queryExpression");
        }

        public class When_creating_parameters_with_a_default_page_size_lower_than_the_limit : TestFixtureBase
        {
            private IDictionary<string, Parameter> _swaggerParameters;

            protected override void Act()
            {
                var defaultPageSizeLimitProvider = new DefaultPageSizeLimitProvider(10000, 50);

                _swaggerParameters =
                    new OpenApiMetadataParametersFactory(defaultPageSizeLimitProvider).Create(false);
            }

            [Assert]
            public void Should_set_limit_maximum_to_the_page_size_limit() => ((int)_swaggerParameters["limit"].maximum).ShouldBe(10000);

            [Assert]
            public void Should_set_limit_default_to_the_default_page_size() => _swaggerParameters["limit"].@default.ShouldBe(50);

            [Assert]
            public void Should_set_page_size_default_to_the_default_page_size() => _swaggerParameters["pageSize"].@default.ShouldBe(50);

            [Assert]
            public void Should_set_page_size_maximum_to_the_page_size_limit() => ((int)_swaggerParameters["pageSize"].maximum).ShouldBe(10000);
        }

        public class When_creating_parameters_for_composites : TestFixtureBase
        {
            private IDictionary<string, Parameter> _swaggerParameters;

            protected override void Act()
            {
                var defaultPageSizeLimitProvider = new DefaultPageSizeLimitProvider(10000, 50);

                _swaggerParameters =
                    new OpenApiMetadataParametersFactory(defaultPageSizeLimitProvider).Create(true);
            }

            [Assert]
            public void Should_set_limit_default_to_the_composite_default_page_size() => _swaggerParameters["limit"].@default.ShouldBe(25);

            [Assert]
            public void Should_set_limit_maximum_to_the_composite_maximum_page_size() => ((int)_swaggerParameters["limit"].maximum).ShouldBe(100);

            [Assert]
            public void Should_not_contain_page_size() => _swaggerParameters.Keys.ShouldNotContain("pageSize");
        }
    }
}
