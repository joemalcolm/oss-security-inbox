X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/29/5
Message-ID: <7c805660-7ad4-4eec-a4ed-cf42f38518d4@cpansec.org>
Date: Tue, 29 Dec 2026 13:45:47 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-144985: Tie::RangeHash versions through 1.05 for Perl return the value of an arbitrary range when a numeric range hash is given a NaN key
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-144985                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-144985

   Distribution:  Tie-RangeHash
       Versions:  through 1.05
       MetaCPAN:  https://metacpan.org/dist/Tie-RangeHash


Tie::RangeHash versions through 1.05 for Perl return the value of an
arbitrary range when a numeric range hash is given a NaN key

Description
-----------
Tie::RangeHash versions through 1.05 for Perl return the value of an
arbitrary range when a numeric range hash is given a NaN key.

Tie::RangeHash allows hashes to associate values with a range of keys.

With the TYPE_NUMBER option, keys are compared to the bounds of each
range using the `<=>` operator, which returns undef for NaN. The
undefined result is taken to mean that the key is within the range, so
a string such as "nan" matches whichever range is compared first. In
1.x versions, storing to such a key replaces the value of the matched
range.

An attacker who supplies the key may read or replace the value of a
range that the application meant to exclude, since a check such as `die
if $n < 1000` does not reject NaN.

Problem types
-------------
- CWE-1287 Improper Validation of Specified Type of Input

Workarounds
-----------
No fixed release is available. Apply the patch.

For deployments that cannot apply the patch, only use untrusted input
as a key after checking that it is a decimal number, for example

     die "Invalid key" unless $key =~ /\A-?[0-9]+(?:\.[0-9]+)?\z/;

References
----------
https://metacpan.org/release/RRWO/Tie-RangeHash-1.05/source/lib/Tie/RangeHash.pm#L141
https://security.metacpan.org/patches/T/Tie-RangeHash/1.05/CVE-2026-144985-r1.patch



