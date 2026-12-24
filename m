X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/16
Message-ID: <911d4873-0123-0c7a-f5e7-6d89aa13b73f@apache.org>
Date: Thu, 24 Dec 2026 12:56:57 +0000
From: Arnout Engelen <engelen@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-159123: Apache Commons Lang: LocaleUtils DoS 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Commons Lang before 3.21.0
- Apache Commons Lang: all versions

Description:

Uncontrolled Recursion vulnerability in Apache Commons Lang. Passing many different invalid values to LocaleUtils could lead to unreasonable memory and lookup times.



This issue affects Apache Commons Lang: before 3.21.0.



Users are recommended to upgrade to version 3.21.0 or later, which fix the issue.

This issue is being tracked as f007 

References:

https://commons.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-159123
https://issues.apache.org/jira/browse/f007

