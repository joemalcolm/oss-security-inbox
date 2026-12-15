X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/31
Message-ID: <a6733b2b-5448-445d-98a5-21f771263238@apache.org>
Date: Tue, 15 Dec 2026 16:46:40 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133868: Apache Tomcat: HTTP/2 stream error during async processing leaks the StreamProcessor leading to DoS
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M26 through 11.0.29
- Apache Tomcat 10.1.30 through 10.1.62
- Apache Tomcat 9.0.95 through 9.0.124
- Apache Tomcat through 8.5.100 unaffected

Description:

Missing release of memory after effective lifetime vulnerability in 
Apache Tomcat.



This issue affects Apache Tomcat: from 11.0.0-M26 through 11.0.29, from 
10.1.30 through 10.1.62, 9.0.95 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125 
which fix the issue.

Credit:

kkobugits (finder)

References:

https://lists.apache.org/thread.html/ds5j824dswo71f7cqcwjy9ydrtd4hc02
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133868
