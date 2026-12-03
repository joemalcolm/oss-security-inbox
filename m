X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/10
Message-ID: <a1b64c20-2237-09fb-0965-8d7082d82597@apache.org>
Date: Thu, 03 Dec 2026 10:38:46 +0000
From: Tamás Hanicz <hanicz@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-93920: Apache Knox: Open redirect in KnoxSSO via userinfo in originalUrl 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Knox 1.1.0 through 2.1.0

Description:

URL redirection to an untrusted site in the Apache Knox KnoxSSO service allows a remote attacker to redirect a user to an arbitrary external site after successful authentication. This works by placing userinfo in the originalUrl parameter (for example https://knox-host:8443%2f@...acker.example/), which bypasses the redirect whitelist.

This issue affects Apache Knox from 1.1.0 through 2.1.0.

Users are recommended to upgrade to version 2.1.1 or 3.0.0, which fix the issue.

Credit:

nomi1k (reporter)

References:

https://knox.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-93920

