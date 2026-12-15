X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/30
Message-ID: <5824de98-1346-4e84-af89-bbb6e025374d@apache.org>
Date: Tue, 15 Dec 2026 16:49:25 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-132614: Apache Tomcat: HTTP/2 sendfile write timeout leaves the connection open
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.19 through 9.0.124
- Apache Tomcat through 8.5.100 unaffected

Description:

Missing release of resource after effective lifetime vulnerability in 
Apache Tomcat enables DoS via connection exhaustion when HTTP/2 sendfile 
is used.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.19 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

Credit:

kkobugits (GitHub: https://github.com/kkobugits) (finder)

References:

https://lists.apache.org/thread.html/fxp0qgv78d2ww3xj7l9ynjjycycx7s0y
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-132614
