X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/13/2
Message-ID: <87o6aputdi.fsf@gentoo.org>
Date: Sun, 13 Dec 2026 14:50:49 +0000
From: Sam James <sam@...too.org>
To: oss-security@...ts.openwall.com
Subject: Re: Dropbear 2026.95 release with fix to CVE-2026-146431 and more
Content-Type: text/plain; charset=utf-8

Harry Sintonen <sintonen@....fi> writes:

> Since this hasn't been mentioned here already: Dropbear 2026.95 has
> been released with several security fixes. The release changes are
> listed in
> https://github.com/mkj/dropbear/releases/tag/DROPBEAR_2026.95 but here
> are the security related changes:
>
> - Security: Fix network-visible timing variation in ecdsa signing
> that could expose private keys. Number of signatures required:
> P-256 64-bit ~1.3M-2.0M
> P-256 32-bit ~1300-2000
> P-384 64-bit ~335M-420M
> P-384 32-bit ~26M-31M
> P-521 64-bit ~3e13
> P-521 32-bit ~5M-6M
> (varies with 32/64 bit platforms)
>
> The majority of the fix is in libtomcrypt. Builds with non-bundled
> libtomcrypt require a patched/updated libtomcrypt system library.

Thanks. I see https://github.com/libtom/libtomcrypt/issues/568 is
pending but I don't see an active backports branch and develop changed a
lot since the last release, so I'll look at grabbing changes to
dropbear's libtomcrypt & libtommath dirs while at it.

> [...]

sam

Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
