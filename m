X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/6
Message-ID: <5e6dfdb5-d853-0c0e-0dce-5c35f44d5432@apache.org>
Date: Fri, 04 Dec 2026 17:56:48 +0000
From: Alexandre Dutra <adutra@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129921: Apache Polaris: Incorrect authorization in location-overlap validation 
Content-Type: text/plain; charset=utf-8

Severity: low 
    CVSS 4.0: 2.3 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Polaris 0.9.0-incubating through 1.8.0
- Apache Polaris 1.9.0 unaffected

Description:

When creating or updating a table or namespace, the default (list-based) sibling check skipped any sibling whose name equaled the entity being validated, regardless of whether the sibling was a table or a namespace. Because a table and a namespace may share the same name under one parent namespace, a table could be created at the same storage location as a sibling namespace of the same name (and vice versa), and the two were never compared. A principal allowed to create tables in a namespace could therefore obtain storage credentials, vended for its own table, that also cover the data of tables subsequently created in the same-named child namespace, which that principal is not authorized to access through Polaris.



Exploitation requires an authenticated principal with permission to create a table in the parent namespace, and a child namespace whose name matches that table's name. The check is enabled by default; deployments that set ALLOW_TABLE_LOCATION_OVERLAP to true accept overlapping locations by design, and deployments using the optimized sibling check (OPTIMIZED_SIBLING_CHECK) were not affected.



This issue affects Apache Polaris: from 0.9.0 before 1.9.0.



Users are recommended to upgrade to version 1.9.0, which fixes the issue.

Credit:

Lawrence Yu (finder)
Alexandre Dutra (remediation developer)

References:

https://github.com/apache/polaris/pull/5848
https://github.com/apache/polaris/releases/tag/apache-polaris-1.9.0
https://polaris.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129921

Timeline:

2926-10-11: reported to security@...che.org
2026-10-12: forwarded to the Polaris PMC
2026-10-22: fix merged (PR #5848)
2026-11-11: fixed in 1.9.0

