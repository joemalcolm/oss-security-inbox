X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/10
Message-ID: <9e8ee7e3-d5fe-91d7-3e2a-a6a3ef637004@apache.org>
Date: Mon, 30 Nov 2026 10:30:45 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133641: Apache Struts: Disproportionate expansion of BigDecimal request parameters in the number tag and localized messages 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Struts 2.5.12 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Asymmetric resource consumption (amplification) vulnerability in Apache Struts. When a request parameter is bound to an arbitrary-precision decimal (java.math.BigDecimal) property that is then rendered through the number tag, or passed as an argument into a localized message, including the error message of a validator that rejects the value, the framework can build a string many orders of magnitude larger than the request that produced it. The string is built on the server whether or not it is sent to the client, allowing an unauthenticated remote attacker to exhaust server CPU and memory. Applications that do not bind request parameters to BigDecimal properties, or that neither render them with the number tag nor pass them into localized messages, are not affected. Properties of other numeric types are not affected.

This issue affects Apache Struts: from 2.5.12 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Arun Manni (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-085
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133641

