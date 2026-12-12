X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/12/6
Message-ID: <87pkv6ztpb.fsf@athena.silentflame.com>
Date: Sat, 12 Dec 2026 10:20:16 +0000
From: Sean Whitton <spwhitton@...hitton.name>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Cc: X3r0Day <xeroday.sec@...il.com>, Eli Zaretskii <eliz@....org>, Stefan Monnier <monnier@....umontreal.ca>
Subject: CVE-2026-149590: Arbitrary code execution vulnerability in Emacs
Content-Type: text/plain; charset=utf-8

X3r0Day discovered that Emacs in its default configuration
unconditionally executes Lisp code in VHDL project files.
An attacker could include such files in an innocuous tarball or Git
clone that otherwise has nothing to do with VHDL, and Emacs would
execute the Lisp.

This affects all versions of Emacs since the version 22.1, so
practically speaking, it affects all versions of Emacs in use.

The attached patch resolves the problem.  It will be part of the
upcoming Emacs 31.2 release.

-- 
Sean Whitton


View attachment "0001-vhdl-mode-Prompt-before-load-file-on-untrusted-conte.patch" of type "text/x-patch" (2980 bytes)
