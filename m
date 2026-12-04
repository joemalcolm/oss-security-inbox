X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/10
Message-ID: <a4827c38-d0e7-c364-574b-7da7181b08d4@apache.org>
Date: Fri, 04 Dec 2026 17:58:10 +0000
From: Alexandre Dutra <adutra@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-130017: Apache Polaris: Improper validation of file paths in cleanup operations 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 4.0: 6.1 (medium) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N

Affected versions:

- Apache Polaris 0.9.0-incubating through 1.8.0
- Apache Polaris 1.9.0 unaffected

Description:

When a table is dropped with purge, and when old metadata files are deleted after a commit (write.metadata.delete-after-commit.enabled), Polaris deleted file paths that it read from files stored in the table's own storage (the table metadata file, manifest lists and manifests) without checking that they were located under the table. In addition, the storage location used to scope the credentials of a purge task was read from the table metadata file instead of from the table recorded in Polaris. A principal able to write to a table's storage could therefore add paths belonging to other tables or buckets to those files, so that Polaris deleted them using the cleanup credentials, or widen the scope of the purge credentials.



The impact depends on the storage credentials used for the cleanup. With per-table scoped credentials (for example STS credential vending), deletes outside the table's own locations are refused by the storage service unless the credentials also cover the other data; with catalogs that do not use scoped credentials (for example stsUnavailable), or storage roles that span several tables or buckets, objects of other tables can be deleted. Exploitation requires an authenticated principal that can write to a table's storage and either holds the privilege to drop the table with purge (the DROP_WITH_PURGE_ENABLED feature flag must be enabled, which is not the default since 1.0.0) or can commit to a table with write.metadata.delete-after-commit.enabled.



This issue affects Apache Polaris: from 0.9.0 before 1.9.0.



Users are recommended to upgrade to version 1.9.0, which fixes the issue. In 1.9.0, purge tasks and metadata cleanup after a commit only delete files under the locations recorded on the table, and purge task credentials are scoped from the recorded locations. Purging a table whose metadata does not match its recorded locations is refused.

Credit:

Lawrence Yu (finder)
Alexandre Dutra (analyst)

References:

https://github.com/apache/polaris/pull/5912
https://github.com/apache/polaris/releases/tag/apache-polaris-1.9.0
https://polaris.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-130017

Timeline:

2026-10-09: reported to security@...che.org and forwarded to the Polaris PMC
2026-10-10: addendum reported to security@...che.org and forwarded to the Polaris PMC
2026-11-03: fix merged (PR #5912)
2026-11-11: fixed in 1.9.0

