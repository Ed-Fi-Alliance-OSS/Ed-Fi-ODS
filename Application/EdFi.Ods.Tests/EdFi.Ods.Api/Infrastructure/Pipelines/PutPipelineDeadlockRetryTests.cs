// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Api.Infrastructure.Pipelines.Put;
using EdFi.Ods.Common.Infrastructure.Repositories;
using FakeItEasy;
using log4net;
using NHibernate.Exceptions;
using Npgsql;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Infrastructure.Pipelines;

[TestFixture]
public class PutPipelineDeadlockRetryTests
{
    private static PutResult Deadlocked() => new()
    {
        Exception = new GenericADOException(
            "Could not do it.",
            new PostgresException("deadlock detected", "ERROR", "ERROR", PostgresErrorCodes.DeadlockDetected))
    };

    private static Task<PutResult> Execute(Func<Task<PutResult>> processAsync)
        => PutPipelineDeadlockRetry.ExecuteAsync(
            processAsync,
            "Student",
            A.Fake<ILog>(),
            DeadlockPolicyHelper.CreatePipeline(TimeSpan.FromMilliseconds(1)),
            CancellationToken.None);

    [Test]
    public async Task Should_run_the_whole_pipeline_again_and_return_the_successful_result()
    {
        int attempts = 0;
        var success = new PutResult { ResourceWasPersisted = true };

        var result = await Execute(() => Task.FromResult(++attempts < 3 ? Deadlocked() : success));

        attempts.ShouldBe(3);
        result.ShouldBeSameAs(success);
    }

    [Test]
    public async Task Should_return_the_deadlock_exception_when_the_retries_are_exhausted()
    {
        int attempts = 0;

        var result = await Execute(
            () =>
            {
                attempts++;

                return Task.FromResult(Deadlocked());
            });

        attempts.ShouldBe(6);
        result.Exception.ShouldBeOfType<GenericADOException>();
    }

    [Test]
    public async Task Should_not_retry_other_errors()
    {
        int attempts = 0;
        var failure = new PutResult { Exception = new InvalidOperationException() };

        var result = await Execute(
            () =>
            {
                attempts++;

                return Task.FromResult(failure);
            });

        attempts.ShouldBe(1);
        result.ShouldBeSameAs(failure);
    }
}
