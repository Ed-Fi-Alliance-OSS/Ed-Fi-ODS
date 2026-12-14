// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

namespace EdFi.Ods.Common.Configuration
{
    public interface IDefaultPageSizeLimitProvider
    {
        /// <summary>
        /// Gets the maximum number of items a client can request in a single page (using limit or pageSize).
        /// </summary>
        int GetDefaultPageSizeLimit();

        /// <summary>
        /// Gets the number of items returned in a page when the client does not specify limit or pageSize.
        /// Implementations that do not provide it return the maximum page size, which was the behavior before
        /// the default page size could be configured.
        /// </summary>
        int GetDefaultPageSize() => GetDefaultPageSizeLimit();
    }
}
