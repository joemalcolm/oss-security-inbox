X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/44
Message-ID: <92b426de-e9c9-4317-97f3-c30ecc4438b4@apache.org>
Date: Tue, 15 Dec 2026 17:06:32 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140028: Apache Tomcat: TLS-mode cluster accepts unauthenticated channel messages over UDP
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.28 through 11.0.29
- Apache Tomcat 10.1.62
- Apache Tomcat 9.0.124

Description:

Improper enforcement of message integrity during transmission in a 
communication channel vulnerability in Apache Tomcat allowed unencrypted 
cluster messages to be processed when TLS encryption and multicast 
membership was configured.



This issue affects Apache Tomcat: from 11.0.28 through 11.0.29, 10.1.62, 
9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fixes the issue.

Credit:

Rongen Wang and Haobo Huang of NitroHex Security LLC (finder)

References:

https://lists.apache.org/thread.html/qgqsmm0hrdg9mlz15mw934r7db201py8
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140028
