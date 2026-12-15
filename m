X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/28
Message-ID: <d0b8a80d-3ae8-4969-9d1c-3564e484616d@apache.org>
Date: Tue, 15 Dec 2026 16:43:22 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-94232: Apache Tomcat: Absolute domain name bypass of strict SNI validation
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache Tomcat 11.0.25 through 11.0.29
- Apache Tomcat 10.1.58 through 10.1.62
- Apache Tomcat 9.0.121 through 9.0.124

Description:

Improper input validation vulnerability in Apache Tomcat due to 
incomplete fix for CVE-2026-65637.



This issue affects Apache Tomcat: from 11.0.25 through 11.0.29, from 
10.1.58 through 10.1.62, from 9.0.121 through 9.0.124.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

Credit:

Opr4 (finder)
Mike Read (GitHub: Michael-JRead) (finder)

References:

https://lists.apache.org/thread.html/w09fr7bl10hbmd08x0vw5xhvcn3y5khg
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-94232
