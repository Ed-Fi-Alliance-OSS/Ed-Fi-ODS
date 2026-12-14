// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Data;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Xml.Linq;
using EdFi.Ods.Common.Caching;
using EdFi.Ods.Common.Conventions;
using EdFi.Ods.Common.Descriptors;
using EdFi.Ods.Common.Infrastructure.Activities;
using EdFi.Ods.Common.Infrastructure.Filtering;
using EdFi.Ods.Common.Models.Definitions;
using EdFi.Ods.Common.Models.Domain;
using EdFi.Ods.Common.Models.Resource;
using EdFi.Ods.Common.Specifications;
using EdFi.Ods.Features.Composites;
using EdFi.Ods.Features.Composites.Infrastructure;
using FakeItEasy;
using NHibernate;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Features.Composites.Infrastructure;

/// <summary>
/// Tests how the <see cref="HqlBuilder" /> resolves UniqueId query string parameters of the composite's root resource to USIs,
/// which it awaits rather than blocking the request thread on (ODS-6891).
/// </summary>
[TestFixture]
public class HqlBuilderUniqueIdQueryStringParameterTests
{
    private const string UniqueIdPropertyName = "StudentUniqueId";
    private const string UniqueId = "ABC123";
    private const int Usi = 42;
    private static readonly TimeSpan BlockingGuardTimeout = TimeSpan.FromSeconds(10);

    private IPersonUsiResolver _personUsiResolver;
    private HqlBuilder _hqlBuilder;
    private CompositeDefinitionProcessorContext _processorContext;

    [SetUp]
    public void SetUp()
    {
        var personEntitySpecification = A.Fake<IPersonEntitySpecification>();
        string personType = "Student";

        A.CallTo(() => personEntitySpecification.TryGetUniqueIdPersonType(UniqueIdPropertyName, out personType))
            .Returns(true)
            .AssignsOutAndRefParameters(personType);

        _personUsiResolver = A.Fake<IPersonUsiResolver>();

        _hqlBuilder = new HqlBuilder(
            A.Fake<ISessionFactory>(),
            A.Fake<IDescriptorResolver>(),
            A.Fake<IResourceJoinPathExpressionProcessor>(),
            A.Fake<IParameterListSetter>(),
            personEntitySpecification,
            _personUsiResolver);

        var resource = CreateEnrollmentResource();

        var compositeDefinition = XElement.Parse("<Composite name='Enrollment'><BaseResource name='Enrollment' /></Composite>");

        _processorContext = new CompositeDefinitionProcessorContext(
            compositeDefinition,
            resource.ResourceModel,
            compositeDefinition.Element("BaseResource"),
            resource,
            null,
            null,
            null,
            0,
            null);
    }

    [Test]
    public async Task ApplyRootResourceAsync_AwaitsTheUsiResolutionWithoutBlocking()
    {
        var usiResolution = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        IDictionary<string, int> usiByUniqueId = null;

        A.CallTo(() => _personUsiResolver.ResolveUsisAsync("Student", A<IDictionary<string, int>>._))
            .ReturnsLazily(
                (string _, IDictionary<string, int> lookups) =>
                {
                    usiByUniqueId = lookups;
                    return usiResolution.Task;
                });

        var builderContext = CreateRootBuilderContext();

        Task applyTask;

        // If the builder blocks on the lookup again, fail the lookup after a delay so the test fails instead of hanging
        using (var blockingGuard = new CancellationTokenSource(BlockingGuardTimeout))
        using (blockingGuard.Token.Register(
                   () => usiResolution.TrySetException(
                       new TimeoutException(
                           $"{nameof(HqlBuilder.ApplyRootResourceAsync)} blocked the calling thread while the USI lookup was pending."))))
        {
            applyTask = _hqlBuilder.ApplyRootResourceAsync(_processorContext, builderContext);
        }

        // Before the fix, the builder blocked the calling thread with Task.WaitAll until the USIs were resolved
        applyTask.IsCompleted.ShouldBeFalse();
        usiByUniqueId.ShouldNotBeNull();
        usiByUniqueId.Keys.ShouldBe([UniqueId]);

        usiByUniqueId[UniqueId] = Usi;
        usiResolution.SetResult();

        await applyTask;

        builderContext.CurrentQueryFilterParameterValueByName[UniqueIdPropertyName].ShouldBe(Usi);
        builderContext.SpecificationWhere.ToString()
            .ShouldBe($"{builderContext.CurrentAlias}.{UniqueIdPropertyName} = :{UniqueIdPropertyName}");
    }

    [Test]
    public async Task ApplyRootResourceAsync_SurfacesTheUsiResolutionFailureWithoutWrappingIt()
    {
        var failure = new InvalidOperationException("The USI lookup failed.");

        A.CallTo(() => _personUsiResolver.ResolveUsisAsync(A<string>._, A<IDictionary<string, int>>._))
            .ThrowsAsync(failure);

        // Task.WaitAll wrapped the failure in an AggregateException
        var exception = await Should.ThrowAsync<InvalidOperationException>(
            () => _hqlBuilder.ApplyRootResourceAsync(_processorContext, CreateRootBuilderContext()));

        exception.ShouldBeSameAs(failure);
    }

    private static HqlBuilderContext CreateRootBuilderContext()
    {
        return new HqlBuilderContext(
            new StringBuilder(),
            new StringBuilder(),
            new StringBuilder(),
            new StringBuilder(),
            new Dictionary<string, object>(StringComparer.InvariantCultureIgnoreCase),
            null,
            1,
            new Dictionary<string, CompositeSpecificationParameter>(),
            new Dictionary<string, object>(StringComparer.InvariantCultureIgnoreCase) { { UniqueIdPropertyName, UniqueId } },
            new Dictionary<string, string>(StringComparer.InvariantCultureIgnoreCase),
            new AliasGenerator("comp_"));
    }

    private static Resource CreateEnrollmentResource()
    {
        var domainModelBuilder = new DomainModelBuilder();

        var schema = EdFiConventions.PhysicalSchemaName;
        var entityName = new FullName(schema, "Enrollment");

        domainModelBuilder.AddSchema(new SchemaDefinition(EdFiConventions.LogicalName, schema));

        domainModelBuilder.AddEntity(
            new EntityDefinition(
                schema,
                "Enrollment",
                [
                    new EntityPropertyDefinition("EnrollmentIdentifier", new PropertyType(DbType.Int32), isIdentifying: true),
                    // A UniqueId property of a resource that is not itself a person, as with an association
                    new EntityPropertyDefinition(UniqueIdPropertyName, new PropertyType(DbType.String)),
                    new EntityPropertyDefinition("Id", new PropertyType(DbType.Guid))
                ],
                [
                    new EntityIdentifierDefinition("PK", ["EnrollmentIdentifier"], isPrimary: true),
                    new EntityIdentifierDefinition("UI_Id", ["Id"])
                ]));

        domainModelBuilder.AddAggregate(new AggregateDefinition(entityName, Array.Empty<FullName>()));

        var domainModel = domainModelBuilder.Build();

        return new ResourceModel(domainModel).GetResourceByFullName(entityName);
    }
}
