X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/26
Message-ID: <85b244c2-d379-4181-6b76-d279716231b3@apache.org>
Date: Tue, 22 Dec 2026 11:25:55 +0000
From: Jan Lehnardt <jan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147182: Apache CouchDB: Potential Credential and Document Disclosure 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 4.0: 1.9 (low) CVSS:4.0/AV:N/AC:H/AT:P/PR:H/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N/E:U/S:N/AU:Y/R:U/V:D/RE:L/U:Amber

Affected versions:

- Apache CouchDB through 3.5.3

Description:

Unconditional use of config input in replicator in Apache CouchDB 3.5.3 and below on all platforms allows an authenticated attacker who can control DNS resolution to cause data exfiltration via replication.
Users are recommended to upgrade to version 3.5.4, which fixes this issue.

References:

https://couchdb.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147182

