X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/33
Message-ID: <4418f440-bf0d-cda7-0193-4f137f806e4f@apache.org>
Date: Fri, 11 Dec 2026 15:21:05 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-103874: Apache StreamPipes: Missing Authorization vulnerability in the pipeline element REST API 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.95.0 before 0.99.0

Description:

Missing Authorization vulnerability in the pipeline element REST API of Apache StreamPipes.




An authenticated user with the general privilege to read or write pipeline elements, but without permission on a specific data stream, data processor or data sink, can read, modify or delete that element by addressing it by its id.




This issue affects Apache StreamPipes: from 0.95.0 before 0.99.0.




Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Arpit Jain, GitHub handle arpitjain099 (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-103874

