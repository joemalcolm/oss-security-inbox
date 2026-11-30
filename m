X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/14
Message-ID: <131b68aa-495b-3a28-c55b-bd6d0c30c469@apache.org>
Date: Mon, 30 Nov 2026 10:29:18 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133649: Apache Struts: HTTP method restriction declared on an action class is not enforced in Struts 6.9.0 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Struts 6.9.0

Description:

Incorrect authorization vulnerability in Apache Struts. Struts can restrict an action to a set of HTTP methods through annotations declared either on the action class or on the action method. In Struts 6.9.0 a restriction declared only on the action class is not enforced when the action configuration names the method to be invoked, so a request that uses a method the application intended to reject is accepted and the action runs. Applications that do not use these annotations are not affected. Neither are applications that declare the restriction on the invoked method, nor actions left to the default method. Struts 6.8.0 and earlier are not affected, and no release on the 7.x maintenance line is affected.

This issue affects Apache Struts: 6.9.0.

Users are recommended to upgrade to version 6.10.0, which fixes the issue.

Credit:

Gouri Sankar A (g0w6y) (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-079
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133649

