X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/12
Message-ID: <CA+v+6sGv-pu33z-G1aboeHv_cMENWM5obZiR51quFVD3z=VApg@mail.gmail.com>
Date: Mon, 28 Dec 2026 13:48:19 +0100
From: Arturo Bernal <abernal@...che.org>
To: httpclient-users@...apache.org, announce@...che.org, dev@...apache.org,  security@...che.org, oss-security@...ts.openwall.com
Subject: CVE-2026-135461: Apache HttpClient: SpkiPinningClientTlsStrategy pinning bypass via trailing-dot hostname
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache HttpClient 5.6 through 5.6.5
- Apache HttpClient 5.7-alpha1, 5.7-beta1

Description:

SpkiPinningClientTlsStrategy did not normalize a trailing dot in the
hostname (the absolute, fully-qualified form, e.g. "api.example.com.")
before matching it against configured SPKI pin patterns. The
underlying TLS hostname verification treats the trailing-dot form as
the same host as the dotless form, but the pin pattern was matched
literally. An application that connected using the trailing-dot form,
directly or because something upstream appended it, would find no
matching pin rule for that host, and pin enforcement was silently
skipped, falling back to ordinary CA trust for that connection instead
of failing closed.

Mitigation:

Upgrade to Apache HttpClient 5.6.6 or 5.7, which normalizes the
trailing dot on both the hostname and the pin pattern before matching.

Credit:

Javid Khan, who reported this issue and contributed the fix.

References:

https://github.com/apache/httpcomponents-client/commit/306a1e3b8194b5bf7579efa1001206163346050c
https://github.com/apache/httpcomponents-client/pull/902
https://hc.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135461
