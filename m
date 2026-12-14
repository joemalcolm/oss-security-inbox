X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/13
Message-ID: <fe848439-eac3-d047-2c43-a18bea0ffb85@apache.org>
Date: Mon, 14 Dec 2026 10:19:58 +0000
From: Arturo Bernal <abernal@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-111983: Apache JSPWIKI: Blog RSS may disclose ACL-protected entries 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache JSPWIKI 3.0.0

Description:

Access Control List bypass in Default RSS Generator in Apache JSPWIKI 2.12.5 and earlier and 3.0.0 on all platforms allows access to information that may bypass page level access control lists via the RSS and ATOM feeds (if enabled).
Users are recommended to upgrade to version 2.12.6 or 3.0.1 which fixes this issue.

This issue is being tracked as JSPWIKI-1307 

Credit:

Masumi Tanaka (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-111983
https://issues.apache.org/jira/browse/JSPWIKI-1307

