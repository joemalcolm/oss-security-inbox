X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/10
Message-ID: <8799696b-1ed9-4aa1-be24-76162c0a4036@jvf.cc>
Date: Wed, 9 Dec 2026 08:11:17 -0800
From: Jay Faulkner <jay@....cc>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-056] Ironic: GET /v1/lookup returns an already-issued agent token (CVE-2026-122991)
Content-Type: text/plain; charset=utf-8

===========================================================================
OSSA-2026-056: Ironic: GET /v1/lookup returns an already-issued agent token
===========================================================================

:Date: December 09, 2026
:CVE: CVE-2026-122991


Affects
~~~~~~~
- Ironic: >=14.0.0 <32.2.1, >=33.0.0 <35.2.1, >=36.0.0 <39.0.1


Description
~~~~~~~~~~~
Tuomo Tanskanen of Ericsson Software Technology discovered a
vulnerability in Ironic API. An unauthenticated client can send
a request to GET /v1/lookup which returns the agent token
unredacted. Unlike OSSA-0106, this requires no race and also can
be used to extract tokens even when a node is using a virtual
media-based boot interface.
			


Patches
~~~~~~~
-https://review.opendev.org/1019846 (2023.1/antelope (unmaintained))
-https://review.opendev.org/1019842 (2024.1/caracal (unmaintained))
-https://review.opendev.org/1019841 (2025.1/epoxy (unmaintained))
-https://review.opendev.org/1019847 (2025.2/flamingo)
-https://review.opendev.org/1019839 (2026.1/gazpacho)
-https://review.opendev.org/1019838 (2026.2/hibiscus)
-https://review.opendev.org/1019837 (2027.1/indri (development))
-https://review.opendev.org/1019845 (Bugfix/37.0)
-https://review.opendev.org/1019844 (Bugfix/38.0)


Credits
~~~~~~~
- Tuomo Tanskanen from Ericsson Software Technology


References
~~~~~~~~~~
-https://launchpad.net/bugs/2172389
-http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-122991


Notes
~~~~~
- Patches are provided as a courtesy for unmaintained and bugfix
   branches. No new releases will be pushed for these branches.



Content of type "text/html" skipped

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (496 bytes)
