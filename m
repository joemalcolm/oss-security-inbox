X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/39
Message-ID: <6540dfa3-4656-4ac3-9c36-6a16f27d2962@apache.org>
Date: Tue, 15 Dec 2026 17:00:20 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-136989: Apache Tomcat: HTTP/2 stream close during async processing can lead to request/response mix-up
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M23 through 11.0.29
- Apache Tomcat 10.1.27 through 10.1.62
- Apache Tomcat 9.0.92 through 9.0.124

Description:

Incorrect object recycling and re-use vulnerability in Apache Tomcat 
when an HTTP/2 stream is closed during async processing can lead to 
request/response mix-up.



This issue affects Apache Tomcat: from 11.0.0-M23 through 11.0.29, from 
10.1.27 through 10.1.62, from 9.0.92 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63, 9.0.125, 
which fix the issue.

Credit:

Mike Read (GitHub: Michael-JRead) (finder)

References:

https://lists.apache.org/thread.html/gwthv2l8fj3k6d47nxyyqvpsscstxhch
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-136989
