X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/11
Message-ID: <azTlXgbTiJA1UKT1@gxis.de>
Date: Wed, 30 Dec 2026 12:05:02 +0100
From: Alexander Bochmann <ab@...ts.gxis.de>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-160795 SOGo/SOPE web server path traversal allows unauthenticated file read
Content-Type: text/plain; charset=utf-8

Hi -

not affiliated with either of the projects nor bug discovery, 
just writing here for some more visibility. SOGo is a webmail / 
calendar / contacts application that also provides CalDAV and 
CardDAV sync.

Two days ago, the Mailcow project discovered that a vulnerability 
in the SOGo SOPE framework was actively used in attacks. They 
identified a fix in the SOPE master branch that was not yet in any 
SOGo release:
https://mailcow.email/posts/2026/release-2026-12/#2026-12b-release-28th-december-2026

The maintainers of the SOGo project published an adivsory yesterday,
"Unauthenticated file read in SOGo (actively exploited)":
https://github.com/Alinto/sogo/security/advisories/GHSA-q32f-prv7-wr9v

Since I'm running SOGo on a Debian fork myself, I notified Debian, 
which resulted in:
https://security-tracker.debian.org/tracker/CVE-2026-160795

When running SOGo as part of a Mailcow installation, their release 
2026-12b has the fix.

Debian stable is still vulnerable (haven't checked any other distributions 
or projects packaging SOGo), so the only workaround short of shutting 
down SOGo probably is to use the request filter rules mentioned in the 
Mailcow and SOGo advisories.

Alex.

