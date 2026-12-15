X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/37
Message-ID: <6cd34c66-4901-4873-9985-68e8bc22a8b8@apache.org>
Date: Tue, 15 Dec 2026 16:56:27 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-136767: Apache Tomcat: HTTP request smuggling due to processing of bare LF
Content-Type: text/plain; charset=utf-8

Severity: low

Affected versions:

- Apache Tomcat 11.0.0-M20 through 11.0.29
- Apache Tomcat 10.1.24 through 10.1.62
- Apache Tomcat 9.0.89 through 9.0.124
- Apache Tomcat through 8.5.100 unaffected

Description:

Inconsistent interpretation of HTTP requests ('HTTP Request/Response 
smuggling') vulnerability in Apache Tomcat due to processing a bare LF.



This issue affects Apache Tomcat: from 11.0.0-M20 through 11.0.29, from 
10.1.24 through 10.1.62, from 9.0.89 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63, 90.125, 
which fixes the issue.

Credit:

Mike Read (GitHub: Michael-JRead) (finder)

References:

https://lists.apache.org/thread.html/wdnj1fkyhhsocj5y1723xfskk0o39qyo
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-136767
