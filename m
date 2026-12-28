X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/10
Message-ID: <CADED=K4TE7fb9WMh7aZRmJ_mP8d-VawexbFLmcigq0Sa-VAfqA@mail.gmail.com>
Date: Mon, 28 Dec 2026 11:57:00 +0000
From: Steve Hay <steve.m.hay@...glemail.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-154398: Apache Perl: Apache2::Status: arbitrary file overwrite through B::Xref option injection (noh_xref)
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache Perl 1.99_09 through 2.0.14

Description:

Arbitrary file overwrite vulnerability in Apache Perl.



This issue affects Apache Perl: from 1.99_09 through 2.0.14.



Users are recommended to upgrade to version 2.0.15, which fixes the issue.

Credit:

Michel Prunet (Safe Pic Technologies) (finder)

References:

https://perl.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-154398
