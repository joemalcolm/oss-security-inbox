X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/30
Message-ID: <0d67b0db-4b06-43e2-2e72-2729e24ddd27@apache.org>
Date: Fri, 11 Dec 2026 15:27:42 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-101297: Apache StreamPipes: Privilege escalation via role and privilege management endpoints 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Missing Authorization vulnerability in Apache StreamPipes.

The REST endpoints for managing roles and privileges did not enforce
the intended administrator-only authorization check. 

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the
issue.

Credit:

Aleksandar Djordjevic (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-101297

