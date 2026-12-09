X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/3
Message-ID: <s7p0r6pr-s780-q443-46o9-np2qs38q64n9@unkk.fr>
Date: Wed, 9 Dec 2026 08:03:46 +0100 (CET)
From: Daniel Stenberg <daniel@...x.se>
To: curl security announcements -- curl users <curl-users@...ts.haxx.se>,  curl-announce@...ts.haxx.se, libcurl hacking <curl-library@...ts.haxx.se>,  oss-security@...ts.openwall.com
Subject: [SECURITY ADVISORIES] curl 8.24.0
Content-Type: text/plain; charset=utf-8

Hello,

I would like to inform you all about nineteen new vulnerabilities that have 
been fixed in the latest curl release - 8.24.0. Five are severity MEDIUM, the 
remaining fourteen issues are all severity LOW.

I only list the CVE Ids and their titles in this mail; all further details 
about these vulnerabilities can be found on https://curl.se/docs/security.html

CVE-2026-125700: borrowed header list duphandle UAF
CVE-2026-125701: HTTP/2 proxy CONNECT leaks auth to HTTP/3 origin
CVE-2026-124335: schannel refcount UAF
CVE-2026-124334: SCP upload failure ignored
CVE-2026-124333: pinning bypass with TLS early data
CVE-2026-124332: Schannel user-specified TLS 1.3 is ignored in old Windows
CVE-2026-115529: Schannel TLS auto client session resumption
CVE-2026-115528: wolfSSL TLS connect without cert
CVE-2026-111951: curl -OJ truncate without filename
CVE-2026-111954: upload reader failed redirect UAF
CVE-2026-111953: GnuTLS SecTrust OCSP staple bypass
CVE-2026-111952: OpenSSL provider use-after-free again
CVE-2026-111484: OpenSSL with SecTrust accepts bad OCSP staples
CVE-2026-111950: TLS session cache diff scheme reuse
CVE-2026-111878: OpenSSL provider UAF on TLS shutdown
CVE-2026-111483: GnuTLS accepts non-successful OCSP staples
CVE-2026-111482: libssh2 known hosts prefix match
CVE-2026-111481: server-set cookie still aborts cookie jar load
CVE-2026-111480: pause UAF from within callback

-- 

  / daniel.haxx.se || https://rock-solid.curl.dev
