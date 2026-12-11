X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/27
Message-ID: <fc1831f0-9a40-d903-0bcc-5001d19eebaa@apache.org>
Date: Fri, 11 Dec 2026 15:00:39 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-53443: Apache StreamPipes: Non-admin users can trigger system reset 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache StreamPipes 0.69.0 through 0.98.0

Description:

Non-admin users can trigger system reset via the API.



This issue affects Apache StreamPipes: from 0.69.0 through 0.98.0.



Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

tonghuaroot (GitHub: tonghuaroot) (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-53443

