// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Common.Security;
using EdFi.Ods.Api.Controllers;
using EdFi.Ods.Api.Models.Tokens;
using EdFi.Ods.Api.Providers;
using EdFi.Ods.Api.Security.Authentication;
using EdFi.Ods.Common.Configuration;
using FakeItEasy;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Options;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Controllers;

[TestFixture]
public class TokenControllerRateLimitTests
{
    private const string ClientCredentialsGrantType = "client_credentials";

    private IApiClientAuthenticator _apiClientAuthenticator;
    private TokenRequestRateLimiter _rateLimiter;

    [SetUp]
    public void SetUp()
    {
        _apiClientAuthenticator = A.Fake<IApiClientAuthenticator>();

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync(A<string>._, A<string>._))
            .Returns(new ApiClientAuthenticator.AuthenticationResult { IsAuthenticated = false });

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "rightSecret"))
            .Returns(
                new ApiClientAuthenticator.AuthenticationResult
                {
                    IsAuthenticated = true,
                    ApiClientDetails = new ApiClientDetails { ApiKey = "clientId", ApiClientId = 1 }
                });
    }

    [TearDown]
    public void TearDown() => _rateLimiter?.Dispose();

    [Test]
    public async Task When_disabled_repeated_failures_are_not_limited()
    {
        var controller = CreateController(new TokenRateLimitSettings());

        for (int i = 0; i < 50; i++)
        {
            (await controller.PostAsync(Request("clientId", "wrongSecret"))).ShouldBeOfType<UnauthorizedObjectResult>();
        }

        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
    }

    [Test]
    public async Task Requests_over_the_IP_address_limit_get_429_without_authenticating()
    {
        var controller = CreateController(Enabled(permitsPerIpAddress: 2));

        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();

        var actionResult = await controller.PostAsync(Request("clientId", "rightSecret"));

        AssertTooManyRequests(actionResult, controller);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync(A<string>._, A<string>._))
            .MustHaveHappenedTwiceExactly();
    }

    [Test]
    public async Task Another_IP_address_is_not_affected_by_the_limit_of_the_first()
    {
        var controller = CreateController(Enabled(permitsPerIpAddress: 1));

        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
        AssertTooManyRequests(await controller.PostAsync(Request("clientId", "rightSecret")), controller);

        controller.HttpContext.Connection.RemoteIpAddress = IPAddress.Parse("192.0.2.20");

        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
    }

    [Test]
    public async Task A_client_id_over_its_failed_authentication_limit_gets_429_even_with_the_right_secret()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 3));

        for (int i = 0; i < 3; i++)
        {
            (await controller.PostAsync(Request("clientId", "wrongSecret"))).ShouldBeOfType<UnauthorizedObjectResult>();
        }

        AssertTooManyRequests(await controller.PostAsync(Request("clientId", "rightSecret")), controller);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "rightSecret"))
            .MustNotHaveHappened();
    }

    [Test]
    public async Task Successful_authentications_do_not_count_toward_the_client_id_limit()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));

        for (int i = 0; i < 10; i++)
        {
            (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
        }
    }

    [Test]
    public async Task Failures_for_one_client_id_do_not_limit_another()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));

        (await controller.PostAsync(Request("otherClientId", "wrongSecret"))).ShouldBeOfType<UnauthorizedObjectResult>();
        AssertTooManyRequests(await controller.PostAsync(Request("otherClientId", "wrongSecret")), controller);

        (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<OkObjectResult>();
    }

    [Test]
    public async Task A_client_id_over_its_limit_gets_a_message_about_failed_authentications()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));

        await controller.PostAsync(Request("clientId", "wrongSecret"));

        var objectResult = (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<ObjectResult>();
        objectResult.Value.ShouldBeOfType<TokenError>().Error_description.ShouldContain("failed authentications");
    }

    [Test]
    public async Task Requests_sent_together_for_one_client_id_authenticate_one_at_a_time_within_its_limit()
    {
        var authenticationStarted = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        var releaseAuthentication = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "wrongSecret"))
            .ReturnsLazily(
                async () =>
                {
                    authenticationStarted.TrySetResult();
                    await releaseAuthentication.Task;
                    return new ApiClientAuthenticator.AuthenticationResult { IsAuthenticated = false };
                });

        CreateController(Enabled(failedAttemptsPerClientId: 1));

        // Each request has its own controller, as in the API, and they share the limiter
        var requests = Enumerable.Range(0, 5)
            .Select(_ => Task.Run(() => CreateController(_rateLimiter).PostAsync(Request("clientId", "wrongSecret"))))
            .ToArray();

        await authenticationStarted.Task;
        await Task.Delay(200);
        releaseAuthentication.SetResult();

        var results = await Task.WhenAll(requests);

        results.Count(r => r is UnauthorizedObjectResult).ShouldBe(1);
        results.Count(r => r is ObjectResult { StatusCode: StatusCodes.Status429TooManyRequests }).ShouldBe(4);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync(A<string>._, A<string>._))
            .MustHaveHappenedOnceExactly();
    }

    [Test]
    public async Task A_client_id_over_its_limit_in_the_Authorization_header_gets_429_without_authenticating()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 2));

        for (int i = 0; i < 2; i++)
        {
            (await PostWithBasicHeader(controller, "clientId", "wrongSecret")).ShouldBeOfType<UnauthorizedObjectResult>();
        }

        AssertTooManyRequests(await PostWithBasicHeader(controller, "clientId", "rightSecret"), controller);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync(A<string>._, A<string>._))
            .MustHaveHappenedTwiceExactly();
    }

    [Test]
    public async Task Header_credentials_tried_decoded_and_as_received_count_one_failure_for_each_client_id()
    {
        // "a+b" decodes to "a b", so a failure is tried with both client_ids
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));

        (await PostWithBasicHeader(controller, "a+b", "wrongSecret")).ShouldBeOfType<UnauthorizedObjectResult>();

        _rateLimiter.IsClientIdAllowed("a b", out _).ShouldBeFalse();
        _rateLimiter.IsClientIdAllowed("a+b", out _).ShouldBeFalse();
    }

    [Test]
    public async Task Header_credentials_as_received_are_not_tried_when_that_client_id_is_over_its_limit()
    {
        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));
        _rateLimiter.RecordFailedAuthentication("a+b");

        AssertTooManyRequests(await PostWithBasicHeader(controller, "a+b", "rightSecret"), controller);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("a+b", A<string>._)).MustNotHaveHappened();
    }

    [Test]
    public async Task A_client_that_logs_in_with_credentials_as_received_does_not_use_up_its_limit()
    {
        // "right+Secret" decodes to "right Secret", which fails; the value as received is the client's secret
        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "right+Secret"))
            .Returns(
                new ApiClientAuthenticator.AuthenticationResult
                {
                    IsAuthenticated = true,
                    ApiClientDetails = new ApiClientDetails { ApiKey = "clientId", ApiClientId = 1 }
                });

        var controller = CreateController(Enabled(failedAttemptsPerClientId: 1));

        for (int i = 0; i < 3; i++)
        {
            (await PostWithBasicHeader(controller, "clientId", "right+Secret")).ShouldBeOfType<OkObjectResult>();
        }

        _rateLimiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    [Test]
    public async Task Requests_over_the_waiting_limit_for_a_client_id_get_a_message_about_requests_at_the_same_time()
    {
        var authenticationStarted = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        var releaseAuthentication = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "rightSecret"))
            .ReturnsLazily(
                async () =>
                {
                    authenticationStarted.TrySetResult();
                    await releaseAuthentication.Task;

                    return new ApiClientAuthenticator.AuthenticationResult
                    {
                        IsAuthenticated = true,
                        ApiClientDetails = new ApiClientDetails { ApiKey = "clientId", ApiClientId = 1 }
                    };
                });

        // One request may wait while another authenticates
        CreateController(Enabled(permitsPerIpAddress: 1));

        var first = Task.Run(() => CreateController(_rateLimiter, "192.0.2.11").PostAsync(Request("clientId", "rightSecret")));
        await authenticationStarted.Task;

        var waiting = Task.Run(() => CreateController(_rateLimiter, "192.0.2.12").PostAsync(Request("clientId", "rightSecret")));
        await Task.Delay(200);

        var controller = CreateController(_rateLimiter, "192.0.2.13");
        var objectResult = (await controller.PostAsync(Request("clientId", "rightSecret"))).ShouldBeOfType<ObjectResult>();

        releaseAuthentication.SetResult();

        objectResult.StatusCode.ShouldBe(StatusCodes.Status429TooManyRequests);
        objectResult.Value.ShouldBeOfType<TokenError>().Error_description.ShouldContain("at the same time");

        (await first).ShouldBeOfType<OkObjectResult>();
        (await waiting).ShouldBeOfType<OkObjectResult>();
        _rateLimiter.IsClientIdAllowed("clientId", out _).ShouldBeTrue();
    }

    [Test]
    public async Task A_request_whose_client_disconnects_while_it_waits_gets_499_without_an_exception()
    {
        var releaseAuthentication = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);
        var authenticationStarted = new TaskCompletionSource(TaskCreationOptions.RunContinuationsAsynchronously);

        A.CallTo(() => _apiClientAuthenticator.TryAuthenticateAsync("clientId", "wrongSecret"))
            .ReturnsLazily(
                async () =>
                {
                    authenticationStarted.TrySetResult();
                    await releaseAuthentication.Task;
                    return new ApiClientAuthenticator.AuthenticationResult { IsAuthenticated = false };
                });

        CreateController(Enabled());

        var first = Task.Run(() => CreateController(_rateLimiter).PostAsync(Request("clientId", "wrongSecret")));
        await authenticationStarted.Task;

        using var requestAborted = new CancellationTokenSource();
        var controller = CreateController(_rateLimiter);
        controller.HttpContext.RequestAborted = requestAborted.Token;

        var waiting = controller.PostAsync(Request("clientId", "wrongSecret"));
        requestAborted.Cancel();

        (await waiting).ShouldBeOfType<StatusCodeResult>().StatusCode.ShouldBe(StatusCodes.Status499ClientClosedRequest);

        releaseAuthentication.SetResult();
        await first;
    }

    private TokenController CreateController(TokenRateLimitSettings settings)
    {
        _rateLimiter = new TokenRequestRateLimiter(new ApiSettings { TokenRateLimit = settings });

        return CreateController(_rateLimiter);
    }

    private TokenController CreateController(ITokenRequestRateLimiter rateLimiter, string ipAddress = "192.0.2.10")
    {
        var tokenRequestProvider = new ClientCredentialsTokenRequestProvider(
            _apiClientAuthenticator,
            A.Fake<IAccessTokenFactory>(),
            new OptionsWrapper<SecuritySettings>(new SecuritySettings()));

        var httpContext = new DefaultHttpContext();
        httpContext.Connection.RemoteIpAddress = IPAddress.Parse(ipAddress);

        return new TokenController(tokenRequestProvider, rateLimiter)
        {
            ControllerContext = new ControllerContext { HttpContext = httpContext }
        };
    }

    private static TokenRateLimitSettings Enabled(int permitsPerIpAddress = 100, int failedAttemptsPerClientId = 100)
        => new()
        {
            Enabled = true,
            PermitsPerIpAddress = permitsPerIpAddress,
            FailedAttemptsPerClientId = failedAttemptsPerClientId,
            WindowSeconds = 60
        };

    private static Task<IActionResult> PostWithBasicHeader(TokenController controller, string clientId, string clientSecret)
    {
        controller.Request.Headers.Authorization =
            "Basic " + Convert.ToBase64String(Encoding.UTF8.GetBytes($"{clientId}:{clientSecret}"));

        return controller.PostAsync(new TokenRequest { Grant_type = ClientCredentialsGrantType });
    }

    private static TokenRequest Request(string clientId, string clientSecret)
        => new()
        {
            Grant_type = ClientCredentialsGrantType,
            Client_id = clientId,
            Client_secret = clientSecret
        };

    private static void AssertTooManyRequests(IActionResult actionResult, TokenController controller)
    {
        var objectResult = actionResult.ShouldBeOfType<ObjectResult>();

        objectResult.ShouldSatisfyAllConditions(
            () => objectResult.StatusCode.ShouldBe(StatusCodes.Status429TooManyRequests),
            () => objectResult.Value.ShouldBeOfType<TokenError>().Error.ShouldBe(TokenErrorType.InvalidRequest),
            () => int.Parse(controller.Response.Headers.RetryAfter.ToString()).ShouldBeInRange(1, 60));
    }
}
