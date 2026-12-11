X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/23
Message-ID: <8e6df250-529d-5f1f-e1f0-3d3abcfa0103@apache.org>
Date: Fri, 11 Dec 2026 13:35:26 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-145151: Apache CXF: OAuth2 identity confusion in the encrypting data providers due to unescaped token serialization 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

In Apache CXF, the OAuth2 DefaultEncryptingOAuthDataProvider and DefaultEncryptingCodeDataProvider, and JoseSessionTokenProvider, serialize token, authorization code and session state using separator characters without escaping the values. A user whose login name contains one of these characters, or a client that supplies a crafted value in an authorization request, can cause the stored state to be read back with a different user subject, and so obtain an access token or authorization code for another user. Deployments using the JPA or JCache data providers or JWT access tokens are not affected.
Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue. Users who cannot upgrade can switch to the JPA or JCache data providers or to JWT access tokens.

Credit:

This issue was reported by NitroHex Security LLC (finder)

References:

https://github.com/apache/cxf/commit/90ee02b3adc5edf701603fcc409052fb15764a92
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-145151

