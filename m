X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/12
Message-ID: <CADk+mPAnEWp7UoqLGT-DdVv4RgBoAfCByK8gYEa5QX3MRG2bHQ@mail.gmail.com>
Date: Tue, 1 Dec 2026 18:30:14 +0200
From: rgerhards@...scon.com
To: oss-security@...ts.openwall.com
Subject: rsyslog: gtls driver: x509/name check can accept a certificate that has no matching Common Name (GHSA-2j6x-gq6h-q426)
Content-Type: text/plain; charset=utf-8

Hello,

rsyslog has published the following security advisory(ies). The
distros list was notified in advance.

Fix: https://github.com/rsyslog/rsyslog/pull/8147

GHSA-2j6x-gq6h-q426: gtls driver: x509/name check can accept a
certificate that has no matching Common Name
Advisory: https://github.com/rsyslog/rsyslog/security/advisories/GHSA-2j6x-gq6h-q426

### Summary
When rsyslog uses the GnuTLS network stream driver (`gtls`) with
`StreamDriver.AuthMode="x509/name"`, the peer-name check could take
the text after a `CN=` sequence found anywhere in the certificate
subject, including inside the value of another attribute such as `OU`
or `O`. A certificate whose subject is, for example, `O=Tenant,
OU=xCN=central-log.example` and has no real Common Name was therefore
accepted as `central-log.example`.

### Impact
A peer that holds a certificate issued by a CA that rsyslog trusts,
and that could choose a non-CN subject attribute when the certificate
was issued, can be authenticated as any name listed in
`PermittedPeer`. On a receiving server (imtcp) this allows log
messages to be injected as a trusted sender. Certificate-chain
validation is not affected: an untrusted or self-signed certificate is
still rejected. Whether a particular CA lets requesters choose such
subject values depends on its enrollment policy; we are not aware of a
specific production setup that does.

Only the `gtls` driver is affected by this issue. Setups that do not
use `x509/name` are not affected.

### Affected versions
All versions with the `gtls` x509/name check up to and including 8.2610.0.

### Patches
Fixed in the 2026-12-01 daily stable build, which will be part of the
next scheduled stable release. The check now reads the actual Common
Name attribute from the certificate instead of searching the subject
text.

### Workarounds
- Use `x509/fingerprint` authentication, or
- make sure your CA does not let requesters set arbitrary subject
attributes (OU, O, L, ...) for certificates it signs.

### Severity
Moderate. CVSS 3.1: `CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N`
(5.9). CVSS 4.0:
`CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N`.

### Credits
Zachariah Mithani (AploSec), @zachariah-mithani, for reporting the
issue with a complete reproducer.

Affected: rsyslog >= 3.19.4
Fixed in: 2026-12-01 daily stable
Severity: Medium
Credits: @zachariah-mithani

Regards,
the rsyslog security team
(sent automatically by the rsyslog release system)
