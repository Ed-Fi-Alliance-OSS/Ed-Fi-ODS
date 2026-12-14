// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using EdFi.Common.Security;
using EdFi.Ods.Api.Security.Authentication;
using FakeItEasy;
using NUnit.Framework;
using Shouldly;

namespace EdFi.Ods.Tests.EdFi.Ods.Api.Authentication;

[TestFixture]
public class ConstantTimeUnhashedSecretVerifierTests
{
    private ISecretVerifier _hashedSecretVerifier;
    private ConstantTimeUnhashedSecretVerifier _verifier;

    [SetUp]
    public void SetUp()
    {
        _hashedSecretVerifier = A.Fake<ISecretVerifier>();
        _verifier = new ConstantTimeUnhashedSecretVerifier(_hashedSecretVerifier);
    }

    // Same results as the == comparison of the EdFi.Common verifiers: an ordinal comparison of UTF-16 code units
    [TestCase("secret", "secret", true)]
    [TestCase("secret", "secreT", false)]
    [TestCase("secret", "secret ", false)]
    [TestCase("secret", "", false)]
    [TestCase("", "", true)]
    [TestCase("ñandú", "ñandú", true)]
    [TestCase("ñandú", "nandu", false)]
    [TestCase("\u00E9", "e\u0301", false)] // Composed and decomposed é
    [TestCase(null, null, true)]
    [TestCase(null, "secret", false)]
    [TestCase("secret", null, false)]
    public void SecretNotHashed_VerifySecret_ShouldMatchAnOrdinalComparison(
        string presentedSecret,
        string actualSecret,
        bool expected)
    {
        var result = _verifier.VerifySecret("key", presentedSecret, new ApiClientSecret { Secret = actualSecret });

        result.ShouldBe(expected);
        A.CallTo(_hashedSecretVerifier).MustNotHaveHappened();
    }

    // Built at run time: attribute arguments are stored as UTF-8, which turns lone surrogates into U+FFFD
    [Test]
    public void DifferentLoneSurrogates_VerifySecret_ShouldNotMatch()
    {
        var presentedSecret = new string((char) 0xD800, 1);
        var actualSecret = new string((char) 0xDBFF, 1);

        // An encoding to UTF-8 would turn both into U+FFFD and make them equal
        _verifier.VerifySecret("key", presentedSecret, new ApiClientSecret { Secret = actualSecret }).ShouldBeFalse();
        _verifier.VerifySecret("key", presentedSecret, new ApiClientSecret { Secret = presentedSecret }).ShouldBeTrue();
    }

    [TestCase(true)]
    [TestCase(false)]
    public void SecretHashed_VerifySecret_ShouldReturnTheHashedSecretVerifierResult(bool hashedResult)
    {
        var actualSecret = new ApiClientSecret { Secret = "hash", IsHashed = true };
        A.CallTo(() => _hashedSecretVerifier.VerifySecret("key", "secret", actualSecret)).Returns(hashedResult);

        _verifier.VerifySecret("key", "secret", actualSecret).ShouldBe(hashedResult);

        A.CallTo(() => _hashedSecretVerifier.VerifySecret("key", "secret", actualSecret)).MustHaveHappenedOnceExactly();
    }

    [Test]
    public void NoHashedSecretVerifier_VerifyHashedSecret_ShouldThrowAsPlainTextSecretVerifierDoes()
    {
        var verifier = new ConstantTimeUnhashedSecretVerifier();
        var actualSecret = new ApiClientSecret { Secret = "hash", IsHashed = true };

        Should.Throw<ArgumentException>(() => verifier.VerifySecret("key", "secret", actualSecret))
            .Message.ShouldBe(Should.Throw<ArgumentException>(
                () => new PlainTextSecretVerifier().VerifySecret("key", "secret", actualSecret)).Message);
    }
}
