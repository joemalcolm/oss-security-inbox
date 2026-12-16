X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/5
Message-ID: <0e780702-4211-6052-2c6d-a662ab7f9052@apache.org>
Date: Wed, 16 Dec 2026 16:58:56 +0000
From: PJ Fanning <fanningpj@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-152014: Apache Pekko: HTTP Request Smuggling via Chunked Transfer-Encoding Processing 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Pekko 1.0.0 before 1.4.2
- Apache Pekko 1.0.0 before 1.4.2
- Apache Pekko 1.0.0 before 1.4.2

Description:

Inconsistent Interpretation of HTTP Requests ('HTTP Request/Response Smuggling') in the HTTP/1.1 message parser (pekko-http-core) in Apache Pekko HTTP before 1.4.2, and 2.0.0-M1, allows a remote unauthenticated attacker to smuggle an HTTP request past a front-end proxy via a chunked request body whose chunk-size line contains a space or tab between the hex digits (for example "5 0"), which Pekko HTTP did not reject and instead read as a single chunk size (0x50, 80 bytes) by skipping the whitespace.

Users are recommended to upgrade to version 1.4.2 or above, which fixes this issue. Pekko 2.x full releases are not affected (2.0.0-M1 is affected).

Users who cannot upgrade should configure their front-end proxy to re-frame chunked request bodies rather than forwarding them unchanged, or use HTTP/2 between the proxy and Pekko HTTP.

Credit:

MopMonk-AI (finder)

References:

https://github.com/apache/pekko-http/pull/1290
https://pekko.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-152014

