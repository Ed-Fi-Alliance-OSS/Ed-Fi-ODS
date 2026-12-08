// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

namespace EdFi.Ods.Common.Configuration
{
    public class DefaultPageSizeLimitProvider : IDefaultPageSizeLimitProvider
    {
        private readonly int _defaultPageSizeLimit;
        private readonly int _defaultPageSize;

        public DefaultPageSizeLimitProvider(int defaultPageSizeLimit)
            : this(defaultPageSizeLimit, 0)
        {
        }

        public DefaultPageSizeLimitProvider(int defaultPageSizeLimit, int defaultPageSize)
        {
            _defaultPageSizeLimit = defaultPageSizeLimit;
            _defaultPageSize = defaultPageSize > 0 ? defaultPageSize : defaultPageSizeLimit;
        }

        public int GetDefaultPageSizeLimit() => _defaultPageSizeLimit;

        public int GetDefaultPageSize() => _defaultPageSize;
    }
}
