X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/31
Message-ID: <1e588170-19a8-92ed-3b97-145c62d08669@apache.org>
Date: Tue, 22 Dec 2026 11:26:08 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147198: Apache CouchDB: Authenticated configuration denylist bypass via the log file leads to OS command execution 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 6.1 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N/E:U/S:N/AU:N/R:I/V:C/RE:H/U:Red

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper input validation in HTTP layer in Apache CouchDB 3.5.3 and below on all platforms allows a server admin to issue arbitrary operating system commands as the CouchDB user.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147198

