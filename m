X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/5
Message-ID: <15f73a02-ef76-e9ea-c067-1c86c9103161@apache.org>
Date: Mon, 30 Nov 2026 10:29:29 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133636: Apache Struts: Fetch Metadata Interceptor accepts cross-site requests its resource isolation policy rejects 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Origin validation error vulnerability in Apache Struts. The Fetch Metadata Interceptor, which is part of the default interceptor stack, did not enforce its documented resource isolation policy: some cross-site requests that the policy rejects were accepted and reached the action. An application relying on the interceptor as a defence against cross-site request forgery and cross-origin information leaks did not receive that protection. Applications that protect their state-changing actions independently of Fetch Metadata, and that do not serve sensitive data in responses that another site could load, are not affected in practice. Releases before 6.0.0 do not include the interceptor and are not affected.

This issue affects Apache Struts: from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Bryan Liang (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-080
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133636

