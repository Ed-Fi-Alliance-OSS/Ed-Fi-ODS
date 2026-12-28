// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Common.Infrastructure.Repositories;
using EdFi.Ods.Common.Validation;
using log4net;
using Polly;

namespace EdFi.Ods.Api.Infrastructure.Pipelines.Put
{
    /// <summary>
    /// Retries a whole create or update pipeline execution after a database deadlock, so that every attempt maps a new
    /// entity and persists it with a new NHibernate session. Retrying inside the failed session does not save the data.
    /// </summary>
    public static class PutPipelineDeadlockRetry
    {
        public static Task<PutResult> ExecuteAsync(
            Func<Task<PutResult>> processAsync,
            string entityTypeName,
            ILog logger,
            CancellationToken cancellationToken)
            => ExecuteAsync(processAsync, entityTypeName, logger, DeadlockPolicyHelper.RetryPolicy, cancellationToken);

        internal static async Task<PutResult> ExecuteAsync(
            Func<Task<PutResult>> processAsync,
            string entityTypeName,
            ILog logger,
            ResiliencePipeline retryPolicy,
            CancellationToken cancellationToken)
        {
            PutResult result = null;

            var resilienceContext = ResilienceContextPool.Shared.Get(cancellationToken);
            resilienceContext.Properties.Set(DeadlockPolicyHelper.LoggerKey, logger);
            resilienceContext.Properties.Set(DeadlockPolicyHelper.EntityTypeNameKey, entityTypeName);

            try
            {
                await retryPolicy.ExecuteAsync(
                    async context =>
                    {
                        bool isRetry = context.Properties.TryGetValue(DeadlockPolicyHelper.RetriesKey, out int retryCount);

                        if (isRetry)
                        {
                            logger.Info($"Retry #{retryCount}: Retrying persistence of '{entityTypeName}'...");
                        }

                        result = await processAsync();

                        // The pipeline steps capture exceptions on the result, so surface deadlocks to the retry policy
                        if (DeadlockPolicyHelper.IsDeadlockError(result.Exception))
                        {
                            throw result.Exception;
                        }

                        if (isRetry && result.Exception == null && result.ValidationResults.IsValid())
                        {
                            logger.Info($"Retry #{retryCount}: Successfully persisted '{entityTypeName}' after {retryCount} retries...");
                        }
                    },
                    resilienceContext);
            }
            catch (Exception ex) when (DeadlockPolicyHelper.IsDeadlockError(ex))
            {
                // Retries are exhausted: the last result already carries the exception for the error response
            }
            finally
            {
                ResilienceContextPool.Shared.Return(resilienceContext);
            }

            return result;
        }
    }
}
