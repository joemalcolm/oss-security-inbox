X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/34
Message-ID: <cb113606-1292-4998-9471-ab3792d0f9ab@apache.org>
Date: Tue, 15 Dec 2026 16:54:30 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135329: Apache Tomcat: AJP request smuggling
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat 7.0.55 through 7.0.109

Description:

Inconsistent interpretation of HTTP requests ('HTTP Request/Response 
smuggling') vulnerability in Apache Tomcat's AJP connector.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.2.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are 
known to be affected: from 8.5.0 through 8.5.100, from 7.0.55 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

Credit:

kkobugits (finder)

References:

https://lists.apache.org/thread.html/hlkg9dzkl2vj8tjlcm7c61bykpfk77r2
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135329
