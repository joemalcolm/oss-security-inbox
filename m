X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/16
Message-ID: <7769e993-ff1c-456d-bd8b-f792e6842dff@cpansec.org>
Date: Mon, 14 Dec 2026 16:42:25 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Module-Load versions before 0.40 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8


CVE-2026-151128
   Module::Load versions before 0.40 for Perl allow code injection
   through the package, module and import names passed to load_remote
   and autoload_remote

CVE-2026-151129
   Module::Load versions from 0.22 before 0.40 for Perl allow files
   outside of @INC to be loaded via module names with repeated leading
   separators


========================================================================
CVE-2026-151128                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151128

   Distribution:  Module-Load
       Versions:  before 0.40
       MetaCPAN:  https://metacpan.org/dist/Module-Load
       VCS Repo:  https://github.com/jib/module-load


Module::Load versions before 0.40 for Perl allow code injection through
the package, module and import names passed to load_remote and
autoload_remote

Description
-----------
Module::Load versions before 0.40 for Perl allow code injection through
the package, module and import names passed to load_remote and
autoload_remote.

Module::Load loads modules and files at runtime.

Both functions build a Perl statement from these values and run it with
a string eval. Nothing checks them, so a semicolon in the package name,
a single quote in the module name or a slash in an import name ends the
surrounding syntax, and the rest of the value runs as code.

An attacker who can choose any of these values can run arbitrary Perl
code in the process.

Problem types
-------------
- CWE-95 Improper Neutralization of Directives in Dynamically Evaluated
   Code ('Eval Injection')

Solutions
---------
Upgrade to Module-Load 0.40 or later.

References
----------
https://github.com/jib/module-load/commit/bbffd45e84e217201414ddf382af1766fdff2684.patch
https://metacpan.org/release/BINGOS/Module-Load-0.40/changes


========================================================================
CVE-2026-151129                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151129

   Distribution:  Module-Load
       Versions:  from 0.22 before 0.40
       MetaCPAN:  https://metacpan.org/dist/Module-Load
       VCS Repo:  https://github.com/jib/module-load


Module::Load versions from 0.22 before 0.40 for Perl allow files
outside of @INC to be loaded via module names with repeated leading
separators

Description
-----------
Module::Load versions from 0.22 before 0.40 for Perl allow files
outside of @INC to be loaded via module names with repeated leading
separators.

Module::Load loads modules and files at runtime.

This is an incomplete fix of CVE-2011-10043. Version 0.22 removes a
single leading empty element when it splits a module name into path
components. A name with two or more leading separators, such as
"::::tmp::x" or "''tmp'x", keeps an empty first element, so it becomes
the absolute path /tmp/x.pm and is loaded without searching @INC. These
names contain only word characters and separators, so load treats them
as module names and a check such as /^[\w:]+$/ accepts them.

An attacker who can choose a module name passed to load or autoload,
and can place a file at a path made of word characters, can run that
file as Perl code.

Problem types
-------------
- CWE-22 Improper Limitation of a Pathname to a Restricted Directory
   ('Path Traversal')

Solutions
---------
Upgrade to Module-Load 0.40 or later.

References
----------
https://github.com/jib/module-load/commit/3caca1b990e6222f7c3f0ec64474d1e89bec7c1c.patch
https://metacpan.org/release/BINGOS/Module-Load-0.40/changes
https://www.cve.org/CVERecord?id=CVE-2011-10043


