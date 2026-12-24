X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/17
Message-ID: <dd3c67d4-7014-d3ad-2e6b-72a95cf3a831@apache.org>
Date: Thu, 24 Dec 2026 12:57:08 +0000
From: Arnout Engelen <engelen@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-159125: Apache Commons Lang: DurationFormatUtils.formatPeriod DoS 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Commons Lang before 3.21.0
- Apache Commons Lang: all versions

Description:

Uncontroller Resource Consumption vulnerability in Apache Commons Lang. Passing dates far in the future to DurationFormatUtils.formatPeriod would cause unreasonable resource use.



This issue affects Apache Commons Lang: before 3.21.0.



Users are recommended to upgrade to version 3.21.0 or later, which fix the issue.

This issue is being tracked as f014 

References:

https://commons.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-159125
https://issues.apache.org/jira/browse/f014

