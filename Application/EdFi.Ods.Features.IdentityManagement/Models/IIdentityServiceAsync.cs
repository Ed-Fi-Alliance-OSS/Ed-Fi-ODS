// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

namespace EdFi.Ods.Features.IdentityManagement.Models
{
    /// <summary>
    /// Implement this interface if the supporting service supports asynchronous methods 
    /// </summary>
    /// <remarks>
    /// <c>IdentitiesControllerBase</c> and the controllers derived from it only check the IdentityManagement
    /// authorization policy, which requires the identity management claim. They do not check the caller's
    /// education organizations. Implementations are responsible for authorizing every operation against the
    /// caller. Read the caller on each call from <see cref="EdFi.Ods.Common.Security.IApiClientContextProvider" />
    /// and do not keep it in a field. Its EducationOrganizationIds are only the education organizations assigned
    /// to the API client; they do not include the organizations below them, such as a district's schools.
    /// <see cref="Response" /> must return results only to the API client that
    /// submitted the request.
    /// </remarks>
    public interface IIdentityServiceAsync<in TSearchRequest, TSearchResponse, TIdentityResponse>
        where TSearchRequest : IdentitySearchRequest
        where TSearchResponse : IdentitySearchResponse<TIdentityResponse>
        where TIdentityResponse : IdentityResponse
    {
        /// <summary>
        /// Which IdentityServices does the supporting service implement
        /// </summary>
        IdentityServiceCapabilities IdentityServiceCapabilities { get; }

        /// <summary>
        /// Begin an asynchronous request to find existing identities by their identifiers
        /// </summary>
        /// <param name="findRequest"></param>
        /// <returns>An identity response status of: Success</returns>
        Task<IdentityResponseStatus<string>> Find(params string[] findRequest);

        /// <summary>
        /// Begin an asynchronous request to search for exact and potential identity matches
        /// </summary>
        /// <param name="searchRequest"></param>
        /// <returns>An identity response status of: Success</returns>
        Task<IdentityResponseStatus<string>> Search(params TSearchRequest[] searchRequest);

        /// <summary>
        /// Retrieve the results from a previously submitted search
        /// </summary>
        /// <param name="requestToken">a unique string representing the request</param>
        /// <returns>An identity response status of: Incomplete, Success with IdentityResponse[], or NotFound</returns>
        Task<IdentityResponseStatus<TSearchResponse>> Response(string requestToken);
    }
}
