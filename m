X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/13/3
Message-ID: <043fac84-0f54-4bce-b1c3-0889bd09073d@cpansec.org>
Date: Sun, 13 Dec 2026 23:04:29 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-151084: Image::ExifTool versions from 13.20 before 13.68 for Perl evaluate Perl code from a JSON object in image metadata when copying tags
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-151084                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151084

   Distribution:  Image-ExifTool
       Versions:  from 13.20 before 13.68
       MetaCPAN:  https://metacpan.org/dist/Image-ExifTool


Image::ExifTool versions from 13.20 before 13.68 for Perl evaluate Perl
code from a JSON object in image metadata when copying tags

Description
-----------
Image::ExifTool versions from 13.20 before 13.68 for Perl evaluate Perl
code from a JSON object in image metadata when copying tags.

Image::ExifTool reads and writes meta information.

GetValue treats a hash value of any tag with a ValueConv as the tags a
Composite tag requires, and calls itself on each entry. An entry that
is itself a hash is taken as tag information, and its ValueConv string
is passed to eval. With the Struct option set, the JSON reader stores a
JSON object as such a hash, and the
AdjustmentsSettingsStatisticsLightMap tag has a ValueConv. A JPEG can
carry the JSON in EXIF tag 0x9999 (XiaomiSettings).

SetNewValuesFromFile, which serves exiftool -tagsFromFile and tag
redirections, enables Struct by default.

An attacker who supplies an image or JSON file can run arbitrary Perl
code as the user who copies its tags or reads it with the Struct
option.

Problem types
-------------
- CWE-95 Improper Neutralization of Directives in Dynamically Evaluated
   Code ('Eval Injection')

Solutions
---------
Upgrade to Image-ExifTool 13.68 or later.

References
----------
https://metacpan.org/release/EXIFTOOL/Image-ExifTool-13.68/diff/EXIFTOOL/Image-ExifTool-13.66#lib/Image/ExifTool.pm
https://metacpan.org/release/EXIFTOOL/Image-ExifTool-13.68/changes

