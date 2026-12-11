X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/18
Message-ID: <a3a71f54-d449-ff4b-e862-c39654ac3a02@apache.org>
Date: Fri, 11 Dec 2026 15:35:05 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129460: Apache StreamPipes: Missing privilege check allows deletion of shared pipeline element templates 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Missing Authorization in Apache StreamPipes allows authenticated users without pipeline-write or adapter-write privileges to delete shared pipeline element templates by identifier. Templates are intentionally shared resources, but their deletion lacked the general privilege gate used for other template-management operations. 

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Alex Palinkash (finder)
Omar Mousa – Red Team Member at ZeroOne (finder)
Yousef Mallouh  –  Red Team Member at ZeroOne (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129460

