X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/28
Message-ID: <2c172c39-028f-f22f-9b18-1b252ee3523c@apache.org>
Date: Fri, 11 Dec 2026 15:29:42 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-59699: Apache StreamPipes: Missing authorization checks allow low-privilege REST access 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache StreamPipes 0.93.0 through 0.98.0

Description:

Apache StreamPipes hardens method-level authorization checks on several REST resources. These allowed an authenticated low-privilege user to access operations, including function registry, mail, and shared template endpoints, that should require stronger authorization.



This issue affects Apache StreamPipes: from through 0.98.0.



Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Santosh Kumar Puppala (GitHub https://github.com/Santoshkumarpuppala) (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-59699

