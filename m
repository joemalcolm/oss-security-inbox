X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/12/4
Message-ID: <CAAHN_R39OvyM1kL482BP8V5ESHc8D-fo+PPw5O5JaFor-EuLwQ@mail.gmail.com>
Date: Fri, 11 Dec 2026 22:57:02 -0500
From: Siddhesh Poyarekar <siddhesh.poyarekar@...il.com>
To: oss-security@...ts.openwall.com
Subject: The GNU C Library security advisories update for 2026-12-11
Content-Type: text/plain; charset=utf-8

The following security advisories have been published:

GLIBC-SA-2026-0037:
===================
Potential buffer overread with crafted DNS response and RES_NOAAAA

An application processing a crafted response from a compromised DNS
server with RES_NOAAAA set in the GNU C Library versions 2.36 or later
may potentially crash due to a read beyond buffer bounds.

The __res_noaaaa internal function assumes a well formed DNS response
and when it does not receive one, it fails to set its input `result`
length variable, leaving it uninitialized.  Subsequently, result
processing internal routines may assume an incorrect response buffer
length due to that variable being either uninitialized or stale and
potentially read beyond the response buffer.  Information from these
reads is not user-available, so the worst case impact is an application
crash.

CVE-Id: CVE-2026-148716
Public-Date: 2026-12-09
Vulnerable-Commit: f282cdbe7f436c75864e5640a409a10485e9abb2 (2.36)
Reported-By: Ekalabya Ghosh
CVSS: CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L - 3.1


Notes:
======

Published advisories are available directly in the project git repository:
https://sourceware.org/git/?p=glibc.git;a=tree;f=advisories;hb=HEAD
