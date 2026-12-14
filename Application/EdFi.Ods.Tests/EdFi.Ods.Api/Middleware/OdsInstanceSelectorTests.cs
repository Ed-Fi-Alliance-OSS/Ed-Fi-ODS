// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Api.Configuration;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Exceptions;
using EdFi.Ods.Common.Security;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;
using Test.Common;

namespace EdFi.Ods.Api.Middleware.Tests
{
    // NOTE: Initial test fixture generated using ChatGPT
    public class OdsInstanceSelectorTests
    {
        private IApiClientContextProvider _apiClientContextProvider;
        private IOdsInstanceConfigurationProvider _odsInstanceConfigurationProvider;
        private ApiSettings _apiSettings;
        private OdsInstanceSelector _odsInstanceSelector;
        private Dictionary<string, object> _routeValueDictionary;

        [SetUp]
        public void SetUp()
        {
            _apiClientContextProvider = A.Fake<IApiClientContextProvider>();
            _odsInstanceConfigurationProvider = A.Fake<IOdsInstanceConfigurationProvider>();
            _apiSettings = new ApiSettings();
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);
            _routeValueDictionary = new Dictionary<string, object>();
        }

        [Test]
        public async Task GetOdsInstanceAsync_ReturnsNull_WhenApiClientContextIsNull()
        {
            // Arrange
            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(null);

            // Act
            var result = await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary);

            // Assert
            result.ShouldBeNull();
        }

        [Test]
        public void GetOdsInstanceAsync_ThrowsException_WhenApiClientContextHasNoOdsInstanceIds()
        {
            // Arrange
            var apiClientContext = CreateApiClientContext();
            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);

            // Act + Assert
            var problemDetails = Assert.ThrowsAsync<SecurityConfigurationException>(() => _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary));

            AssertHelper.All(
                () => problemDetails.Status.ShouldBe(500),
                () => problemDetails.Type.ShouldBe(string.Join(':', EdFiProblemDetailsExceptionBase.BaseTypePrefix, "system:configuration:security")),
                () => problemDetails.Detail.ShouldBe("The security configuration for the client is incomplete. The request cannot be authorized.")
            );
        }

        [Test]
        public async Task GetOdsInstanceAsync_ReturnsOdsInstanceConfiguration_WhenApiClientContextHasOneOdsInstanceId()
        {
            // Arrange
            var odsInstanceId = 1;
            
            var apiClientContext = CreateApiClientContext(odsInstanceId);

            var odsInstanceConfiguration = new OdsInstanceConfiguration(
                odsInstanceId,
                (ulong)odsInstanceId,
                "TheConnectionString",
                new Dictionary<string, string>(),
                new Dictionary<DerivativeType, string>());
            
            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(odsInstanceId)).Returns(odsInstanceConfiguration);

            // Act
            var result = await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary);

            // Assert
            result.ShouldBe(odsInstanceConfiguration);
        }

        [Test]
        public async Task GetOdsInstanceAsync_ReturnsOdsInstanceConfiguration_WhenApiClientContextHasMoreThanOneOdsInstanceId_AndOneMatchingAllContextValues()
        {
            // Arrange
            var odsInstanceIds = new[] { 1, 2, 3 };

            var apiClientContext = CreateApiClientContext(odsInstanceIds);

            var odsInstanceConfiguration_1 = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" }, { "secondKey", "Abc" } },
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_2 = new OdsInstanceConfiguration(
                2,
                2UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022"}, { "secondKey", "Xyz" } },
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_3 = new OdsInstanceConfiguration(
                3,
                3UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2023"}, { "secondKey", "Abc" } },
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration_1);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).Returns(odsInstanceConfiguration_2);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(3)).Returns(odsInstanceConfiguration_3);

            _routeValueDictionary.Add("schoolYear", "2022");
            _routeValueDictionary.Add("secondKey", "Xyz");

            // Act
            var result = await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary);

            // Assert
            result.ShouldBe(odsInstanceConfiguration_2);
        }

        [Test]
        public async Task GetOdsInstanceAsync_ReturnsOdsInstanceConfiguration_WhenApiClientContextHasMoreThanOneOdsInstanceId_OneMisconfiguredOdsInstance_AndOneMatchingAllContextValues()
        {
            // Arrange
            var odsInstanceIds = new[] { 1, 2, 3 };

            var apiClientContext = CreateApiClientContext(odsInstanceIds);

            var odsInstanceConfiguration_1 = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string>(),
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_2 = new OdsInstanceConfiguration(
                2,
                2UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" }, { "secondKey", "Xyz" } },
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_3 = new OdsInstanceConfiguration(
                3,
                3UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2023" }, { "secondKey", "Abc" } },
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration_1);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).Returns(odsInstanceConfiguration_2);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(3)).Returns(odsInstanceConfiguration_3);

            _routeValueDictionary.Add("schoolYear", "2022");
            _routeValueDictionary.Add("secondKey", "Xyz");

            // Act
            var result = await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary);

            // Assert
            result.ShouldBe(odsInstanceConfiguration_2);
        }

        [Test]
        public async Task GetOdsInstanceAsync_AwaitsPendingLookupsWithoutBlocking_AndStopsAtTheFirstMatchingOdsInstance()
        {
            // Arrange
            var odsInstanceIds = new[] { 1, 2, 3 };

            var apiClientContext = CreateApiClientContext(odsInstanceIds);

            var odsInstanceConfiguration_2 = new OdsInstanceConfiguration(
                2,
                2UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" } },
                new Dictionary<DerivativeType, string>());

            // Also matches the route, but must not be requested because ODS instance 2 matches first
            var odsInstanceConfiguration_3 = new OdsInstanceConfiguration(
                3,
                3UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" } },
                new Dictionary<DerivativeType, string>());

            var pendingLookup = new TaskCompletionSource<OdsInstanceConfiguration>(TaskCreationOptions.RunContinuationsAsynchronously);

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(pendingLookup.Task);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).Returns(odsInstanceConfiguration_2);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(3)).Returns(odsInstanceConfiguration_3);

            _apiSettings.OdsContextRouteTemplate = "{schoolYear:range(2000,2099)}";
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);

            _routeValueDictionary.Add("schoolYear", "2022");

            // Act
            Task<OdsInstanceConfiguration> selectionTask;

            // If the selector blocks on the lookup again, fail the lookup after a delay so the test fails instead of hanging
            using (var blockingGuard = new CancellationTokenSource(TimeSpan.FromSeconds(10)))
            using (blockingGuard.Token.Register(
                       () => pendingLookup.TrySetException(
                           new TimeoutException(
                               $"{nameof(OdsInstanceSelector.GetOdsInstanceAsync)} blocked the calling thread while an ODS instance lookup was pending."))))
            {
                selectionTask = _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary);
            }

            // Assert
            selectionTask.IsCompleted.ShouldBeFalse();
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).MustNotHaveHappened();

            // A missing ODS instance configuration is skipped
            pendingLookup.SetResult(null);

            var result = await selectionTask.WaitAsync(TimeSpan.FromSeconds(10));

            result.ShouldBe(odsInstanceConfiguration_2);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(3)).MustNotHaveHappened();
        }

        [TestCase("2022", "NoMatch")]
        [TestCase("2024", "Abc")]
        public void GetOdsInstanceAsync_ThrowsSecurityAuthorizationException_WhenApiClientContextHasMultipleOdsInstanceIds_AndNoneMatchingAllContextValues(
            string schoolYearRouteValue, string secondKeyRouteValue)
        {
            // Arrange
            var odsInstanceIds = new[] { 1, 2, 3 };

            var apiClientContext = CreateApiClientContext(odsInstanceIds);

            var odsInstanceConfiguration_1 = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" }, { "secondKey", "Abc" } },
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_2 = new OdsInstanceConfiguration(
                2,
                2UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022"}, { "secondKey", "Xyz" } },
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_3 = new OdsInstanceConfiguration(
                3,
                3UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2023"}, { "secondKey", "Abc" } },
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration_1);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).Returns(odsInstanceConfiguration_2);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(3)).Returns(odsInstanceConfiguration_3);

            _apiSettings.OdsContextRouteTemplate = "{schoolYear}/{secondKey}";
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);

            _routeValueDictionary.Add("schoolYear", schoolYearRouteValue);
            _routeValueDictionary.Add("secondKey", secondKeyRouteValue);

            // Act & Assert
            var problemDetails = Assert.ThrowsAsync<SecurityAuthorizationException>(async () => await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary));

            AssertHelper.All(
                () => problemDetails.Status.ShouldBe(403),
                () => problemDetails.Type.ShouldBe(string.Join(':', EdFiProblemDetailsExceptionBase.BaseTypePrefix, "security:authorization")),
                () => problemDetails.Detail.ShouldBe(SecurityAuthorizationException.DefaultDetail),
                () => ((IEdFiProblemDetails)problemDetails).Errors.ShouldBe(
                    new[]
                    {
                        $"The API client is not authorized for an ODS instance matching the route context values [schoolYear={schoolYearRouteValue}, secondKey={secondKeyRouteValue}]."
                    })
            );
        }

        [Test]
        public void GetOdsInstanceAsync_ThrowsSecurityAuthorizationException_WhenNoneOfTheApiClientOdsInstancesHaveContextValues()
        {
            // Arrange
            var odsInstanceIds = new[] { 1, 2 };

            var apiClientContext = CreateApiClientContext(odsInstanceIds);

            var odsInstanceConfiguration_1 = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string>(),
                new Dictionary<DerivativeType, string>());

            var odsInstanceConfiguration_2 = new OdsInstanceConfiguration(
                2,
                2UL,
                "TheConnectionString",
                new Dictionary<string, string>(),
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration_1);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(2)).Returns(odsInstanceConfiguration_2);

            _apiSettings.OdsContextRouteTemplate = "{schoolYear:range(2000,2099)}";
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);

            _routeValueDictionary.Add("schoolYear", "2023");

            // Act & Assert
            var problemDetails = Assert.ThrowsAsync<SecurityAuthorizationException>(async () => await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary));

            problemDetails.Status.ShouldBe(403);
        }

        [Test]
        public void GetOdsInstanceAsync_ThrowsNotFoundException_WhenRouteValuesHaveNoOdsContextValue()
        {
            // Arrange
            var odsInstanceId = 1;

            var apiClientContext = CreateApiClientContext(odsInstanceId);

            var odsInstanceConfiguration = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" } },
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration);

            _apiSettings.OdsContextRouteTemplate = "{schoolYear:range(2000,2099)}";
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);

            // Route values of a request whose path matched no endpoint are empty.

            // Act & Assert
            var problemDetails = Assert.ThrowsAsync<NotFoundException>(async () => await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary));

            AssertHelper.All(
                () => problemDetails.Status.ShouldBe(404),
                () => problemDetails.Type.ShouldBe(string.Join(':', EdFiProblemDetailsExceptionBase.BaseTypePrefix, "not-found"))
            );
        }

        [Test]
        public void GetOdsInstanceAsync_ThrowsSecurityAuthorizationException_WhenApiClientContextHasOneOdsInstanceId_AndNoneMatchingAllContextValues()
        {
            // Arrange
            var odsInstanceId = 1;

            var apiClientContext = CreateApiClientContext(odsInstanceId);

            var odsInstanceConfiguration = new OdsInstanceConfiguration(
                1,
                1UL,
                "TheConnectionString",
                new Dictionary<string, string> { { "schoolYear", "2022" } },
                new Dictionary<DerivativeType, string>());

            A.CallTo(() => _apiClientContextProvider.GetApiClientContext()).Returns(apiClientContext);
            A.CallTo(() => _odsInstanceConfigurationProvider.GetByIdAsync(1)).Returns(odsInstanceConfiguration);

            _apiSettings.OdsContextRouteTemplate = "{schoolYear:range(2000,2099)}";
            _odsInstanceSelector = new OdsInstanceSelector(_apiClientContextProvider, _odsInstanceConfigurationProvider, _apiSettings);

            _routeValueDictionary.Add("schoolYear", "2023");
            _routeValueDictionary.Add("controller", "AcademicSubjectDescriptors");
            _routeValueDictionary.Add("action", "GetAll");

            // Act & Assert
            var problemDetails = Assert.ThrowsAsync<SecurityAuthorizationException>(async () => await _odsInstanceSelector.GetOdsInstanceAsync(_routeValueDictionary));

            AssertHelper.All(
                () => problemDetails.Status.ShouldBe(403),
                () => problemDetails.Type.ShouldBe(string.Join(':', EdFiProblemDetailsExceptionBase.BaseTypePrefix, "security:authorization")),
                () => problemDetails.Detail.ShouldBe(SecurityAuthorizationException.DefaultDetail),
                () => ((IEdFiProblemDetails)problemDetails).Errors.ShouldBe(
                    new[] { "The API client is not authorized for an ODS instance matching the route context values [schoolYear=2023]." })
            );
        }

        private static ApiClientContext CreateApiClientContext(params int[] odsInstanceIds)
        {
            return new ApiClientContext(
                odsInstanceIds: odsInstanceIds,
                apiKey: "abc",
                claimSetName: "TestClaimSet",
                educationOrganizationIds: new [] { 1L },
                namespacePrefixes: Array.Empty<string>(),
                profiles: Array.Empty<string>(),
                studentIdentificationSystemDescriptor: null,
                creatorOwnershipTokenId: null,
                ownershipTokenIds: Array.Empty<short>(),
                apiClientId: 123);
        }
    }
}
