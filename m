X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/24
Message-ID: <09334cc7-3172-1c8d-ff6b-c8ddd1048c8d@apache.org>
Date: Tue, 22 Dec 2026 11:25:49 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-121605: Apache CouchDB: CRLF Header Injection 
Content-Type: text/plain; charset=utf-8

Severity: low 
    CVSS 4.0: 0.5 (low) CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:A/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:U/S:N/AU:N/R:U/V:D/RE:L/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper input validation in HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows an unauthenticated attacker to cause a denial of service for authenticated users via session login.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-121605

