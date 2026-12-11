X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/15
Message-ID: <df9da48f-1a9b-a834-91aa-12bc69814461@apache.org>
Date: Fri, 11 Dec 2026 15:17:39 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129457: Apache StreamPipes: Missing object-level authorization exposes pipeline status messages 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Incorrect Authorization in Apache StreamPipes allows an authenticated user with pipeline-read privileges to retrieve recent status messages for a pipeline they are not permitted to access, if its identifier is known. The status endpoint checks the general privilege but omits the pipeline-specific permission check. 

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Mayssare Amakhtari (GitHub: cy3erm) (finder)
Yousef Mallouh  –  Red Team Member at ZeroOne (finder)
Omar Mousa – Red Team Member at ZeroOne (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129457

