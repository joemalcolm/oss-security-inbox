X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/22
Message-ID: <d843820e-8601-6d01-2985-ca3f19cb5bf3@apache.org>
Date: Tue, 15 Dec 2026 08:32:04 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-118031: Apache Grails Spring Security, Grails Spring Security Plugin: Missing authorization during startup 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Grails Spring Security 7.0.0-M4 before 7.0.18
- Apache Grails Spring Security 7.1.0 before 7.1.8
- Apache Grails Spring Security 7.2.0 before 7.2.5
- Apache Grails Spring Security 8.0.0-M1 before 8.0.1
- Grails Spring Security Plugin 5.0.0-RC1 through 7.0.0-M3

Description:

Missing Authorization vulnerability in the security filter chain initialization in Apache Grails Spring Security from 7.0.0-M4 before 7.0.18, from 7.1.0 before 7.1.8, from 7.2.0 before 7.2.5, and from 8.0.0-M1 before 8.0.1 on embedded servlet containers allows an unauthenticated remote attacker to access endpoints protected by @Secured annotations, static rules or Requestmap entries via HTTP requests sent during application startup, before the plugin has built its security filter chains.



This issue also affects org.grails.plugins:spring-security-core from 5.0.0-RC1 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.




Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue.

Credit:

Ali Alsatrawi (reporter)

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-118031

