X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/12
Message-ID: <c9ad1053-f9d1-a3e0-ec3f-dca84db14cc4@apache.org>
Date: Thu, 03 Dec 2026 10:39:00 +0000
From: Tamás Hanicz <hanicz@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-134625: Apache Knox: Path traversal in Admin API allows arbitrary file write 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Knox 0.14.0 through 2.1.0

Description:

Improper limitation of a pathname to a restricted directory in the Apache Knox Admin API allows an authenticated Admin API user to write or overwrite arbitrary files writable by the Knox process. This works by supplying a URL-encoded path traversal sequence in a topology, provider configuration or descriptor name.

This issue affects Apache Knox from 0.14.0 through 2.1.0.

Users are recommended to upgrade to version 2.1.1 or 3.0.0, which fix the issue.

Credit:

Trung Le (reporter)

References:

https://knox.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-134625

