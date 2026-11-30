X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/22
Message-ID: <2960eb7e-be74-87f2-515b-a022fb71bbde@apache.org>
Date: Mon, 30 Nov 2026 19:51:01 +0000
From: Arrigo Marchiori <ardovm@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-90640: Apache OpenOffice: Local file disclosure via SVG and HTML file:// references 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache OpenOffice through 4.1.16

Description:

The SVG import filter in Apache OpenOffice versions through 4.1.16 allows a crafted document to read any local file without prompt, and include its contents when the document is saved or exported as PDF.
Users are recommended to upgrade to version 4.1.17, which fixes this issue.

Credit:

Kai Martin (KG3N Dynamics) (finder)

References:

https://openoffice.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-90640

