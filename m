X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/33
Message-ID: <718aad1f-f4df-4107-a845-b06a8c285477@apache.org>
Date: Tue, 15 Dec 2026 16:52:52 +0000
From: Mark Thomas <markt@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135281: Apache Tomcat: AJP response mix-up
Content-Type: text/plain; charset=utf-8

Severity: important

Affected versions:

- Apache Tomcat 11.0.0-M1 through 11.0.29
- Apache Tomcat 10.1.0-M1 through 10.1.62
- Apache Tomcat 9.0.0.M1 through 9.0.124
- Apache Tomcat 8.5.0 through 8.5.100
- Apache Tomcat through 7.0.109 unaffected

Description:

Buffer under-read vulnerability in Apache Tomcat meant that a large 
non-blocking write could result in the response body being split between 
the current request and the next request received on that connection 
leading most likely to failure of the second request and possibly 
leakage of data from the first response to the second.



This issue affects Apache Tomcat: from 11.0.0-M1 through 11.0.29, from 
10.1.0-M1 through 10.1.62, from 9.0.0.M1 through 9.0.124.



The following versions were EOL at the time the CVE was created but are 
known to be affected: from 8.5.0 through 8.5.100. Older unsupported 
versions may also be affected.



Users are recommended to upgrade to version 11.0.30, 10.1.63 and 
9.0.125, which fixes the issue.

Credit:

Rizwan Bedekar, https://github.com/r-bedekar (finder)

References:

https://lists.apache.org/thread.html/y54j4rdgj7gknsz5jh8r9kkjc758vyqd
https://tomcat.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135281
