X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/1
Message-ID: <e7787c8b-3d6a-5fff-f681-8ee5b51bfdb4@apache.org>
Date: Thu, 03 Dec 2026 00:03:02 +0000
From: Cole Greer <colegreer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133953: Apache TinkerPop: gremlin-server: DoS: Bypass of traversal evaluationTimeout in gremlin-server 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache TinkerPop: gremlin-server 3.4.0 before 3.7.8
- Apache TinkerPop: gremlin-server 3.8.0 before 3.8.3

Description:

Missing release of resource after effective lifetime vulnerability in Apache TinkerPop: gremlin-server.



It is possible for certain traversals to continue running and consuming server resources beyond the configured evaluationTimeout, potentially supporting a DoS attack.



This issue affects Apache TinkerPop: gremlin-server: from 3.4.0 before 3.7.8, from 3.8.0 before 3.8.3.



Users are recommended to upgrade to version 3.7.8 or 3.8.3, which fixes the issue.

Credit:

Alex Palinkash (finder)

References:

https://tinkerpop.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133953

