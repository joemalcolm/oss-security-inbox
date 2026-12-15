X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/42
Message-ID: <c17de65c-fb45-4b66-aadf-c00fe4bc9908@apache.org>
Date: Tue, 15 Dec 2026 17:54:33 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-137918: Apache Tomcat: HTTP/2 streams reset while queued for execution are never dequeued
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0-M14 through 9.0.124
- Apache Tomcat 8.5.9 through 8.5.100
- Apache Tomcat through 7.0.109 unaffected

Description:

Missing release of memory after effective lifetime vulnerability in 
Apache Tomcat.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0-M14 through 9.0.124, from 8.5.9 
through 8.5.100.



Users are recommended to upgrade to version 11.0.30. 10.1.63, 9.0.125, 
which fix the issue.

Credit:

OpenSec Intelligence (finder)

References:

https://lists.apache.org/thread.html/7tz0h068kck2brfmjf8zlhwcxnoyp16y
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-137918
