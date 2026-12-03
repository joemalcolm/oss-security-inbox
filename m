X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/9
Message-ID: <0d007880-1a75-96d0-40f1-71445767c12b@apache.org>
Date: Thu, 03 Dec 2026 10:39:31 +0000
From: Tamás Hanicz <hanicz@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-93913: Apache Knox: Missing authorization in KnoxToken enable/disable endpoints 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Knox 1.6.0 through 2.1.0

Description:

Missing authorization in the Apache Knox KnoxToken service's enable and disable endpoints allows any authenticated user to enable or disable tokens belonging to other users, including re-enabling tokens an administrator has disabled.

This issue affects Apache Knox from 1.6.0 through 2.1.0.

Users are recommended to upgrade to version 2.1.1 or 3.0.0, which fix the issue.

Credit:

Andrew Rukin (arenadata) (finder)

References:

https://knox.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-93913

