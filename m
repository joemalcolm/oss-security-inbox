X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/9
Message-ID: <CADED=K64kUH6UzDv6bwOfGMUYoPCj2J=5DJXK21-X0iGR--PbQ@mail.gmail.com>
Date: Mon, 28 Dec 2026 11:55:49 +0000
From: Steve Hay <steve.m.hay@...glemail.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-154397: Apache Perl: Apache2::Status: shell command injection in the dot pipe (noh_b_graph)
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache Perl 1.99_09 through 2.0.14

Description:

Arbitrary shell command execution vulnerability in Apache Perl.



This issue affects Apache Perl: from 1.99_09 through 2.0.14.



Users are recommended to upgrade to version 2.0.15, which fixes the issue.

Credit:

Michel Prunet (Safe Pic Technologies) (finder)

References:

https://perl.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-154397
