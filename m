X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/19/2
Message-ID: <03d0e36d4c792aba94cf973eada6bfaa@cpansec.org>
Date: Fri, 18 Dec 2026 20:25:14 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-92292: Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection into the proxy CONNECT request via the host name in make_socket
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-92292                                       CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-92292

   Distribution:  Net-SSLeay
       Versions:  before 2.00
       MetaCPAN:  https://metacpan.org/dist/Net-SSLeay
       VCS Repo:  https://github.com/radiator-software/p5-net-ssleay


Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection
into the proxy CONNECT request via the host name in make_socket

Description
-----------
Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection
into the proxy CONNECT request via the host name in make_socket.

When a proxy is configured with $Net::SSLeay::proxyhost, make_socket
interpolates the host name into the CONNECT request line without
rejecting carriage return or line feed characters.

An attacker who controls the host name can make the proxy connect to
arbitrary hosts and ports and send arbitrary data to them.

Problem types
-------------
- CWE-93 Improper Neutralization of CRLF Sequences ('CRLF Injection')

Solutions
---------
Upgrade to Net-SSLeay 2.00 or later.

References
----------
https://metacpan.org/release/CHRISN/Net-SSLeay-1.96/source/lib/Net/SSLeay/Handle.pm#L217-240
https://github.com/radiator-software/p5-net-ssleay/commit/5f0493a3cbb0f37af5a9a47403b18d061661d7c4.patch
https://github.com/radiator-software/p5-net-ssleay/commit/5d8ff3ea379816e86f2cd8995cf6401473aed50f.patch
https://metacpan.org/release/CHRISN/Net-SSLeay-2.00/changes

Timeline
--------
- 2026-12-17: Version 1.97_03 released with partial fix.
- 2026-12-18: Version 2.00 released with complete fix.

Credits
-------
Michal Josef Spacek, finder

