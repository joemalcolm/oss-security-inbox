X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/14
Message-ID: <61b40601-2765-4387-88df-709aa893c151@cpansec.org>
Date: Wed, 9 Dec 2026 17:51:05 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-147192: YAML::Tiny versions before 1.77 for Perl take quadratic time to load a value containing a long run of whitespace
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-147192                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-147192

   Distribution:  YAML-Tiny
       Versions:  before 1.77
       MetaCPAN:  https://metacpan.org/dist/YAML-Tiny
       VCS Repo:  https://github.com/Perl-Toolchain-Gang/YAML-Tiny


YAML::Tiny versions before 1.77 for Perl take quadratic time to load a
value containing a long run of whitespace

Description
-----------
YAML::Tiny versions before 1.77 for Perl take quadratic time to load a
value containing a long run of whitespace.

YAML::Tiny reads and writes YAML files with as little code as possible.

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
For deployments that cannot upgrade, reject documents containing
overlong lines before loading them.

Solutions
---------
Upgrade to YAML-Tiny 1.77 or later.

References
----------
https://github.com/Perl-Toolchain-Gang/YAML-Tiny/commit/625bd31b27159f9b56eaf4d106ec47f6ea76b128.patch
https://metacpan.org/release/ETHER/YAML-Tiny-1.77/changes

Credits
-------
Michael Conrad, reporter

