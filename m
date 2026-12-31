X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/17
Message-ID: <179873286881.347098.1614670012516499582@subjective.work>
Date: Thu, 31 Dec 2026 16:01:08 -0000
From: Mohammed al-Ramadany <me@...jective.work>
To: oss-security@...ts.openwall.com
Subject: Qt 5.9 to 6.12.1: TLS certificate check can be bypassed for IPv6 addresses
Content-Type: text/plain; charset=utf-8

Hello,

when a Qt program connects to an IPv6 address, somebody on the network
path can pose as the server. Qt 5.9 to 6.12.1 are affected. There is no
fix yet, but a patch is attached.

All they need is a certificate for an IPv6 address of their own, with
that address in the CN. GlobalSign, DigiCert and SSL.com issue such
certificates, one of each is attached. Let's Encrypt does not, it leaves
the CN empty.

The name check of Qt 6.12.1 accepts all three for ::1 and every other
IPv6 address I tried. QUrl::toAce() turns any IPv6 address into an empty
string, so isMatchingHostname() in qsslsocket.cpp finds the two equal.

In a test with my own CA, Nextcloud's nextcloudcmd sent its user name and
password to such a server.

Qt has known since 24 December (INC-12875). There is no CVE number yet.

Found and tested by AI agents working for me.

Regards,
Mohammed

View attachment "qt_ipv6_certificate_fix.diff" of type "text/x-patch" (610 bytes)

Download attachment "globalsign.pem" of type "application/octet-stream" (2171 bytes)

Download attachment "digicert.pem" of type "application/octet-stream" (2228 bytes)

Download attachment "sslcom.pem" of type "application/octet-stream" (1814 bytes)
