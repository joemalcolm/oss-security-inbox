X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/8
Message-ID: <5b3274a3-77c5-ae66-06b6-7dd765ad0a80@apache.org>
Date: Thu, 03 Dec 2026 10:40:46 +0000
From: Tamás Hanicz <hanicz@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-93874: Apache Knox: Missing authorization in KnoxToken getUserTokens endpoint exposes other users' token metadata 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Knox 1.6.0 through 2.1.0

Description:

Missing authorization in the Apache Knox KnoxToken service's getUserTokens endpoint allows any authenticated user to view token metadata belonging to other users. This issue affects Apache Knox from 1.6.0 through 2.1.0. Users are recommended to upgrade to version 2.1.1 or 3.0.0, which fix the issue.

Credit:

Andrew Rukin (arenadata) (reporter)

References:

https://knox.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-93874

