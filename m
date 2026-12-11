X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/22
Message-ID: <2dab03f3-4949-5a21-aedc-c122fe6370af@apache.org>
Date: Fri, 11 Dec 2026 13:35:05 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141273: Apache CXF: SAML token restrictions not enforced for SamlToken policies without a security binding 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

When a SOAP endpoint’s WS-SecurityPolicy contains a SamlToken assertion but no Transport, Symmetric or Asymmetric binding, Apache CXF validates the SAML assertion without applying the configured audience restriction checks, the SAML OneTimeUse replay cache, or certificate revocation checking. As a result, a validly signed SAML assertion issued by a trusted issuer for a different service is accepted, and its subject becomes the authenticated caller. This happens in the default configuration, and explicitly setting security.audience-restrictions does not prevent it.
Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue.

Credit:

This issue was reported by NitroHex Security LLC (finder)

References:

https://github.com/apache/cxf/commit/96973d0e3fcab2b64a64181ee251a1d3627a1f2c
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141273

