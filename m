X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/5
Message-ID: <6f873a97-5d64-4080-aa6a-1741cd3d5792@cpansec.org>
Date: Tue, 15 Dec 2026 16:30:32 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-119252: Error versions before 0.17032 for Perl allow CPU exhaustion via quadratic regex backtracking on the exception message in Error::Simple new
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-119252                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-119252

   Distribution:  Error
       Versions:  before 0.17032
       MetaCPAN:  https://metacpan.org/dist/Error
       VCS Repo:  https://github.com/shlomif/perl-error.pm


Error versions before 0.17032 for Perl allow CPU exhaustion via
quadratic regex backtracking on the exception message in Error::Simple
new

Description
-----------
Error versions before 0.17032 for Perl allow CPU exhaustion via
quadratic regex backtracking on the exception message in Error::Simple
new.

Error provides object-oriented exception handling with try and catch
blocks.

The constructor removes a trailing "at FILE line N" from the message
with a regular expression that also accepts a filehandle name after the
line number. A message that repeats the start of such a suffix, up to
the "<" of the filehandle name, is rescanned to its end from each
repeat, which takes time quadratic in the message length. The
constructor runs for each Error::Simple thrown and for each plain
string die inside a try block.

An attacker who can place text in an exception message can make each
exception take seconds of CPU time.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to Error 0.17032 or later.

References
----------
https://github.com/shlomif/perl-error.pm/commit/07bb5ecf3bdfbe260e2ca3a7d1c504b41f705dd7.patch
https://metacpan.org/release/SHLOMIF/Error-0.17032/changes

