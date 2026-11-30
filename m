X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/13
Message-ID: <2bf66bbe-eac4-e599-54ad-832f4f2ecaee@apache.org>
Date: Mon, 30 Nov 2026 10:31:15 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133644: Apache Struts: HTTP method restriction declared on an action's default method is not enforced 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Struts 6.2.0 through 6.13.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Incorrect authorization vulnerability in Apache Struts. An action can restrict which HTTP methods it accepts with the HTTP method annotations such as @HttpPost. When the annotation is placed on the action's default method and the action mapping does not name that method explicitly, the restriction is not enforced and the action can be invoked with any HTTP method. Applications that do not use these annotations are not affected. Actions that carry the annotation on the action class enforce the restriction as documented.

This issue affects Apache Struts: from 6.2.0 through 6.13.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 7.5.0, which fixes the issue. The 6.x maintenance line does not carry the fix; on 6.x, declare the restriction on the action class instead of on the method.

Credit:

Gouri Sankar A (g0w6y) (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-088
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133644

