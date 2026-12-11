X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/16
Message-ID: <13339897-ed8d-ae3d-ca78-ed0cd6747432@apache.org>
Date: Fri, 11 Dec 2026 14:57:30 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129458: Apache StreamPipes: Incorrect authorization allows modification of another user's adapter 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Incorrect Authorization in Apache StreamPipes allows an authenticated user with adapter-write privileges to modify another user's adapter. The update endpoint checks access using a stream identifier supplied in the request, while updating the adapter identified independently in the same request. A caller able to supply the target adapter identifiers can substitute a permitted stream identifier and bypass the intended object-level check. 

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Aleksandar Djordjevic (finder)
NguyenManhCuong (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129458

