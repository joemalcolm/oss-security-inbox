X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/26
Message-ID: <042ed3e5-ec30-c9be-acc3-82eabd454367@apache.org>
Date: Fri, 11 Dec 2026 14:55:17 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-46742: Apache StreamPipes: Data Explorer: InfluxQL Injection via Unsanitized Input 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache StreamPipes 0.69.0 through 0.98.0

Description:

Improper Neutralization of Special Elements in Data Query Logic vulnerability.



Authenticated users could exploit a query injection issue in the Apache StreamPipes data explorer, where untrusted REST query parameters were insufficiently neutralized before being incorporated into `GROUP BY` clauses and passed to the downstream query parser.




This issue affects undefined: from 0.69.0 through 0.98.0.



Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Andrea Cosentino from Apache Software Foundation (finder)
n0mi1k (finder)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-46742

