X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/24
Message-ID: <884df386-62b3-3ef3-6144-af89ca3ffb19@apache.org>
Date: Fri, 11 Dec 2026 13:36:33 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-145155: Apache CXF: Subject certificate constraints not applied to SAML tokens processed by SamlTokenInterceptor 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

When a SOAP endpoint is secured with a WS-SecurityPolicy SamlToken policy without a security binding, and the request is processed in the default (DOM, non-streaming) mode, the SamlTokenInterceptor validates the signature of the SAML assertion without applying the subject DN constraints configured via the security.subject.cert.constraints property. If the signature trust store contains a CA certificate, and security.subject.cert.constraints is used to restrict which certificates issued by that CA may sign SAML assertions (for example, to the certificate of a particular STS or IdP), then an attacker who holds the private key of any other certificate issued by that CA can sign an assertion with an arbitrary subject and attributes, and it will be accepted. The streaming (StAX) interceptor installed for the same policy enforces the constraints correctly.
Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14 which fix this issue.

Credit:

Rongen Wang and Haobo Huang of NitroHex Security LLC (finder)

References:

https://github.com/apache/cxf/commit/200e5586975b0c1b4890464588d9cb112a5c3d0e
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-145155

