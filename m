X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/6
Message-ID: <2bfdc7bd-0fbb-bf69-4cb6-cd8aa674a885@apache.org>
Date: Thu, 17 Dec 2026 11:45:34 +0000
From: Andy Seaborne <andy@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-150738: Apache Jena Fuseki: SHACL SERVICE check bypass in Fuseki 6.3.0 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Jena Fuseki through 6.3.0

Description:

Server-Side request forgery (SSRF) vulnerability in Apache Jena Fuseki.



This issue affects Apache Jena Fuseki, versions through 6.3.0.



Users are recommended to upgrade to version 6.4.0, which fixes the issue.

Credit:

zx (Jace) (finder)
duck4nh (finder)

References:

https://jena.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-150738

