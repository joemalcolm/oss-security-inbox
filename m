X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/6
Message-ID: <124df926-aa36-70f2-7c3d-1b85083011bd@apache.org>
Date: Mon, 30 Nov 2026 10:29:47 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133637: Apache Struts: Validation message evaluated as an expression in the Bean Validation plugin 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Struts 2.5.0 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Improper neutralization of special elements used in an expression language statement ('Expression Language Injection') vulnerability in Apache Struts. If the application uses the Bean Validation plugin, a validation message that places the submitted value into its text could be evaluated as an expression rather than shown as text, which may lead to remote code execution. This can happen with validation constraints whose standard message already includes the value being validated. Struts 7 is affected only when the OGNL allowlist is disabled; it is enabled by default. Applications that do not use the Bean Validation plugin are not affected.

This issue affects Apache Struts: from 2.5.0 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Adam Korczynski of Ada Logics, for Anthropic (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-081
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133637

