// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

namespace EdFi.SmokeTest.Console.Application
{
    /// <summary>
    ///     Supplies the two inputs of the new-generator SDK's HttpClient BaseAddress: the API server URL
    ///     (OdsApi:Url, the <c>-b</c> option) and the data-management path segment (OdsApi:DataPath) injected
    ///     onto it. This is intentionally a console-local interface rather than a member on the packaged
    ///     <c>EdFi.LoadTools.Engine.ISdkLibraryConfiguration</c>, to avoid a compatibility break for external
    ///     implementers of that published interface.
    /// </summary>
    public interface ISdkDataPathConfiguration
    {
        /// <summary>
        ///     The API server URL as given by <c>-b</c> (OdsApi:Url), for example <c>http://localhost:54746/</c>
        ///     or <c>http://host/WebApi/</c>. Null or empty in legacy mode (<c>-a</c>/<c>-m</c>/<c>-o</c>), where
        ///     the data-management URL is given directly and no server URL exists.
        /// </summary>
        string ServerUrl { get; }

        string DataPath { get; }
    }
}
