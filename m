X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/1
Message-ID: <e145c544eaf05ac93ccc100b5cd67112@cpansec.org>
Date: Sun, 27 Dec 2026 20:40:23 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-159183: SQL::Abstract versions from 1.69 before 2.000004 for Perl allow SQL injection via a hashref column value in insert and update
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-159183                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-159183

   Distribution:  SQL-Abstract
       Versions:  from 1.69 before 2.000004
       MetaCPAN:  https://metacpan.org/dist/SQL-Abstract
       VCS Repo:  https://github.com/dbsrgits/sql-abstract


SQL::Abstract versions from 1.69 before 2.000004 for Perl allow SQL
injection via a hashref column value in insert and update

Description
-----------
SQL::Abstract versions from 1.69 before 2.000004 for Perl allow SQL
injection via a hashref column value in insert and update.

A hashref column value is expanded as an SQL expression instead of
being bound. Its keys are read as operators, and both the keys and
their arguments can end up in the SQL text. A decoded JSON object such
as `{"-literal":["(SELECT ...)"]}` or `{"-and":["is_admin = 1",2]}` is
such a value.

Hashref and arrayref column values in the rowvalues rows of
SQL::Abstract::Plugin::ExtraClauses, and in the -values rows of insert,
are expanded the same way, as are a rowvalues row that is itself a
hashref and a -op key in the hash passed to update().

update() with a hashref column value is affected from version 1.69.
insert(), the rowvalues rows and the -op key are affected from version
1.90_01.

An attacker who controls a column value, for example in a JSON request
body, can copy data from other tables into the row, or set other
columns in an update.

Problem types
-------------
- CWE-89 Improper Neutralization of Special Elements used in an SQL
   Command ('SQL Injection')

Solutions
---------
Upgrade to SQL-Abstract 2.000004 or later.

References
----------
https://metacpan.org/release/GETTY/SQL-Abstract-2.000004/changes
https://github.com/dbsrgits/sql-abstract/commit/538f23c6ea8d60e9799b9526c59257f344fa12f2.patch
https://www.cve.org/CVERecord?id=CVE-2026-121265

Credits
-------
Jorge Cordova Pelayo, finder

