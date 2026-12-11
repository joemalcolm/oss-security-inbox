X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/12/1
Message-ID: <fdd860bf83fc9ea313f1de5e5a187070@cpansec.org>
Date: Fri, 11 Dec 2026 19:55:53 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-149992: XML::Parser versions before 2.61 for Perl read out of bounds when a document names a crafted encoding map in the current working directory
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-149992                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149992

   Distribution:  XML-Parser
       Versions:  before 2.61
       MetaCPAN:  https://metacpan.org/dist/XML-Parser
       VCS Repo:  https://github.com/cpan-authors/XML-Parser


XML::Parser versions before 2.61 for Perl read out of bounds when a
document names a crafted encoding map in the current working directory

Description
-----------
XML::Parser versions before 2.61 for Perl read out of bounds when a
document names a crafted encoding map in the current working directory.

XML::Parser is a Perl module for parsing XML documents.

When a document's XML declaration names an encoding expat does not
support, its map is loaded from a .enc file found through
@Encoding_Path. That list ends with the current working directory.
convert_to_unicode uses prefix indexes and bytemap offsets from the
file without bounds checks.

An attacker who supplies the document and can write a file into the
parser's working directory can crash the process or read heap memory
into the parsed character data.

Problem types
-------------
- CWE-427 Uncontrolled Search Path Element
- CWE-125 Out-of-bounds Read

Solutions
---------
Upgrade to XML-Parser 2.61 or later.

References
----------
https://metacpan.org/release/TODDR/XML-Parser-2.61/changes
https://github.com/cpan-authors/XML-Parser/pull/307
https://github.com/cpan-authors/XML-Parser/pull/295
https://github.com/cpan-authors/XML-Parser/pull/271
