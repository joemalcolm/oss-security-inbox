X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/6
Message-ID: <87pkv19fso.fsf@josefsson.org>
Date: Wed, 16 Dec 2026 20:38:47 +0100
From: Simon Josefsson <simon@...efsson.org>
To: help-gsasl@....org, oss-security@...ts.openwall.com
Subject: Re: [SECURITY ADVISORY] GNU SASL SECURID server-side out-of-bounds with malicious input from unauthenticated client
Content-Type: text/plain; charset=utf-8

All,

Below find the CVE-2026-154106 security advisory for GNU SASL.

/Simon

Simon Josefsson via "Discussion list for GNU Simple Authentication and
Security Layer (SASL)" <help-gsasl@....org> writes:

> * GNU SASL Security Advisory: SECURID server-side out-of-bounds with
> malicious input from unauthenticated client
>
> The Libgsasl SECURID server read out-of-bounds when the client sent
> maliciously formmated strings which weren't NUL terminated.
>
> ** Severity and Vulnerable versions
>
> Severity: Low
>
> SECURID server code was in the initial version 0.0.0 release and in
> various variations up until version 2.2.4.  To our knowledge the SECURID
> server code is rarely enabled in practice.
>
> ** Recommendation
>
> - Upgrade to GNU SASL version 2.2.5 or later.
>
> - Disable SECURID server support.
>
> - Apply the patch to your older GNU SASL release.
>
> ** Patch
>
> The following patch solves the problem:
>
> https://codeberg.org/gsasl/gsasl/commit/ff660fa5dd324f75e2bf6b87fb349ecf9d60283c
>
> ** Credits
>
> This vulnerability was reported by Oscar Uribe <ouribe@...idattacks.com>
> on 2026-12-15 including analysis and proof of concept.  Patch was
> developed by Simon Josefsson.
>
> GNU SASL version 2.2.5 including the fix was released on 2026-12-15.
>
> This advisory was drafted by Simon Josefsson on 2026-12-15.
>

Download attachment "signature.asc" of type "application/pgp-signature" (1288 bytes)
