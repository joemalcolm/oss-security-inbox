X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/14
Message-ID: <b0d88ba7-938c-a421-f3d4-8245f248bd3a@apache.org>
Date: Fri, 11 Dec 2026 13:27:48 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-126696: Apache CXF: Denial of service via long MIME boundary in multipart messages 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

When Apache CXF reads a multipart message, such as a SOAP message with attachments or an MTOM message, it searches the body for the MIME boundary named in the message. The time this search takes grows with the length of the boundary multiplied by the size of the body. CXF did not limit the boundary’s length, so an unauthenticated attacker could choose a very long boundary and send a large body built to defeat the search, using a lot of CPU time per request. A few such requests sent in parallel could make the service unavailable. CXF clients that read multipart responses are affected in the same way if the server is malicious. Users are recommended to upgrade to 4.2.5, 4.1.10 or 3.6.14, which fix the issue.

Credit:

This issue was found by Claude agents to study the security of open-source projects (finder)

References:

https://github.com/apache/cxf/commit/41752358c96ab98b1c24f4f5ac63ff0ef0320cd9
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-126696

