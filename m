X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/3
Message-ID: <18b0c9f4-4f41-a481-0133-9a110b7b7266@apache.org>
Date: Sun, 29 Nov 2026 13:22:22 +0000
From: Arrigo Marchiori <ardovm@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-90625: Apache OpenOffice: HyperSQL Arbitrary File Creation Vulnerability 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache OpenOffice through 4.1.16

Description:

A missing control over program settings in the HSQLDB module of Apache OpenOffice versions through 4.1.16 allows a crafted database file to create arbitrary files with arbitrary contents.
Users are recommended to upgrade to version 4.1.17, which fixes this issue.

Credit:

truff working with TrendAI Zero Day Initiative (finder)

References:

https://openoffice.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-90625

