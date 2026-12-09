X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/15
Message-ID: <91c7dd2d-620e-47bf-b584-3b2fa73bf31a@cpansec.org>
Date: Wed, 9 Dec 2026 17:51:47 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-148636: CPAN::Meta::YAML versions before 0.021 for Perl take quadratic time to load a value containing a long run of whitespace
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-148636                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-148636

   Distribution:  CPAN-Meta-YAML
       Versions:  before 0.021
       MetaCPAN:  https://metacpan.org/dist/CPAN-Meta-YAML
       VCS Repo: https://github.com/Perl-Toolchain-Gang/CPAN-Meta-YAML

   Distribution:  perl
       Versions:  from 5.13.9 through 5.45.5
       MetaCPAN:  https://metacpan.org/dist/perl
       VCS Repo:  https://github.com/Perl/perl5


CPAN::Meta::YAML versions before 0.021 for Perl take quadratic time to
load a value containing a long run of whitespace

Description
-----------
CPAN::Meta::YAML versions before 0.021 for Perl take quadratic time to
load a value containing a long run of whitespace.

CPAN::Meta::YAML reads and writes a subset of YAML for CPAN Meta files.

Trailing whitespace is stripped from each scalar value with s/\s*\z//.
Because \s* can match the empty string, the match is attempted at every
offset, and inside a run of whitespace followed by another character
each attempt scans the rest of the run before failing. The time grows
with the square of the run's length.

An attacker who can supply a YAML document can exhaust CPU with a
single long line.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Workarounds
-----------
Install CPAN-Meta-YAML 0.021 or later into your @INC include path, so
it takes precedence over the vulnerable core module shipped with Perl.

Solutions
---------
Upgrade to CPAN-Meta-YAML 0.021 or later.

References
----------
https://metacpan.org/release/ETHER/CPAN-Meta-YAML-0.021/diff/ETHER/CPAN-Meta-YAML-0.020#lib/CPAN/Meta/YAML.pm
https://metacpan.org/release/ETHER/CPAN-Meta-YAML-0.021/changes

