X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/38
Message-ID: <77f50af2-97b4-4aa8-8d35-cfa959b6f8cb@apache.org>
Date: Tue, 15 Dec 2026 17:01:43 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-136824: Apache Tomcat: WebSocket permessage-deflate LZ77 window de-sync
Content-Type: text/plain; charset=utf-8

Severity: low

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat 7.0.56 through 7.0.109

Description:

(Incomplete Internal State Distinction) vulnerability in Apache Tomcat 
when processing WebSocket messages using permessage-deflate and a 
message is received for which the application has not configured a handler.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are
known to be affected: from 8.5.0 through 8.5.100, from 7.0.56 through 
7.0.109. Older unsupported versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63, 9.0.125, 
which fix the issue.

Credit:

Mike Read (GitHub: Michael-JRead) (finder)

References:

https://lists.apache.org/thread.html/9h2rs79qtfkqwj4sbxw5fph06rq7wljq
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-136824
