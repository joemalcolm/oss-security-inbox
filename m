X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/7
Message-ID: <6fca7db5-36bc-1ff0-d626-371f0c2563bf@apache.org>
Date: Fri, 04 Dec 2026 17:57:06 +0000
From: Alexandre Dutra <adutra@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129962: Apache Polaris: Incorrect validation in handling of catalog allowed locations 
Content-Type: text/plain; charset=utf-8

Severity: low 
    CVSS 4.0: 2.1 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Polaris 0.9.0-incubating through 1.8.0
- Apache Polaris 1.9.0 unaffected

Description:

When a catalog is created or updated, Polaris rejects allowed locations that overlap those of another catalog, comparing them as supplied. When a table location is later validated against the catalog's allowed locations, Polaris removed one trailing slash from each allowed location first. A location ending in an empty path segment, such as a bucket root followed by an extra slash, was therefore treated as distinct from a sibling catalog's location during the overlap check, yet was interpreted as the whole bucket (or container path) during later validation. A principal able to set the allowed locations of one catalog could thereby place tables, and obtain storage credentials, under the storage prefix of another catalog. The same inconsistency existed in the Azure location comparison for paths with an empty leading segment.



Exploitation requires an authenticated principal holding CATALOG_WRITE_PROPERTIES (or an equivalent privilege) on one catalog. The vended credentials come from that catalog's own storage configuration, so the other catalog's data is only reachable if that storage role or identity already has access to it. Amazon S3, Google Cloud Storage and Azure Data Lake Storage (for paths below the container root) are affected. Deployments that set ALLOW_OVERLAPPING_CATALOG_URLS to true allow overlapping catalog locations by design.



This issue affects Apache Polaris: from 0.9.0 before 1.9.0.



Users are recommended to upgrade to version 1.9.0, which fixes the issue.

Credit:

Austen Tomek (finder)
Alexandre Dutra (remediation developer)

References:

https://github.com/apache/polaris/pull/5849
https://github.com/apache/polaris/releases/tag/apache-polaris-1.9.0
https://polaris.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129962

Timeline:

2026-10-07: reported to security@...che.org
2026-10-08: forwarded to the Polaris PMC
2026-10-22: fix merged (PR #5849)
2026-11-11: fixed in 1.9.0

