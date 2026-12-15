X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/23
Message-ID: <896c0dc0-e078-429f-26b8-039452fbf124@apache.org>
Date: Tue, 15 Dec 2026 08:36:41 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129108: Apache Grails Spring Security REST, Grails Spring Security REST Plugin: OAuth login redirects the REST access token to a callback URL from the request 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Spring Security REST 7.0.0-M4 through 7.0.2
- Apache Grails Spring Security REST 8.0.0-M1
- Grails Spring Security REST Plugin 1.2.4 through 7.0.0-M3

Description:

URL Redirection to Untrusted Site ('Open Redirect') vulnerability in the Apache Grails Spring Security REST plugin.




When an application configures an OAuth provider, /oauth/authenticate/<provider> accepted any URL in its callback parameter. After the user completed the provider login, the plugin redirected the browser to that URL with a newly issued REST access token appended. A link to the endpoint could therefore send a user's access token to another site, which could then call the application's REST API as that user.




Users are recommended to upgrade to Grails 7.0.18, 7.1.8, 7.2.5 or 8.0.1, where the plugin redirects only to callback URLs of the origins listed in grails.plugin.springsecurity.rest.oauth.allowedCallbackOrigins. In the plugin versions released with Grails 7.0.14 to 7.0.17, 7.1.4 to 7.1.7, 7.2.x up to 7.2.4 and 8.0.0, the parameter fails before the URL is stored, so those versions are not affected.




This issue also affects org.grails.plugins:spring-security-rest from 1.2.4 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.

Credit:

buiih (GitHub: buihuyyy) (reporter)

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-129108

