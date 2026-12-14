// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System.Collections.Generic;
using Dapper;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Database.Querying;
using EdFi.Ods.Common.Database.Querying.Dialects;
using EdFi.Ods.Common.Providers.Queries.Paging;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Common.Providers.Queries.Paging;

[TestFixture]
public class PagingStrategyDefaultPageSizeTests
{
    private const int DefaultPageSizeLimit = 10000;
    private const int DefaultPageSize = 50;

    private static readonly IDefaultPageSizeLimitProvider _defaultPageSizeLimitProvider =
        new DefaultPageSizeLimitProvider(DefaultPageSizeLimit, DefaultPageSize);

    [Test]
    public void LimitOffsetWithoutLimit_ApplyPagingParameters_ShouldUseDefaultPageSize()
    {
        var parameters = new Dictionary<string, object>();

        new LimitOffsetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPagingParameters(
            parameters,
            new PagingParameters { PagingStrategy = PagingStrategy.LimitOffset });

        parameters["@Limit"].ShouldBe(DefaultPageSize);
    }

    [Test]
    public void LimitOffsetWithLimit_ApplyPagingParameters_ShouldUseRequestedLimit()
    {
        var parameters = new Dictionary<string, object>();

        new LimitOffsetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPagingParameters(
            parameters,
            new PagingParameters { PagingStrategy = PagingStrategy.LimitOffset, Limit = 2000 });

        parameters["@Limit"].ShouldBe(2000);
    }

    [Test]
    public void LimitOffsetWithoutLimit_ApplyPaging_ShouldUseDefaultPageSize()
    {
        var queryBuilder = new QueryBuilder(new SqlServerDialect()).From("Table").Select("Id");

        new LimitOffsetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPaging(
            queryBuilder,
            new PagingParameters { PagingStrategy = PagingStrategy.LimitOffset });

        var parameters = (DynamicParameters)queryBuilder.BuildTemplate().Parameters;

        parameters.Get<int>("@Limit").ShouldBe(DefaultPageSize);
    }

    [Test]
    public void KeySetWithoutPageSize_ApplyPagingParameters_ShouldUseDefaultPageSize()
    {
        var parameters = new Dictionary<string, object>();

        new KeySetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPagingParameters(
            parameters,
            new PagingParameters { PagingStrategy = PagingStrategy.KeySet, MinAggregateId = 1, MaxAggregateId = 100 });

        parameters["@Limit"].ShouldBe(DefaultPageSize);
    }

    [Test]
    public void KeySetWithPageSize_ApplyPagingParameters_ShouldUseRequestedPageSize()
    {
        var parameters = new Dictionary<string, object>();

        new KeySetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPagingParameters(
            parameters,
            new PagingParameters
            {
                PagingStrategy = PagingStrategy.KeySet,
                MinAggregateId = 1,
                MaxAggregateId = 100,
                PageSize = 2000
            });

        parameters["@Limit"].ShouldBe(2000);
    }

    [Test]
    public void KeySetWithoutPageSize_ApplyPaging_ShouldUseDefaultPageSize()
    {
        var queryBuilder = new QueryBuilder(new SqlServerDialect()).From("Table").Select("Id");

        new KeySetPagingStrategy(_defaultPageSizeLimitProvider).ApplyPaging(
            queryBuilder,
            new PagingParameters { PagingStrategy = PagingStrategy.KeySet, MinAggregateId = 1, MaxAggregateId = 100 });

        var parameters = (DynamicParameters)queryBuilder.BuildTemplate().Parameters;

        parameters.Get<int>("@Limit").ShouldBe(DefaultPageSize);
    }
}
