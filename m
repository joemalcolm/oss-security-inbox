X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/32
Message-ID: <4f0f46b9-d464-4b4c-a25c-146f15a1873f@apache.org>
Date: Tue, 15 Dec 2026 16:50:50 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135103: Apache Tomcat: No timeout while waiting for h2c connection preface leads to DoS
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.20 through 9.0.124
- Apache Tomcat through 8.5.100 unaffected

Description:

Uncontrolled Resource Consumption vulnerability in Apache Tomcat during 
parsing of h2c connection preface can lead to a DoS.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.20 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

References:

https://lists.apache.org/thread.html/m3zfvg73h3s9sofy50mgzrm7kk0jtyld
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135103
