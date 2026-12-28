X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/11
Message-ID: <CA+v+6sFQh+szd=F=67f76_KfUUYgf-szkR=Miv2ZKPL==byPOw@mail.gmail.com>
Date: Mon, 28 Dec 2026 13:48:30 +0100
From: Arturo Bernal <abernal@...che.org>
To: httpclient-users@...apache.org, announce@...che.org, dev@...apache.org,  security@...che.org, oss-security@...ts.openwall.com
Subject: CVE-2026-135460: Apache HttpClient: SpkiPinningClientTlsStrategy matches pins against any certificate sent by the peer
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache HttpClient 5.6 through 5.6.5
- Apache HttpClient 5.7-alpha1, 5.7-beta1

Description:

SpkiPinningClientTlsStrategy matched a configured SPKI pin against
every certificate returned by SSLSession.getPeerCertificates(), not
only the peer's end-entity (leaf) certificate that the handshake
signature actually authenticates. An attacker holding a certificate
the client's trust manager accepts for the host could append the
pinned certificate itself (public data, no private key needed) to the
chain it sends, and the pin check would wrongly match it. This defeats
the purpose of SPKI pinning as a defense against a wrongly issued or
otherwise compromised certificate.

Mitigation:

Upgrade to Apache HttpClient 5.6.6 or 5.7, which restricts pin
matching to the peer's leaf certificate. This is a behavioral change:
a pin configured for an intermediate or CA certificate no longer
matches and such connections now fail closed. Replace any non-leaf pin
with the corresponding leaf-key pin before upgrading.

Credit:

Mohammed Hassan (Hsnmohd), who reported this issue.

References:

https://github.com/apache/httpcomponents-client/commit/de9ae1e37e4d11fa0ff04bbc4d6d62e2d09402ab
https://github.com/apache/httpcomponents-client/pull/933
https://hc.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135460
