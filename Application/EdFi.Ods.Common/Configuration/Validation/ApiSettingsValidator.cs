// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using FluentValidation;

namespace EdFi.Ods.Common.Configuration.Validation;

public class ApiSettingsValidator : AbstractValidator<ApiSettings>
{
    public ApiSettingsValidator()
    {
        RuleFor(x => x.Services).SetValidator(apiSettings => new ServiceSettingsValidator(apiSettings));
        RuleFor(x => x.Caching).SetValidator(apiSettings => new CacheSettingsValidator(apiSettings));
        RuleFor(x => x.TokenRateLimit).SetValidator(new TokenRateLimitSettingsValidator());

        RuleFor(x => x.DefaultPageSize)
            .Must((apiSettings, defaultPageSize) => defaultPageSize >= 0 && defaultPageSize <= apiSettings.DefaultPageSizeLimit)
            .WithMessage(
                x => $"ApiSettings:DefaultPageSize must be 0 (use ApiSettings:DefaultPageSizeLimit) or between 1 and ApiSettings:DefaultPageSizeLimit ({x.DefaultPageSizeLimit}).");
    }
}
