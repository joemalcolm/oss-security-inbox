X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/29
Message-ID: <b77bb1bb-db5d-46bf-967c-0910faf16cb0@apache.org>
Date: Tue, 15 Dec 2026 16:44:43 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-118580: Apache Tomcat: LockOutRealm bypass via leading and/or trailing space
Content-Type: text/plain; charset=utf-8

Severity: low

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat 7.0.0 through 7.0.109

Description:

Improper neutralization of whitespace vulnerability in Apache Tomcat 
allowed the LockoutRealm to be bypassed.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are 
known to be affected: from 8.5.0 through 8.5.100, from 7.0.0 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125 
which fix the issue.
Note: Tomcat 11.0.28 was not released

Credit:

Mike Read (GitHub: Michael-JRead) (finder)

References:

https://lists.apache.org/thread.html/xbrmv3lpwjkc3tfyvr7b22zqztxnpfz6
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-118580
