X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/23
Message-ID: <f3840a6e-92e0-4db5-bd77-d6829d04fe5e@cpansec.org>
Date: Mon, 30 Nov 2026 21:19:00 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-137097: Net::WoRMS versions before 1.901 for Perl allow SQL injection via SOAP response fields in the SQL output of printRecord
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-137097                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-137097

   Distribution:  Net-WoRMS
       Versions:  before 1.901
       MetaCPAN:  https://metacpan.org/dist/Net-WoRMS


Net::WoRMS versions before 1.901 for Perl allow SQL injection via SOAP
response fields in the SQL output of printRecord

Description
-----------
Net::WoRMS versions before 1.901 for Perl allow SQL injection via SOAP
response fields in the SQL output of printRecord.

Net::WoRMS is a tool for querying the World Register of Marine Species
(WoRMS).

The SQL output format writes each record from the WoRMS SOAP service as
an INSERT statement. String values escape ' as \', which standard SQL
does not treat as an escape, and backslashes are left as they are. The
AphiaID and valid_AphiaID values are written unquoted with no numeric
check. The default endpoint uses plain HTTP.

An attacker who controls the SOAP response, including anyone on the
network path to the default endpoint, can run arbitrary SQL when the
generated script is loaded into a database.

Problem types
-------------
- CWE-89 Improper Neutralization of Special Elements used in an SQL
   Command ('SQL Injection')

Solutions
---------
Upgrade to Net-WoRMS 1.901 or later.

References
----------
https://metacpan.org/release/HUCKFINN/Net-WoRMS-1.901/source/CHANGELOG
https://metacpan.org/release/HUCKFINN/Net-WoRMS-1.901/diff/HUCKFINN/Net-WoRMS-1.9

