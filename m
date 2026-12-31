X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/12
Message-ID: <51d743d1-8002-4f2e-86ab-26e20e3004b7@cpansec.org>
Date: Thu, 31 Dec 2026 14:11:23 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-162426: Data::Dig versions before 1.001 for Perl allow a step that names a package to call any loaded function or CORE builtin in dig and dig_m
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-162426                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-162426

   Distribution:  Data-Dig
       Versions:  before 1.001
       MetaCPAN:  https://metacpan.org/dist/Data-Dig
       VCS Repo:  https://github.com/tmhall/perl-Data-Dig


Data::Dig versions before 1.001 for Perl allow a step that names a
package to call any loaded function or CORE builtin in dig and dig_m

Description
-----------
Data::Dig versions before 1.001 for Perl allow a step that names a
package to call any loaded function or CORE builtin in dig and dig_m.

Data::Dig walks a chain of methods, hash keys and array indexes,
stopping at the first undef.

A step taken on an object or a string is called as a method, and
nothing refuses a name that contains "::". Perl resolves such a name in
the named package, so a step such as File::Path::remove_tree or
CORE::readpipe calls that function with the walked value as its
argument. dig takes every string it reaches as a class name, so no
object is needed and the strings in decoded JSON are enough.

An attacker who chooses the steps, such as through a dotted field
selector, can call any function loaded in the process with a value from
the data. If a string in the data is also theirs, they can run it as a
shell command or as Perl code.

Problem types
-------------
- CWE-470 Use of Externally-Controlled Input to Select Classes or Code

Workarounds
-----------
For deployments that cannot upgrade to Data-Dig 1.001, refuse steps
that contain "::" or "'" before passing them to dig or dig_m.

Solutions
---------
Upgrade to Data-Dig 1.001 or later.

References
----------
https://github.com/tmhall/perl-Data-Dig/commit/23e1fac993c9d5e30c90415ab5763642eaec16e5.patch
https://github.com/tmhall/perl-Data-Dig/security/advisories/GHSA-9fh4-fqwc-8j88
https://metacpan.org/release/TMHALL/Data-Dig-1.001/changes

