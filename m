X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/12
Message-ID: <axmJKWievMkWCPks@v4bel>
Date: Thu, 10 Dec 2026 02:00:25 +0900
From: Hyunwoo Kim <imv4bel@...il.com>
To: oss-security@...ts.openwall.com
Cc: imv4bel@...il.com
Subject: Use-After-Rebirth: A Past-Life LPE Bug Class in TCP/IP
Content-Type: text/plain; charset=utf-8

Hi,

The embargo agreed with the linux-distros@...openwall.org
maintainers has expired, so I am posting this report.

Use-After-Rebirth is a class of vulnerabilities in the Linux
kernel's TCP/IP stack that arise when a socket is reused after a
change in role or address family. This report covers
CVE-2026-143204 and CVE-2026-143466.

These vulnerabilities can be triggered without a user namespace
and can be exploited for local privilege escalation on Linux
servers and container escape. CVE-2026-143204 also enabled root
access from the untrusted_app domain on a Samsung Galaxy S26 Ultra
running One UI 9.5 beta.

CVE-2026-143204 concerns TCP socket reuse between listener and
connected roles. The listen() + shutdown() + connect() and
connect() + connect(AF_UNSPEC) + listen() transitions can lead to
multiple memory safety bugs. The public Ubuntu PoC exploits one
such bug, a use-after-free in the out of order queue. Upstream
commit 8cc3aef0cb19 records the socket state when it is unhashed
and blocks these transitions.

CVE-2026-143466 involves IPV6_ADDRFORM converting an IPv6 socket
to IPv4. If the socket is later reused as a listener, a child
inherits a pointer to the parent's old IPv6 state. The child
accesses that state after the parent is freed, causing a
use-after-free. Upstream commit 31c5ea8a3296 removes the
IPV6_ADDRFORM conversion.

Both fixes change UAPI behavior. Applications that rely on these
transitions or on IPV6_ADDRFORM conversion must be rewritten.

For detailed technical information and subsequent updates, please see:
https://github.com/V4bel/UAR


Best regards,
Hyunwoo Kim
