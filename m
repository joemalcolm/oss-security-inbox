X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/15
Message-ID: <49962f09-4c4e-3ed8-9543-72f3ac8f34d6@apache.org>
Date: Mon, 14 Dec 2026 07:21:10 +0000
From: Mridul Pathak <mridulpathak@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-144932: Apache OFBiz: Reflected Cross-site Scripting in Order Search via the hideFields Parameter 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache OFBiz 24.09 before 24.09.08

Description:

Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') in the order search screen of the Order Manager in Apache OFBiz 24.09 before 24.09.08 on all platforms allows a remote attacker to execute arbitrary JavaScript in the browser of a back-office user with order view access, via the hideFields request parameter, which is reflected without encoding into a javascript: link that the victim activates. Users are recommended to upgrade to version 24.09.08, which fixes this issue.

Credit:

Minh Giang (@itscysamu) and Nicholas Zubrisky (@NZubrisky) of TrendAI Zero Day Initiative (reporter)

References:

https://ofbiz.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-144932

