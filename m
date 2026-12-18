X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/18/2
Message-ID: <7913ec11-147e-ad2e-e919-18329c97c694@apache.org>
Date: Fri, 18 Dec 2026 08:21:24 +0000
From: Andrea Cosentino <acosentino@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-148715: Apache Camel Karavan: Karavan: deactivating or deleting a user does not revoke the user's access 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 3.1: 8.8 (high) CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H

Affected versions:

- Apache Camel Karavan 4.14.2 before 4.22.3

Description:

Incorrect Authorization vulnerability in Apache Camel Karavan.



Incorrect Authorization vulnerability in Apache Camel Karavan. Setting a Karavan user to inactive, or deleting the user, from the access management page only changed the status recorded on the user. None of the authentication paths read that status: password login, cookie sessions and API tokens. A user who had been deactivated or deleted could therefore still log in with the existing password, keep using sessions opened before the change, and keep using API tokens created before it. The login and session paths kept the roles the account held, and in Karavan an authenticated identity can use the whole platform.



This issue affects Apache Camel Karavan: from 4.14.2 before 4.22.3.



Users are recommended to upgrade to version 4.22.3, which fixes the issue.

Solution:

Users are recommended to upgrade to version 4.22.3, which fixes the issue. Apache Camel Karavan has no maintenance branches, so 4.22.3 is the only release containing the fix.

Credit:

Peter Wilfahrt (reporter)
Marat Gubaidullin (remediation developer)
Andrea Cosentino (coordinator)

References:

https://camel.apache.org/security/CVE-2026-148715.html
https://github.com/apache/camel-karavan/commit/6c812137763d7274a73063b862acb021de2a57fe
https://camel.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-148715

