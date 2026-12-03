X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/3
Message-ID: <84cec2ac-0d21-4740-7650-479058c867e9@apache.org>
Date: Thu, 03 Dec 2026 00:06:00 +0000
From: Cole Greer <colegreer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-134127: Apache TinkerPop: gremlin-server: Potential DoS from Inefficient Regular Expression in gremlin-server script validation 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache TinkerPop: gremlin-server 3.5.0 before 3.7.8
- Apache TinkerPop: gremlin-server 3.8.0 before 3.8.3

Description:

Inefficient regular expression complexity vulnerability in Apache TinkerPop: gremlin-server. This could be exploited by authenticated-users in a DoS attack. The offending regular expression is not reachable by unauthenticated users in a server with authentication enabled.



This issue affects Apache TinkerPop: gremlin-server: from 3.5.0 before 3.7.8, from 3.8.0 before 3.8.3.



Users are recommended to upgrade to version 3.7.8 or 3.8.3, which fixes the issue.

References:

https://tinkerpop.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-134127

