X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/2
Message-ID: <9ef6cba2-3b01-69a7-9974-2a588c85fc2e@apache.org>
Date: Sun, 29 Nov 2026 08:04:59 +0000
From: Serge Huber <shuber@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-126634: Apache Unomi: Public context personalization sanitizer does not apply filtered contents 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 8.8 (high) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:H/VA:N/SC:N/SI:N/SA:N

Affected versions:

- Apache Unomi 1.5.2 before 3.1.0
- Apache Unomi 4.0.0-rc1 before 4.0.0

Description:

Incomplete List of Disallowed Inputs vulnerability in Apache Unomi.



This issue affects Apache Unomi: from 1.5.2 before 3.1.0, from 4.0.0-rc1 before 4.0.0.



Users are recommended to upgrade to version 3.1.0 or 4.0.0, which fix this issue.

Credit:

MopMonk (finder)

References:

https://github.com/apache/unomi/pull/876
https://github.com/apache/unomi/pull/890
https://unomi.apache.org/security/cve-2026-126634.txt
https://unomi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-126634

