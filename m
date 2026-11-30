X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/9
Message-ID: <0a6d90ae-b526-f704-6a77-5b8898635877@apache.org>
Date: Mon, 30 Nov 2026 10:30:36 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133640: Apache Struts: Incomplete fix for CVE-2026-104712: disproportionate response size when rendering BigDecimal request parameters 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Struts 2.5.12 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Asymmetric resource consumption (amplification) vulnerability in Apache Struts. The fix released for CVE-2026-104712 in Struts 6.12.0 and 7.4.0 does not cover all affected values. When a request parameter is bound to an arbitrary-precision decimal (java.math.BigDecimal) property that is then rendered as text through the property tag or a form field, the framework can still produce a response many orders of magnitude larger than the request, allowing an unauthenticated remote attacker to exhaust server CPU and outbound network capacity with sustained low-volume traffic. Applications that do not bind request parameters to BigDecimal properties, or never render such a property as text through the property tag or a form field, are not affected. Properties of other numeric types are not affected.

This issue affects Apache Struts: from 2.5.12 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Yu Deshui (于得水), (@qiushui_sky) (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-084
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133640

