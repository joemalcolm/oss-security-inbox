X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/2
Message-ID: <dd90dd73-2074-3654-6d89-a9cd0a4f6399@apache.org>
Date: Thu, 03 Dec 2026 00:04:56 +0000
From: Cole Greer <colegreer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-134067: Apache TinkerPop: gremlin-server: Potential to Bypass Authorizer via HTTP Requests 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache TinkerPop: gremlin-server 3.5.0 before 3.7.8
- Apache TinkerPop: gremlin-server 3.8.0 before 3.8.3

Description:

Unprotected alternate channel, Incorrect Authorization vulnerability in Apache TinkerPop: gremlin-server.



This issue affects Apache TinkerPop: gremlin-server: from 3.5.0 before 3.7.8, from 3.8.0 before 3.8.3, and allows an unauthenticated HTTP request to bypass configured authorization in the server. This vulnerability only applies to gremlin-server configurations which utilize AllowAllAuthenticator, or a custom Authorizer implementation which evaluates based on the contents of the gremlin traversal. All other configurations are unaffected. The websocket path is unaffected.



Users are recommended to upgrade to version 3.7.8 or 3.8.3, which fixes the issue.

Credit:

MUTED CYBERSECURITY S.L. (finder)
Huy Bùi (finder)

References:

https://tinkerpop.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-134067

