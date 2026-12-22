X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/30
Message-ID: <054131b1-5ae9-6fbc-8277-f11a1f80abac@apache.org>
Date: Tue, 22 Dec 2026 11:26:06 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147197: Apache CouchDB: Authenticated blind SSRF via POST /_replicate 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 2.7 (low) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:N/SC:L/SI:N/SA:N/E:U/S:N/AU:N/R:U/V:D/RE:M/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper authorization in HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows an unauthenticated attacker to cause SSRF via replication.Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147197

