X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/29
Message-ID: <54dc9327-ef66-d834-5443-41e372f9de40@apache.org>
Date: Tue, 22 Dec 2026 11:26:03 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147196: Apache CouchDB: JavaScript _rewrite functions can escape the database 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 4.0: 1.8 (low) CVSS:4.0/AV:N/AC:H/AT:P/PR:H/UI:A/VC:H/VI:L/VA:L/SC:N/SI:N/SA:N/E:U/S:N/AU:N/R:U/V:D/RE:L/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper input validation in HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows an authenticated attacker to cause a higher privileged user to make unintended requests.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147196

