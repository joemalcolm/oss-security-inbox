X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/25
Message-ID: <f1f2dc5a-e1d7-cb01-00aa-13746f90dc92@apache.org>
Date: Tue, 22 Dec 2026 11:25:52 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141361: Apache CouchDB: Proxy-Authorization Header Exposed to Design Document Request Objects 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 4.0: 3.1 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:A/VC:H/VI:N/VA:N/SC:H/SI:N/SA:N/E:U/S:P/AU:N/R:U/V:D/RE:L/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper scrubbing of sensitive data for design document function arguments in Apache CouchDB 3.5.3 and below on all platforms allows a database admin to read a proxy authorization secret.Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141361

