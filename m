X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/24
Message-ID: <7f2c6be0-b4cb-76c9-de5b-3c144483901c@apache.org>
Date: Tue, 15 Dec 2026 08:38:04 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129701: Apache Grails Spring Security REST, Grails Spring Security REST Plugin: Encrypted JWTs are accepted without a signature 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Spring Security REST 7.0.0-M4 before 7.0.18
- Apache Grails Spring Security REST 7.1.0 before 7.1.8
- Apache Grails Spring Security REST 7.2.0 before 7.2.5
- Apache Grails Spring Security REST 8.0.0-M1 before 8.0.1
- Grails Spring Security REST Plugin 1.5.0.M3 through 7.0.0-M3

Description:

Improper Verification of Cryptographic Signature vulnerability in the encrypted JWT support of Apache Grails Spring Security REST from 7.0.0-M4 through 7.0.17, from 7.1.0 through 7.1.7, from 7.2.0 through 7.2.4, and from 8.0.0-M1 through 8.0.0 allows an unauthenticated remote attacker who has the application's RSA public key to authenticate as any user via a JWT encrypted to that key, which the plugin accepted without a signature when grails.plugin.springsecurity.rest.token.storage.jwt.useEncryptedJwt is enabled. The plugin also deserialized the principal claim of such a token, so an attacker can execute code where a class usable for that is on the application's classpath. Applications that use the default signed JWTs are not affected.




This issue also affects org.grails.plugins:spring-security-rest from 1.5.0.M3 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.




Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue. Tokens issued before the upgrade are no longer accepted, so users have to log in again.

Credit:

buiih (GitHub: buihuyyy) (reporter)

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129701

