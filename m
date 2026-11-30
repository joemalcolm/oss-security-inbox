X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/7
Message-ID: <4bfe4d14-2ab0-6a38-cef7-7802d149a93c@apache.org>
Date: Mon, 30 Nov 2026 10:30:14 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133638: Apache Struts: Execute and Wait Interceptor lets the Token Interceptor accept a token the application did not issue 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Struts 2.1.2 through 2.3.37
- Apache Struts 2.5.0 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Cross-site request forgery (CSRF) vulnerability in Apache Struts. If the application uses the Execute and Wait Interceptor, a request to such an action could cause the Token Interceptor and the Token Session Interceptor to accept a token the application never issued, so a cross-site request could defeat the protection these interceptors give against cross-site request forgery. Applications that do not use the Execute and Wait Interceptor, or that do not rely on the Token Interceptor or the Token Session Interceptor, are not affected.

This issue affects Apache Struts: from 2.1.2 through 2.3.37, from 2.5.0 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Adam Korczynski of Ada Logics, for Anthropic (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-082
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133638

