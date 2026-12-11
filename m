X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/12
Message-ID: <6af970c4-fcff-84cb-f686-ca63f9cd49a0@apache.org>
Date: Fri, 11 Dec 2026 13:21:39 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-123794: Apache CXF: OAuthScopesFilter can apply the wrong @Scopes rule to overloaded or overridden methods 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

In Apache CXF, OAuthScopesFilter stored @Scopes rules by method name only, so overloaded or overridden JAX-RS resource methods could share one rule. As a result, a method requiring a privileged scope could be invoked with a token holding only a weaker scope. Users are recommended to upgrade to 4.2.5, 4.1.10 or 3.6.14, which fix the issue.

Credit:

Abhishek Kushwaha(abhishekkushwaha4u) (finder)

References:

https://github.com/apache/cxf/commit/832021f8e623721ec9e17e522f173fc915a366ee
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-123794

