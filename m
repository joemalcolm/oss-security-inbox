X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/1
Message-ID: <5bae9cfa61791c7115974feeefe81b78@cpansec.org>
Date: Tue, 29 Dec 2026 19:27:26 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-114632: Audio::Scan versions before 1.15 for Perl read out of bounds when scanning a file with a crafted APE tag
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-114632                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-114632

   Distribution:  Audio-Scan
       Versions:  before 1.15
       MetaCPAN:  https://metacpan.org/dist/Audio-Scan
       VCS Repo:  https://github.com/LMS-Community/Audio-Scan


Audio::Scan versions before 1.15 for Perl read out of bounds when
scanning a file with a crafted APE tag

Description
-----------
Audio::Scan versions before 1.15 for Perl read out of bounds when
scanning a file with a crafted APE tag.

Audio::Scan is a fast C metadata and tag reader for all common audio
file formats

APE tags are read from Monkey's Audio, Musepack, WavPack and MP3 files.
The key of each tag item is scanned for its NUL terminator with no
bound, and the value is scanned up to an item size taken from the file
that is never checked against the data remaining in the tag. A key
without a terminator, or an item size larger than the remaining data,
moves the scan past the end of the tag buffer.

An attacker who supplies a file to be scanned can crash the process.

Problem types
-------------
- CWE-126 Buffer Over-read

Solutions
---------
Upgrade to Audio-Scan 1.15 or later.

References
----------
https://metacpan.org/release/ELBRUS/Audio-Scan-1.15/changes
https://github.com/LMS-Community/Audio-Scan/commit/0632bcb7c4b3b2fb236326a5a7aca882f9e5d0e7.patch
https://rt.cpan.org/Public/Bug/Display.html?id=181107

Timeline
--------
- 2026-08-28: Issue reported.
- 2026-12-28: Version 1.15 released with fix.

