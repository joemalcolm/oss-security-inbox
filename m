X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/1
Message-ID: <653ba7bd-4637-95e4-0dd5-40bf33caa2b2@apache.org>
Date: Sun, 29 Nov 2026 08:04:38 +0000
From: Serge Huber <shuber@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-126628: Apache Unomi: GraphQL WebSocket upgrade can complete without authentication 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 9.3 (critical) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N

Affected versions:

- Apache Unomi 2.0.0 before 3.1.0
- Apache Unomi 4.0.0-rc1 before 4.0.0

Description:

Missing Authentication for Critical Function vulnerability in Apache Unomi.



This issue affects Apache Unomi: from 2.0.0 before 3.1.0, from 4.0.0-rc1 before 4.0.0. Only deployments with GraphQL enabled are affected; GraphQL is disabled by default.



Users are recommended to upgrade to version 3.1.0 or 4.0.0, which fix this issue.

Credit:

meifukun (finder)
n0mi1k (finder)

References:

https://github.com/apache/unomi/pull/843
https://github.com/apache/unomi/pull/844
https://unomi.apache.org/security/cve-2026-126628.txt
https://github.com/meifukun
https://unomi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-126628

