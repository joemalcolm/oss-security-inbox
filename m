X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/1
Message-ID: <618596b0-09d6-1f9c-335e-d3d689e4f530@apache.org>
Date: Mon, 30 Nov 2026 23:12:18 +0000
From: Cole Greer <colegreer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-74249: Apache TinkerPop: DoS: CWE-770 unbounded pre-allocation in the GraphBinary deserializer 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache TinkerPop through 3.7.6
- Apache TinkerPop 3.8.0 through 3.8.1

Description:

Allocation of resources without limits or throttling vulnerability in Apache TinkerPop, which could be utilized in a DoS attack.



This issue affects GraphBinary serialization in gremlin-core: through 3.7.6, from 3.8.0 through 3.8.1.



Users are recommended to upgrade to version 3.7.7 or 3.8.2, which fixes the issue.

Credit:

n0mi1k Security (finder)

References:

https://tinkerpop.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-74249

