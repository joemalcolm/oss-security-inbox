X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/14
Message-ID: <89622e34-a194-d4f5-a27f-21903ecd6e4b@apache.org>
Date: Mon, 14 Dec 2026 06:26:22 +0000
From: Mridul Pathak <mridulpathak@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-144929: Apache OFBiz: Missing Authorization in Web Analytics Configuration Enables Stored Cross-site Scripting 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache OFBiz 24.09 before 24.09.08

Description:

Missing Authorization in the web analytics configuration services in Apache OFBiz 24.09 before 24.09.08 on all platforms allows a remote authenticated back-office user with only view access to the Content application to store JavaScript that runs in the browser of every user who opens a back-office page, including administrators, via the create and update web analytics configuration requests, which did not enforce an update permission. Users are recommended to upgrade to version 24.09.08, which fixes this issue.

Credit:

M4ple (reporter)

References:

https://ofbiz.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-144929

