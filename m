X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/5
Message-ID: <0f57380f-41fa-0062-ea14-5d4143197bee@apache.org>
Date: Thu, 17 Dec 2026 11:45:20 +0000
From: Andy Seaborne <andy@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-150752: Apache Jena Fuseki: Possible bypass of guard for admin paths 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Jena Fuseki through 6.3.0

Description:

A vulnerability in Apache Jena Fuseki allows SERVICE operations to bypass restrictions on administration operations.



This issue affects Apache Jena Fuseki: through 6.3.0.



Users are recommended to upgrade to version 6.4.0, which fixes the issue.

Credit:

duck4nh (finder)

References:

https://jena.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-150752

