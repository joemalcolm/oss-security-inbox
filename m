X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/2
Message-ID: <5fe103cf-d55d-6f1d-9925-3b4b05cba6d7@apache.org>
Date: Fri, 04 Dec 2026 06:12:10 +0000
From: Attila Doroszlai <adoroszlai@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-55109: Apache Ozone: Missing Authorization on some Ozone Recon endpoints 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Ozone (org.apache.ozone:ozone-recon) 2.0.0 before 2.0.1
- Apache Ozone (org.apache.ozone:ozone-recon) 2.1.0 before 2.1.2

Description:

Missing Authorization vulnerability in Apache Ozone Recon.

Recon exposes a state-changing administrative endpoint, PUT /api/v1/datanodes/remove, to any authenticated but non-administrative user.


This issue affects Apache Ozone: 2.0.0, from 2.1.0 through 2.1.1.



Users are recommended to upgrade to version 2.1.2, 2.2.0 or later, which fix the issue.

This issue is being tracked as HDDS-15487 

Credit:

tonghuaroot (reporter)

References:

https://ozone.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-55109
https://issues.apache.org/jira/browse/HDDS-15487

