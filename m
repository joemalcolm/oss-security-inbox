X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/18/3
Message-ID: <20261218185231.GI700221288054524@igalia.com>
Date: Fri, 18 Dec 2026 18:52:31 +0100
From: Adrian Perez de Castro <aperez@...lia.com>
To: webkit-gtk@...ts.webkit.org, webkit-wpe@...ts.webkit.org
Cc: security@...kit.org, oss-security@...ts.openwall.com
Subject: WebKitGTK and WPE WebKit Security Advisory WSA-2026-0008
Content-Type: text/plain; charset=utf-8

------------------------------------------------------------------------
WebKitGTK and WPE WebKit Security Advisory                 WSA-2026-0008
------------------------------------------------------------------------

Date reported           : December 18, 2026
Advisory ID             : WSA-2026-0008
WebKitGTK Advisory URL  : https://webkitgtk.org/security/WSA-2026-0008.html
WPE WebKit Advisory URL : https://wpewebkit.org/security/WSA-2026-0008.html
CVE identifiers         : CVE-2026-112697, CVE-2026-112702,
                          CVE-2026-113949, CVE-2026-132500,
                          CVE-2026-135055, CVE-2026-146739,
                          CVE-2026-154236.

Several vulnerabilities were discovered in WebKitGTK and WPE WebKit.

CVE-2026-112697
    Versions affected: WebKitGTK and WPE WebKit before 2.54.3.
    Credit to OpenAI Codex Security - Amy Burnett, 은태 장.
    Impact: Processing maliciously crafted web content may lead to
    arbitrary code execution. Description: A use-after-free issue was
    addressed with improved memory management.
    WebKit Bugzilla: 322916

CVE-2026-112702
    Versions affected: WebKitGTK and WPE WebKit before 2.54.4.
    Credit to Michael Townley, kaffeindecaf, Tristan Madani (Talence Security),
    Mooth.ai, Sridhar P, an anonymous researcher.
    Impact: Processing maliciously crafted web content may lead to an
    unexpected process termination. Description: A type confusion issue
    was addressed with improved checks.
    WebKit Bugzilla: 323098

CVE-2026-113949
    Versions affected: WebKitGTK and WPE WebKit before 2.54.4.
    Credit to an anonymous researcher.
    Impact: Processing maliciously crafted web content may lead to
    memory corruption. Description: A type confusion issue was addressed
    with improved state management.
    WebKit Bugzilla: 323097

CVE-2026-132500
    Versions affected: WebKitGTK and WPE WebKit before 2.54.4.
    Credit to Kaixuan Li.
    Impact: Processing maliciously crafted web content may lead to
    memory corruption. Description: A use-after-free issue was addressed
    with improved memory management.
    WebKit Bugzilla: 324848

CVE-2026-135055
    Versions affected: WebKitGTK and WPE WebKit before 2.54.3.
    Credit to Mindaugas, UnfactorLabs.
    A flaw was found in the GLib DMA-BUF path of WebKitGTK and WPE. The
    UIProcess trusted fds.size() as the DMA-BUF plane count when
    handling AcceleratedBackingStore::DidCreateDMABufBuffer and copied
    offsets and strides without verifying that those vectors had the
    same length. A compromised WebProcess can send mismatched vector
    lengths, causing an out-of-bounds read in the privileged UIProcess.
    This can disclose UIProcess memory and crash the UIProcess, and may
    be used as part of a Web Content sandbox-escape chain.
    WebKit Bugzilla: 329646

CVE-2026-146739
    Versions affected: WebKitGTK and WPE WebKit before 2.54.4.
    Credit to _uqicu.
    A flaw was found in WebKitGTK. Dragging and dropping 'javascript:'
    URIs onto a target page causes the script to execute within the
    security context of the destination origin. Processing maliciously
    crafted web content may lead to arbitrary JavaScript execution
    across origins.
    WebKit Bugzilla: 332955

CVE-2026-154236
    Versions affected: WebKitGTK and WPE WebKit before 2.54.4.
    Credit to Mohamed Atef Sarhan.
    A flaw was found in WebKitGTK. Opening local 'file:' documents or
    cross-origin 'blob:' popups can cause credentialed cross-site
    requests to improperly include protected cookies, such as
    SameSite=Strict, SameSite=Lax and __Host- cookies, and allow third-
    party cookies to be stored despite blocking policies. Processing
    maliciously crafted web content may lead to Cross-Site Request
    Forgery (CSRF) or bypass of third-party cookie restrictions.
    WebKit Bugzilla: 323163

We recommend updating to the latest stable versions of WebKitGTK and WPE
WebKit. It is the best way to ensure that you are running safe versions
of WebKit. Please check our websites for information about the latest
stable releases.

Further information about WebKitGTK and WPE WebKit security advisories
can be found at: https://webkitgtk.org/security.html or
https://wpewebkit.org/security.

The WebKitGTK and WPE WebKit team,

Download attachment "signature.asc" of type "application/pgp-signature" (196 bytes)
