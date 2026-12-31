X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/16
Message-ID: <115f8fe3-3fff-46b6-850c-3d115ec7bbf9@space.twc.de>
Date: Thu, 31 Dec 2026 16:10:23 +0100
From: Stefan Westerfeld <stefan@...ce.twc.de>
To: oss-security@...ts.openwall.com
Subject: gst123 0.1.3 through 0.5.0: stack-based buffer overflow in HTTP playlist handling
Content-Type: text/plain; charset=utf-8

    Hi!

I'm the upstream maintainer of gst123.

I've released gst123 0.5.1 and 1.0.0, which both fix a security
vulnerability affecting gst123 versions 0.1.3 through 0.5.0.

A stack-based buffer overflow in HTTP response parsing allows a
malicious server, or an attacker able to modify network traffic,
to crash gst123 and potentially execute arbitrary code when a user
loads a playlist over HTTP using the -@ option.

A crash has been confirmed. Arbitrary code execution has not been
demonstrated.

Local playlists and ordinary media URLs are unaffected.

Severity: High (CVSS 3.1: 7.1)
Identifier: GHSA-cvjc-6qw2-8pxr
CVE: requested via GitHub, assignment pending

Security advisory:
https://github.com/swesterfeld/gst123/security/advisories/GHSA-cvjc-6qw2-8pxr

Standalone fix:
https://github.com/swesterfeld/gst123/commit/6982eff99686739a86a8e9c590c56bb2c8869c88

Patch:
https://github.com/swesterfeld/gst123/commit/6982eff99686739a86a8e9c590c56bb2c8869c88.patch

The fix is small and self-contained and should be straightforward
to backport to older versions.

Please consider updating packaged versions of gst123 to 0.5.1 or 1.0.0,
or backporting the fix to older supported releases.

As a workaround, users can download HTTP playlists with a separate
tool and load them as local files.

This vulnerability was reported by the Deus Rex research team.

I'll follow up with the CVE identifier once it is available.

    Cu... Stefan
-- 
Stefan Westerfeld, http://space.twc.de/~stefan

