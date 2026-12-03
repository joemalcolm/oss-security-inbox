X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/7
Message-ID: <21c6fb1f-f5ee-00b3-662b-0b7cb370ff7f@apache.org>
Date: Thu, 03 Dec 2026 10:40:19 +0000
From: Tamás Hanicz <hanicz@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-92295: Apache Knox: Passcode token verification cache allows authentication as another user 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Knox 1.6.0 through 2.1.0

Description:

Improper authentication in the Apache Knox JWT federation provider allows an authenticated user holding a valid passcode token to authenticate as another user by pairing their own passcode with the other user's token ID. This issue affects Apache Knox from 1.6.0 through 2.1.0. Users are recommended to upgrade to version 2.1.1 or 3.0.0, which fix the issue.

Credit:

nomilksec@...il.com (reporter)

References:

https://knox.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-92295

