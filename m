X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/40
Message-ID: <07126e02-075d-4ee0-bfdb-0fb445290100@apache.org>
Date: Tue, 15 Dec 2026 17:53:31 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-137599: Apache Tomcat: Context path normalization cubic CPU consumption
Content-Type: text/plain; charset=utf-8

To:
Reply-To: announce@...cat.apache.org
Subject:
Severity: moderate

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat 7.0.58 through 7.0.109

Description:

Inefficient Algorithmic Complexity vulnerability in Apache Tomact when 
normalizing the context path after a call to AsyncContext.dispatch() 
could trigger a DoS.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124,.



The following versions were EOL at the time the CVE was created but are
known to be affected: from 8.5.0 through 8.5.100, from 7.0.58 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

References:

https://lists.apache.org/thread.html/9sxgll3gpmxs94dt11cznt8vl9n7wbt4
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-137599
