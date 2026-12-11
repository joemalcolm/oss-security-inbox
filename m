X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/13
Message-ID: <ce06cb9d-8376-c7f1-44d8-ad46872d1c93@apache.org>
Date: Fri, 11 Dec 2026 13:25:22 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-123795: Apache CXF: ClaimsAuthorizingInterceptor may skip @Claim requirements 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

In Apache CXF, ClaimsAuthorizingInterceptor stored @Claim rules by method name only, and recorded an empty rule for every method without a @Claim annotation. As a result, an unannotated overload could remove the claim requirements of an annotated method with the same name, and @Claim annotations declared on interfaces were ignored, allowing any authenticated caller to invoke the protected method regardless of their claims. Users are recommended to upgrade to 4.2.5, 4.1.10 or 3.6.14, which fix the issue.

References:

https://github.com/apache/cxf/commit/7816e8e7022fb1a56f382e06fdcce9069797ef7c
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-123795

