X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/7
Message-ID: <CADED=K4H3Am+9TOKs+f8cgF2WrSMEncVkK=vUe4ts2xfUFBQgw@mail.gmail.com>
Date: Mon, 28 Dec 2026 11:52:28 +0000
From: Steve Hay <steve.m.hay@...glemail.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-151086: Apache Perl: heap buffer overflow in Apache2::RequestRec::read() with negative LENGTH
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache Perl 1.99_11 through 2.0.14

Description:

Heap-based buffer overflow vulnerability in Apache Perl.



This issue affects Apache Perl: from 1.99_11 through 2.0.14.



Users are recommended to upgrade to version 2.0.15, which fixes the issue.

Credit:

Michael Stevens <mstevens@...evens.org> (finder)

References:

https://perl.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-151086
