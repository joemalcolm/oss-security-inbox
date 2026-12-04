X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/11
Message-ID: <546d5ade-40eb-8516-1e0b-fd02d9d629bf@apache.org>
Date: Fri, 04 Dec 2026 17:58:19 +0000
From: Alexandre Dutra <adutra@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-130019: Apache Polaris: Improper verification of table metadata 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 8.7 (high) CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N

Affected versions:

- Apache Polaris 0.9.0-incubating through 1.8.0
- Apache Polaris 1.9.0 unaffected

Description:

When a table is loaded or committed, Polaris read the table metadata file from the table's own storage and used the location and the write.data.path / write.metadata.path values it contained, without comparing them to the locations recorded for the table in Polaris. A commit then persisted these values as the table's stored locations, and storage credentials vended for the table were scoped to them. A principal with write access to the storage of one table could therefore modify that table's metadata file so that it named the location of another table, and then obtain vended storage credentials covering the other table's data. These credentials allow reading, writing and deleting that data, and are issued even when per-table credential scoping (for example STS) is in use and with default settings.



Exploitation requires an authenticated principal that can write to a table's storage (for example with the credentials vended for its own table) and commit to that table. The data that can be reached is bounded by the storage role the catalog is configured with.



This issue affects Apache Polaris: from 0.9.0 before 1.9.0.



Users are recommended to upgrade to version 1.9.0, which fixes the issue. In 1.9.0, loading a table whose metadata location or write paths differ from those recorded in Polaris is refused. Tables last committed by Polaris before 1.3.0 do not have these values recorded and are not protected until their next commit, which then validates and records all their locations.

Credit:

Alexandre Dutra (finder)
Alexandre Dutra (remediation developer)
Lawrence Yu (reporter)

References:

https://github.com/apache/polaris/pull/5911
https://github.com/apache/polaris/releases/tag/apache-polaris-1.9.0
https://polaris.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-130019

Timeline:

2026-10-09: related reports received
2026-10-23: broader issue identified during the investigation
2026-11-02: fix merged (PR #5911)
2026-11-11: fixed in 1.9.0

