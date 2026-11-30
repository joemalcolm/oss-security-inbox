X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/2
Message-ID: <71b1d6e8-9e94-1f52-79d1-2ae1c7b36854@apache.org>
Date: Mon, 30 Nov 2026 23:17:04 +0000
From: Cole Greer <colegreer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-134135: Apache TinkerPop: gremlin-server: Unsafe Deserialization in GraphSON and GraphBinary 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache TinkerPop: gremlin-server before 3.7.7
- Apache TinkerPop: gremlin-server 3.8.0 before 3.8.2

Description:

Deserialization of untrusted data vulnerability in Apache TinkerPop: gremlin-server, creating the potential for authenticated users to escalate privileges and execute arbitrary code.



This issue affects Apache TinkerPop: gremlin-server: before 3.7.7, from 3.8.0 before 3.8.2.



Users are recommended to upgrade to version 3.7.7 or 3.8.2, which fixes the issue.

Credit:

n0mi1k Security (finder)

References:

https://tinkerpop.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-134135

