X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/31
Message-ID: <4e82f185-c5bb-f378-2a2f-8b1f17c40097@apache.org>
Date: Fri, 11 Dec 2026 15:27:00 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-102482: Apache StreamPipes: OAuth login does not check for conflicts with existing accounts 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

When OAuth login is enabled, accounts provisioned from identity provider claims were not checked for conflicts with existing accounts.
A user of the configured identity provider could be authenticated as an existing account.

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue. Administrators should also check for duplicate accounts with the same username.

Credit:

Aleksandar Djordjevic (reporter)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-102482

