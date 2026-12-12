X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/12/2
Message-ID: <2f0949a8d0ab51c28deb66598da0da47@cpansec.org>
Date: Fri, 11 Dec 2026 22:24:07 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-8246: XML::LibXML versions before 2.0210_11 for Perl abort on an integer overflow when joining more than 2 GiB of SAX character data
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-8246                                        CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-8246

   Distribution:  XML-LibXML
       Versions:  before 2.0210_11
       MetaCPAN:  https://metacpan.org/dist/XML-LibXML
       VCS Repo:  https://github.com/cpan-authors/XML-LibXML


XML::LibXML versions before 2.0210_11 for Perl abort on an integer
overflow when joining more than 2 GiB of SAX character data

Description
-----------
XML::LibXML versions before 2.0210_11 for Perl abort on an integer
overflow when joining more than 2 GiB of SAX character data.

With the join-character-data SAX feature enabled, XML::LibXML::SAX
buffers each run of character data and joins it in CBufferCharacters.
CBufferLength sums the buffered chunk lengths in bytes as a signed int,
so a run longer than 2 GiB wraps the total. The output buffer is sized
from the wrapped value, and the copy loop detects the mismatch and
calls abort().

The abort cannot be caught with eval, so one untrusted document ends
the parsing process.

Problem types
-------------
- CWE-190 Integer Overflow or Wraparound

Solutions
---------
Upgrade to XML-LibXML 2.0211 or later.

References
----------
https://github.com/cpan-authors/XML-LibXML/issues/135
https://github.com/cpan-authors/XML-LibXML/pull/142
https://github.com/cpan-authors/XML-LibXML/commit/f8afb1a51da2762a31fe2199198bfebf77db4e73.patch
https://metacpan.org/release/TODDR/XML-LibXML-2.0211/changes

Timeline
--------
- 2026-05-07: Issue reported.
- 2026-05-19: Version 2.0210_11 released with fix.

