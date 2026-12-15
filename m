X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/36
Message-ID: <0808f424-e5b9-4fcd-a030-06f016dbb25d@apache.org>
Date: Tue, 15 Dec 2026 16:58:05 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-136450: Apache Tomcat: WebDAV special paths not fully protected for COPY or MOVE
Content-Type: text/plain; charset=utf-8

Severity: low

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat 7.0.0 through 7.0.109

Description:

Insertion of sensitive information into Externally-Accessible file or 
directory vulnerability in Apache Tomcat due to missing checks in WebDAV 
COPY and MOVE.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are 
known to be affected: from 8.5.0 through 8.5.100, from 7.0.0 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63, 9.0.125, 
which fixes the issue.

Credit:

Calif.io in collaboration with Anthropic (finder)

References:

https://lists.apache.org/thread.html/hort7k4p3bmcg8c9tdrt946pcv9mt53c
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-136450
