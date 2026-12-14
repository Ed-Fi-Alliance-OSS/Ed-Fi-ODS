// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Net;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Api.Security.Authentication;
using EdFi.Ods.Common.Configuration;
using EdFi.Ods.Common.Context;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Authentication;

[TestFixture]
public class TokenRequestRateLimiterTests
{
    private static readonly IPAddress _ipAddress = IPAddress.Parse("192.0.2.10");
    private static readonly IPAddress _otherIpAddress = IPAddress.Parse("192.0.2.20");

    [Test]
    public void When_disabled_every_request_is_allowed()
    {
        using var limiter = new TokenRequestRateLimiter(new ApiSettings());

        for (int i = 0; i < 100; i++)
        {
            limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeTrue();
            limiter.RecordFailedAuthentication("clientId");
        }

        limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    [Test]
    public void Requests_from_an_IP_address_are_rejected_once_its_limit_is_reached()
    {
        using var limiter = CreateLimiter(permitsPerIpAddress: 3);

        for (int i = 0; i < 3; i++)
        {
            limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeTrue();
        }

        limiter.TryAcquireForIpAddress(_ipAddress, out var retryAfter).ShouldBeFalse();

        retryAfter.ShouldBeGreaterThan(TimeSpan.Zero);
        retryAfter.ShouldBeLessThanOrEqualTo(TimeSpan.FromSeconds(60));
    }

    [Test]
    public void Each_IP_address_has_its_own_limit()
    {
        using var limiter = CreateLimiter(permitsPerIpAddress: 1);

        limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeTrue();
        limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeFalse();

        limiter.TryAcquireForIpAddress(_otherIpAddress, out _).ShouldBeTrue();
    }

    [Test]
    public void Requests_without_a_known_IP_address_share_one_limit()
    {
        using var limiter = CreateLimiter(permitsPerIpAddress: 1);

        limiter.TryAcquireForIpAddress(null, out _).ShouldBeTrue();
        limiter.TryAcquireForIpAddress(null, out _).ShouldBeFalse();
    }

    [Test]
    public void Checking_a_client_id_does_not_count_as_an_attempt()
    {
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 1);

        for (int i = 0; i < 10; i++)
        {
            limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
        }
    }

    [Test]
    public void A_client_id_is_rejected_once_its_failed_authentications_reach_the_limit()
    {
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 2);

        limiter.RecordFailedAuthentication("clientId");
        limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();

        limiter.RecordFailedAuthentication("clientId");
        limiter.IsClientIdAllowed("clientId", out var retryAfter).ShouldBeFalse();

        retryAfter.ShouldBeGreaterThan(TimeSpan.Zero);
    }

    [Test]
    public void Each_client_id_has_its_own_limit()
    {
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 1);

        limiter.RecordFailedAuthentication("clientId");

        limiter.IsClientIdAllowed("clientId", out _).ShouldBeFalse();
        limiter.IsClientIdAllowed("otherClientId", out _).ShouldBeTrue();
    }

    [Test]
    public void Client_ids_that_differ_only_in_case_or_trailing_spaces_share_a_limit()
    {
        // SQL Server finds the same client for all of them
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 3);

        limiter.RecordFailedAuthentication("clientId");
        limiter.RecordFailedAuthentication("CLIENTID");
        limiter.RecordFailedAuthentication("clientId  ");

        limiter.IsClientIdAllowed("ClientId", out _).ShouldBeFalse();
    }

    [Test]
    public void A_client_id_longer_than_the_Key_column_is_cut_before_its_trailing_spaces_are_ignored()
    {
        // SQL Server cuts the value to nvarchar(50), then ignores the spaces left at the end
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 1);

        limiter.RecordFailedAuthentication(new string('a', 48) + "  b");

        limiter.IsClientIdAllowed(new string('a', 48), out _).ShouldBeFalse();
    }

    [Test]
    public void Trailing_characters_other_than_spaces_are_not_ignored()
    {
        // SQL Server ignores only trailing spaces, not tabs or no-break spaces
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 1);

        limiter.RecordFailedAuthentication("clientId\t");
        limiter.RecordFailedAuthentication("clientId ");

        limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    [Test]
    public void A_client_id_has_its_own_limit_in_each_tenant()
    {
        var tenantContextProvider = A.Fake<IContextProvider<TenantConfiguration>>();
        using var limiter = CreateLimiter(failedAttemptsPerClientId: 1, tenantContextProvider: tenantContextProvider);

        A.CallTo(() => tenantContextProvider.Get()).Returns(new TenantConfiguration { TenantIdentifier = "TenantA" });
        limiter.RecordFailedAuthentication("clientId");
        limiter.IsClientIdAllowed("clientId", out _).ShouldBeFalse();

        A.CallTo(() => tenantContextProvider.Get()).Returns(new TenantConfiguration { TenantIdentifier = "TenantB" });
        limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    [Test]
    public async Task A_client_id_waits_for_its_turn_while_another_authentication_for_it_is_in_progress()
    {
        using var limiter = CreateLimiter();

        var firstTurn = await limiter.WaitForClientIdTurnAsync(new[] { "clientId" }, CancellationToken.None);
        var secondTurn = limiter.WaitForClientIdTurnAsync(new[] { "CLIENTID" }, CancellationToken.None).AsTask();
        var otherClientTurn = await limiter.WaitForClientIdTurnAsync(new[] { "otherClientId" }, CancellationToken.None);

        otherClientTurn.ShouldNotBeNull();
        (await Task.WhenAny(secondTurn, Task.Delay(200))).ShouldNotBe(secondTurn);

        firstTurn.Dispose();

        (await secondTurn).ShouldNotBeNull();
    }

    [Test]
    public async Task A_client_id_gets_no_turn_when_too_many_requests_are_waiting()
    {
        using var limiter = CreateLimiter(permitsPerIpAddress: 1);

        using var firstTurn = await limiter.WaitForClientIdTurnAsync(new[] { "clientId" }, CancellationToken.None);
        var waitingTurn = limiter.WaitForClientIdTurnAsync(new[] { "clientId" }, CancellationToken.None);

        (await limiter.WaitForClientIdTurnAsync(new[] { "clientId" }, CancellationToken.None)).ShouldBeNull();

        firstTurn.Dispose();
        (await waitingTurn).ShouldNotBeNull();
    }

    [Test]
    public async Task A_turn_for_two_client_ids_waits_for_both_and_takes_one_turn_when_they_are_the_same()
    {
        using var limiter = CreateLimiter();

        var otherClientTurn = await limiter.WaitForClientIdTurnAsync(new[] { "a+b" }, CancellationToken.None);
        var bothTurn = limiter.WaitForClientIdTurnAsync(new[] { "a b", "a+b" }, CancellationToken.None).AsTask();

        (await Task.WhenAny(bothTurn, Task.Delay(200))).ShouldNotBe(bothTurn);

        otherClientTurn.Dispose();
        (await bothTurn).Dispose();

        // A client_id that is the same both ways, for example when only the secret changed, takes a single turn
        var sameClientIdTurn = limiter.WaitForClientIdTurnAsync(new[] { "clientId", "CLIENTID " }, CancellationToken.None).AsTask();
        (await Task.WhenAny(sameClientIdTurn, Task.Delay(1000))).ShouldBe(sameClientIdTurn);
        (await sameClientIdTurn).ShouldNotBeNull();
    }

    [Test]
    public void A_warning_is_returned_when_forwarded_headers_are_accepted_from_any_client()
    {
        var apiSettings = new ApiSettings
        {
            TokenRateLimit = new TokenRateLimitSettings { Enabled = true },
            UseReverseProxyHeaders = true
        };

        TokenRequestRateLimiter.GetProxyConfigurationWarning(apiSettings).ShouldContain("X-Forwarded-For");

        apiSettings.KnownProxies.Add("10.0.0.1");
        TokenRequestRateLimiter.GetProxyConfigurationWarning(apiSettings).ShouldBeNull();

        apiSettings.KnownProxies.Clear();
        apiSettings.TokenRateLimit.Enabled = false;
        TokenRequestRateLimiter.GetProxyConfigurationWarning(apiSettings).ShouldBeNull();

        apiSettings.TokenRateLimit.Enabled = true;
        apiSettings.UseReverseProxyHeaders = false;
        TokenRequestRateLimiter.GetProxyConfigurationWarning(apiSettings).ShouldBeNull();
    }

    [Test]
    public void Requests_are_allowed_again_when_the_window_ends()
    {
        using var limiter = CreateLimiter(permitsPerIpAddress: 1, failedAttemptsPerClientId: 1, windowSeconds: 1);

        limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeTrue();
        limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeFalse();
        limiter.RecordFailedAuthentication("clientId");
        limiter.IsClientIdAllowed("clientId", out _).ShouldBeFalse();

        System.Threading.Thread.Sleep(TimeSpan.FromSeconds(2.5));

        limiter.TryAcquireForIpAddress(_ipAddress, out _).ShouldBeTrue();
        limiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    private static TokenRequestRateLimiter CreateLimiter(
        int permitsPerIpAddress = 30,
        int failedAttemptsPerClientId = 10,
        int windowSeconds = 60,
        IContextProvider<TenantConfiguration> tenantContextProvider = null)
        => new(
            new ApiSettings
            {
                TokenRateLimit = new TokenRateLimitSettings
                {
                    Enabled = true,
                    PermitsPerIpAddress = permitsPerIpAddress,
                    FailedAttemptsPerClientId = failedAttemptsPerClientId,
                    WindowSeconds = windowSeconds
                }
            },
            tenantContextProvider);
}
