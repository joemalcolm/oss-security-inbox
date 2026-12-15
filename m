X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/4
Message-ID: <e435c645-1720-4a8c-a9ca-ab63c81e0ea2@cpansec.org>
Date: Tue, 15 Dec 2026 16:27:41 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-151776: CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an oversized modulus or public exponent in Crypt::PK::RSA import_key
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-151776                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151776

   Distribution:  CryptX
       Versions:  before 0.091_002
       MetaCPAN:  https://metacpan.org/dist/CryptX
       VCS Repo:  https://github.com/DCIT/perl-CryptX


CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an
oversized modulus or public exponent in Crypt::PK::RSA import_key

Description
-----------
CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an
oversized modulus or public exponent in Crypt::PK::RSA import_key.

Crypt::PK::RSA provides RSA public key cryptography.

A key given as a hash of hex strings, a JWK or an ssh-rsa key has each
component converted to a number before its size is compared with a
fixed buffer, 1024 bytes for the modulus and 128 bytes for the public
exponent. The conversion takes time quadratic in the component's
length, so an oversized one is rejected only after that time is spent.
A DER or PEM key has no limit on its public exponent. It is accepted,
and each later public key operation takes time proportional to the
exponent's length.

An attacker who can supply an RSA public key can make import_key, and
each signature verification with a key it accepts, take seconds of CPU
time.

Problem types
-------------
- CWE-407 Inefficient Algorithmic Complexity

Solutions
---------
Upgrade to CryptX 0.092 or later.

References
----------
https://github.com/DCIT/perl-CryptX/commit/aa0f11c1485b031c5a0e7e568e5e160d0caa1989.patch
https://github.com/DCIT/perl-CryptX/security/advisories/GHSA-qpmj-77hq-wc76
https://metacpan.org/release/MIK/CryptX-0.092/changes

