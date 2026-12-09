X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/16
Message-ID: <8a966576-f037-41dc-95b9-94b1b7ec5db7@cpansec.org>
Date: Wed, 9 Dec 2026 17:55:15 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-147373: Uniform::HTMX versions before 0.18 for Perl allow CPU exhaustion via quadratic whitespace trimming of htmx request headers in is_htmx, is_boosted and is_history_restore
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-147373                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-147373

   Distribution:  Uniform-HTMX
       Versions:  before 0.18
       MetaCPAN:  https://metacpan.org/dist/Uniform-HTMX
       VCS Repo:  https://github.com/haxmeister/perl-Uniform-HTMX


Uniform::HTMX versions before 0.18 for Perl allow CPU exhaustion via
quadratic whitespace trimming of htmx request headers in is_htmx,
is_boosted and is_history_restore

Description
-----------
Uniform::HTMX versions before 0.18 for Perl allow CPU exhaustion via
quadratic whitespace trimming of htmx request headers in is_htmx,
is_boosted and is_history_restore.

Uniform::HTMX is a framework-agnostic base layer for htmx
communication.

The HX-Request, HX-Boosted and HX-History-Restore-Request values are
trimmed with s/^\s+|\s+$//g before being compared with "true". When a
value holds a long run of whitespace followed by another character,
\s+$ is retried at every offset of the run, so the trim takes time
quadratic in the length of the run.

A remote attacker can send such a header in any request to an
application that calls one of these methods. Uniform::HTMX places no
limit on the length of the value.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to Uniform-HTMX 0.18 or later.

References
----------
https://github.com/haxmeister/perl-Uniform-HTMX/commit/8a6c279bcd068b33879be2934851ae10016617f7.patch
https://metacpan.org/release/HAX/Uniform-HTMX-0.18/changes

