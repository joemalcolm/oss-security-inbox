X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/9
Message-ID: <d78f7e2f-1dee-9f48-bc06-f422329060ef@apache.org>
Date: Fri, 04 Dec 2026 17:57:34 +0000
From: Alexandre Dutra <adutra@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-130015: Apache Polaris: Incorrect authorization in location overlap validation 
Content-Type: text/plain; charset=utf-8

Severity: low 
    CVSS 4.0: 2.3 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Polaris 0.9.0-incubating through 1.8.0
- Apache Polaris 1.9.0 unaffected

Description:

An Iceberg table may keep data or metadata outside its base location through the write.data.path and write.metadata.path properties, and storage credentials vended for the table cover those paths. The overlap checks that run when a table or namespace is created compared only the base locations of sibling tables, and never the write paths. A principal allowed to create tables in a namespace could therefore create a table whose write path points at the default location of a table or namespace that did not exist yet, and obtain storage credentials that cover it. When another principal then created a table or namespace at that location, the overlap check did not detect the conflict, and the credentials issued earlier gave access to that principal's data. Tables with write paths outside their own location were also accepted at creation although every later load of them was refused.



By default (ALLOW_UNSTRUCTURED_TABLE_LOCATION disabled), only the credentials issued when the table was created cover the write path, and they are valid for a limited time (one hour by default). When ALLOW_UNSTRUCTURED_TABLE_LOCATION is enabled, and for EXTERNAL catalogs, credentials vended on every load of the table cover its write paths. Exploitation requires an authenticated principal with permission to create tables in a namespace, and that another principal later creates a table or namespace at a location the attacker can predict. Deployments that set ALLOW_TABLE_LOCATION_OVERLAP to true accept overlapping locations by design.



This issue affects Apache Polaris: from 0.9.0 before 1.9.0.



Users are recommended to upgrade to version 1.9.0, which fixes the issue. In 1.9.0, sibling overlap checks include the write paths of sibling tables, tables with write paths outside their own location are rejected at creation unless ALLOW_UNSTRUCTURED_TABLE_LOCATION is enabled, and credentials are no longer vended for a table whose write paths overlap another table or namespace.

Credit:

Lawrence Yu (finder)
Alexandre Dutra (analyst)

References:

https://github.com/apache/polaris/pull/5910
https://github.com/apache/polaris/releases/tag/apache-polaris-1.9.0
https://polaris.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-130015

Timeline:

2026-10-10: reported to security@...che.org and forwarded to the Polaris PMC
2026-11-02: fix merged (PR #5910)
2026-11-11: fixed in 1.9.0

