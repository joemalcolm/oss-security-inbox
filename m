X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/4
Message-ID: <25e47f37-8186-b313-b51c-41c9e188d461@apache.org>
Date: Sun, 29 Nov 2026 13:26:07 +0000
From: Arrigo Marchiori <ardovm@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-90638: Apache OpenOffice: Out-of-bounds write in CFF - OpenType decoding 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache OpenOffice through 4.1.16

Description:

An uncontrolled memory access in the PDF export code of Apache OpenOffice versions through 4.1.16 allows a crafted CFF font to cause an out-of-bounds write, causing program crash or memory corruption.

Users are recommended to upgrade to version 4.1.17, which fixes this issue.

Credit:

Kai Martin (KG3N Dynamics) (finder)
Noam Hamnich from EXPONE (finder)

References:

https://openoffice.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-90638

