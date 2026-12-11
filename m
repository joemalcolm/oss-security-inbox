X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/11
Message-ID: <75414562-ea9b-9c3f-56e3-49aa11f345ab@apache.org>
Date: Fri, 11 Dec 2026 12:25:02 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-118950: Apache CXF: JSONP callback parameter allows injection of attacker-controlled script 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

The JSONP support in Apache CXF's JAX-RS providers (JsonpInInterceptor, JsonpPreStreamInterceptor and JsonpJaxrsWriterInterceptor) does not validate the callback name taken from the "_jsonp" query parameter. The value is written verbatim at the start of the response, which is served as JavaScript from the service's own origin.

An attacker who can get a victim to load such a URL can inject arbitrary JavaScript into the response, for example:

  GET /service/books/123?_jsonp=alert(document.domain)//

This can be used to get around a Content Security Policy that allows scripts from the service's origin (script-src 'self') when combined with an HTML injection on that origin, or to mount Reflected File Download attacks. Only deployments that have registered the JSONP interceptors are affected. They are not enabled by default.

Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue.

Credit:

This issue was independently found by Naveed Khan (independent security researcher) and Claude agents to study the security of open-source projects (finder)

References:

https://github.com/apache/cxf/commit/ea2c3ee57ceef29c6d79d609009cc153522e9136
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-118950

