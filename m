X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/41
Message-ID: <d656e2b9-0d9e-4096-bf37-4ee6d2e8d03d@apache.org>
Date: Tue, 15 Dec 2026 17:52:28 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-137115: Apache Tomcat: AsyncContext.dispatch() connection leak
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M22 through 9.0.124
- Apache Tomcat 8.5.16 through 8.5.100
- Apache Tomcat 7.0.0 through 7.0.109

Description:

Missing release of memory after effective lifetime vulnerability in 
Apache Tomcat caused by incorrect processing of the request URL during 
an asynchronous dispatch.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M22 through 9.0.124.



The following versions were EOL at the time the CVE was created but are
known to be affected: from 8.5.16 through 8.5.100, from 7.0.0 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

References:

https://lists.apache.org/thread.html/bjbjxfxwvkmxo5x6yctn3234x6bnkwpk
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-137115
