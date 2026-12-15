X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/35
Message-ID: <92ed010c-4781-49d5-9b8c-06cae7e7af84@apache.org>
Date: Tue, 15 Dec 2026 16:59:05 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135902: Apache Tomcat: Remote*Valve invalidAuthenticationWhenDeny no longer triggers authentication
Content-Type: text/plain; charset=utf-8

To:
Reply-To: announce@...cat.apache.org
Subject:

Severity: low

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M5 through 10.1.62
- Apache Tomcat 8.5.71 through 8.5.100
- Apache Tomcat through 7.0.109 unaffected
- Apache Tomcat 9.0.0.M1 through 9.0.124

Description:

Incorrect implementation of authentication algorithm vulnerability in 
Apache Tomcat allowed authentication bypass when 
invalidAuthenticationWhenDeny was configured on a request filter valve.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M5 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are
known to be affected:
from 8.5.71 through 8.5.100.



Users are recommended to upgrade to version 11.0.30, 10.1.63 or 9.0.125, 
which fix the issue.

Credit:

kkobugits (finder)

References:

https://lists.apache.org/thread.html/towho7hhzlo7r3k758jt3cdvwm1h4r7p
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135902
