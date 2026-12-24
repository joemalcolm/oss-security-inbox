X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/18
Message-ID: <e1aa34bc-7296-6ce5-44ca-847175ce40f9@apache.org>
Date: Thu, 24 Dec 2026 12:57:18 +0000
From: Arnout Engelen <engelen@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-159126: Apache Commons Lang: ExceptionUtils.getRootCauseStackTrace injection 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Commons Lang before 3.22.0
- Apache Commons Lang: all versions

Description:

Improper neutralization of internal special elements vulnerability in Apache Commons Lang. An attacker that could influence the exception message of an exception formatted with ExceptionUtils.getRootCauseStackTrace could trick it into showing invalid frames and dropping valid frames.



This issue affects Apache Commons Lang: before 3.22.0.



Users are recommended to upgrade to version 3.22.0 or later, which fix the issue.

References:

https://commons.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-159126

