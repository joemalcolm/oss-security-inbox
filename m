X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/28
Message-ID: <0dc26d11-dd2d-a949-f594-53f6115fa221@apache.org>
Date: Tue, 22 Dec 2026 11:26:01 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147195: Apache CouchDB: Low-privilege atom-table exhaustion via replication socket_options/ibrowse_options 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 8.2 (high) CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:H/S:N/AU:N/R:A/V:D/RE:L/U:Red

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper input validation in HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows an unauthenticated attacker to cause a denial of service for authenticated users via memory exhaustion.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147195

