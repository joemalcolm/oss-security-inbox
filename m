X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/29
Message-ID: <144fc6bd-c440-a12d-59b4-96cabdbbeaca@apache.org>
Date: Fri, 11 Dec 2026 15:29:00 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-63049: Apache StreamPipes: Missing object-level authorization for Data Lake measurement writes 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.98.0 before 0.99.0

Description:

Missing object-level authorization vulnerability in Apache StreamPipes Data Lake measurement writes allows an authenticated user with dataset write privileges to write data into measurements they do not have access to.




This issue affects Apache StreamPipes: from 0.98.0 before 0.99.0. 




Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

George Chen (reporter)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-63049

