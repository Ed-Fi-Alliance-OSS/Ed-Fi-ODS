// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Data.Common;
using System.Linq;
using System.Threading.Tasks;
using EdFi.Ods.Api.Controllers.Partitions.Controllers;
using EdFi.Ods.Common.Caching;
using EdFi.Ods.Common.Context;
using EdFi.Ods.Common.Database;
using EdFi.Ods.Common.Logging;
using EdFi.Ods.Common.Models.Domain;
using EdFi.Ods.Common.Models.Queries;
using EdFi.Ods.Common.Security.Claims;
using EdFi.Ods.Common.Specifications;
using FakeItEasy;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.ModelBinding;
using Microsoft.Extensions.DependencyInjection;
using NUnit.Framework;
using Shouldly;
using Test.Common;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Controllers.Partitions;

[TestFixture]
public class PartitionsControllerUsiResolutionTests
{
    [Test]
    public async Task Should_wait_for_the_UniqueId_to_USI_lookups_before_building_the_partitions_query()
    {
        var resource = DomainModelDefinitionsProviderHelper.ResourceModelProvider.GetResourceModel()
            .GetAllResources()
            .Single(r => r.FullName.Schema == "edfi" && r.Name == "StudentSchoolAssociation");

        var resourceContextProvider = A.Fake<IContextProvider<DataManagementResourceContext>>();
        A.CallTo(() => resourceContextProvider.Get()).Returns(new DataManagementResourceContext(resource));

        var personTypesProvider = A.Fake<IPersonTypesProvider>();
        A.CallTo(() => personTypesProvider.PersonTypes).Returns(new[] { "Student" });

        var usiLookupsContext = new UsiLookupsByUniqueIdContext();
        var usiLookupsContextProvider = A.Fake<IContextProvider<UsiLookupsByUniqueIdContext>>();
        A.CallTo(() => usiLookupsContextProvider.Get()).Returns(usiLookupsContext);

        // Keep the USI lookup pending, so the test can check what the controller does while it waits
        var pendingLookup = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        var personUsisResolver = A.Fake<IContextualPersonUsisResolver>();
        A.CallTo(() => personUsisResolver.ResolveAllUsis()).Returns(pendingLookup.Task);

        // Stop the request at the query builder, so the test needs no database
        var queryBuilderReached = new InvalidOperationException("Reached the partitions query builder.");
        var partitionsQueryBuilderProvider = A.Fake<IPartitionsQueryBuilderProvider>();

        A.CallTo(() => partitionsQueryBuilderProvider.GetQueryBuilder(
                A<int?>._,
                A<Entity>._,
                A<AggregateRootWithCompositeKey>._,
                A<QueryParameters>._,
                A<IDictionary<string, string>>._))
            .Throws(queryBuilderReached);

        var controller = new PartitionsController(
            A.Fake<DbProviderFactory>(),
            resourceContextProvider,
            A.Fake<IOdsDatabaseConnectionStringProvider>(),
            A.Fake<ILogContextAccessor>(),
            partitionsQueryBuilderProvider,
            personTypesProvider,
            usiLookupsContextProvider,
            personUsisResolver)
        {
            ControllerContext = CreateControllerContext("?studentUniqueId=604822")
        };

        var getTask = controller.Get(null, new UrlQueryParametersRequest(), new Dictionary<string, string>());

        // While the lookup is pending, the request must not move on to the partitions query
        getTask.IsCompleted.ShouldBeFalse();
        usiLookupsContext.UsiByUniqueIdByPersonType["Student"].ShouldContainKey("604822");

        A.CallTo(() => partitionsQueryBuilderProvider.GetQueryBuilder(
                A<int?>._,
                A<Entity>._,
                A<AggregateRootWithCompositeKey>._,
                A<QueryParameters>._,
                A<IDictionary<string, string>>._))
            .MustNotHaveHappened();

        // Once the lookup completes, the request continues to the partitions query
        pendingLookup.SetResult();

        var exception = await Should.ThrowAsync<InvalidOperationException>(getTask.WaitAsync(TimeSpan.FromSeconds(10)));
        exception.ShouldBeSameAs(queryBuilderReached);

        A.CallTo(() => personUsisResolver.ResolveAllUsis()).MustHaveHappenedOnceExactly();
    }

    private static ControllerContext CreateControllerContext(string queryString)
    {
        var services = new ServiceCollection();
        services.AddLogging();
        services.AddMvcCore();

        var httpContext = new DefaultHttpContext { RequestServices = services.BuildServiceProvider() };
        httpContext.Request.QueryString = new QueryString(queryString);

        return new ControllerContext
        {
            HttpContext = httpContext,
            ValueProviderFactories = new List<IValueProviderFactory> { new QueryStringValueProviderFactory() }
        };
    }
}
