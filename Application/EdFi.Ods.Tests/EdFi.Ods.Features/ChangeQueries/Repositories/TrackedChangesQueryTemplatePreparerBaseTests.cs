// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using Dapper;
using EdFi.Ods.Common;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Database.NamingConventions;
using EdFi.Ods.Common.Database.Querying;
using EdFi.Ods.Common.Database.Querying.Dialects;
using EdFi.Ods.Common.Models.Resource;
using EdFi.Ods.Features.ChangeQueries.Repositories;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Features.ChangeQueries.Repositories;

[TestFixture]
public class TrackedChangesQueryTemplatePreparerBaseTests
{
    private const int DefaultPageSizeLimit = 10000;
    private const int DefaultPageSize = 50;

    [Test]
    public void LimitNotSpecified_PrepareQueryTemplates_ShouldUseDefaultPageSize()
    {
        var queryParameters = A.Fake<IQueryParameters>();
        queryParameters.Limit = null;

        GetLimit(queryParameters).ShouldBe(DefaultPageSize);
    }

    [Test]
    public void LimitSpecified_PrepareQueryTemplates_ShouldUseRequestedLimit()
    {
        var queryParameters = A.Fake<IQueryParameters>();
        queryParameters.Limit = 2000;

        GetLimit(queryParameters).ShouldBe(2000);
    }

    private static int GetLimit(IQueryParameters queryParameters)
    {
        var queryBuilderFactory = A.Fake<ITrackedChangesQueryBuilderFactory>();

        A.CallTo(() => queryBuilderFactory.CreateQueryBuilder(A<Resource>._))
            .ReturnsLazily(() => new QueryBuilder(new SqlServerDialect()).From("Table").Select("Id"));

        var preparer = new TestTrackedChangesQueryTemplatePreparer(
            queryBuilderFactory,
            new DefaultPageSizeLimitProvider(DefaultPageSizeLimit, DefaultPageSize),
            A.Fake<IDatabaseNamingConvention>());

        var templates = preparer.PrepareQueryTemplates(queryParameters, null);

        return ((DynamicParameters)templates.DataQueryTemplate.Parameters).Get<int>("@Limit");
    }

    private class TestTrackedChangesQueryTemplatePreparer : TrackedChangesQueryTemplatePreparerBase
    {
        public TestTrackedChangesQueryTemplatePreparer(
            ITrackedChangesQueryBuilderFactory queryBuilderFactory,
            IDefaultPageSizeLimitProvider defaultPageSizeLimitProvider,
            IDatabaseNamingConvention namingConvention)
            : base(queryBuilderFactory, defaultPageSizeLimitProvider, namingConvention) { }

        protected override QueryBuilder FinalizeDataQueryBuilder(
            QueryBuilder queryBuilder,
            IQueryParameters queryParameters,
            Resource resource)
        {
            ApplyPaging(queryBuilder, queryParameters);

            return queryBuilder;
        }
    }
}
