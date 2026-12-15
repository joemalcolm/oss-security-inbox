X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/43
Message-ID: <a27741a9-cbe7-4bb5-bdc1-3847421946d5@apache.org>
Date: Tue, 15 Dec 2026 17:51:36 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-138046: Apache Tomcat: Trailing slash on WebDAV PUT/DELETE/PROPPATCH bypasses exact-path and extension constraints
Content-Type: text/plain; charset=utf-8

Severity: low

Affected versions:

- Apache Tomcat 11.0.1 through 11.0.29
- Apache Tomcat 10.1.32 through 10.1.62
- Apache Tomcat 9.0.97 through 9.0.124
- Apache Tomcat through 8.5.100 unaffected

Description:

Authentication bypass using an alternate path or channel vulnerability 
in Apache Tomcat processing requests with a trailing slash on WebDAV 
PUT/DELETE/PROPPATCH bypasses exact-path and extension constraints.



This issue affects Apache Tomcat: from 11.0.1 through 11.0.29, from 
10.1.32 through 10.1.62, from 9.0.97 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63, 9.0.125, 
which fix the issue.

Credit:

OpenSec Intelligence (finder)

References:

https://lists.apache.org/thread.html/rmkwp7pmbqxsl9ocp031g36c4f2ktnvw
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-138046
