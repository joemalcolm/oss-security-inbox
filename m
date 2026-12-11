X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/17
Message-ID: <18a243b9-5c37-407a-2a7d-ea95f993f2bd@apache.org>
Date: Fri, 11 Dec 2026 15:30:45 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129459: Apache StreamPipes: Missing authorization exposes data-lake pipeline metadata 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Missing Authorization in Apache StreamPipes allows an authenticated user to retrieve pipeline metadata associated with a data-lake measurement without the intended resource permissions. A legacy single-item endpoint searches pipeline metadata across users and matches the measurement name without enforcing the supplied pipeline identifier. Exposed information includes pipeline identifiers, names and event schemas.

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Mayssare Amakhtari (GitHub: cy3erm) (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129459

