X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/32
Message-ID: <f71c1d1e-3513-1646-9e1b-9e47f2627df7@apache.org>
Date: Tue, 22 Dec 2026 11:26:11 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147205: Apache CouchDB: Gzip request bodies inflate to the 4 GB default limit 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 6.6 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N/E:U/S:N/AU:Y/R:A/V:D/RE:L/U:Red

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper application of resource allocation limiting HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows an unauthenticated attacker to cause a denial of service via gzip compression.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147205

