X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/27
Message-ID: <39518c28-663d-91df-03f7-ba3371d7b1a9@apache.org>
Date: Tue, 22 Dec 2026 11:25:59 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147194: Apache CouchDB: Replicator member become owner of other member’s replication job document 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 0.6 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:U/S:N/AU:Y/R:U/V:D/RE:L/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Improper authorization check in the _replicator database in Apache CouchDB 3.5.3 and below on all platforms allows an authenticated attacker to change the owner of a replication job they do not own.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147194

