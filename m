X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/21
Message-Id: <E1xbNOe-00000005THJ-2i9z@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:32:12 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 546 v1 - Linux: possible memory corruption via multicast filter addresses
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

                    Xen Security Advisory XSA-546

   Linux: possible memory corruption via multicast filter addresses

ISSUE DESCRIPTION
=================

The Linux kernel xen-netback driver allows the frontend to add or
remove multicast addresses to a filter list.

Adding or removing entries to or from the list is not protected by a
lock, so in a configuration with multiple queues for one interface
concurrent add/remove multicast address entries can result in a
corrupted list.

The CNA covering Linux has declined to assign a CVE at this juncture.

IMPACT
======

A guest can cause crashes of the xen-netback driver, causing a
Denial-of-Service (DoS) of the host. Data leaks and privilege
escalations cannot be ruled out.

VULNERABLE SYSTEMS
==================

Systems running Linux 4.3 or newer using the Linux kernel's xen-netback
driver as the network backend for guests are vulnerable.

Systems running Linux 4.2 or older are not vulnerable. Systems not
using the Linux kernel's xen-netback driver are not vulnerable.

MITIGATION
==========

Using another network backend (e.g. the qemu based qnic backend) or a
per-guest network driver domain will prohibit the vulnerability.

Configuring the network interfaces of the guests to use only a single
queue will prohibit the vulnerability.

CREDITS
=======

This issue was discovered by Jiwoo Kim.

RESOLUTION
==========

Applying the attached patch resolves this issue.

xsa546-linux.patch     Linux

$ sha256sum xsa546*
003e6480f3c82992ee29b8cb075db6b7de899b4b922a9dec2727381459cdd8ea  xsa546-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrFMMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZGSAH+gM8R4COhUGFK19TDK7mwDOGb9NaMyeQ3dRfcsUh
XHUogYDSX+Y5M5U4sPna2I7Km5P698+szo2cDCgePK3kMhmD3rwECg+nRZg8ARDH
y5k8bnp7b5wUBGCswdl+qhxoYvn48JpNr9VVdRhW7E/KNU4GygkrFuGK/qYdEWwG
LCAd/aE2wVk5JKJtJWde2RNhtJGWYWD9zsXvNOao0YB04+FY5r5oQvhgZtIyJEPi
Fe4FVduAZbXAXrO1rEFxD91cwgg7M5iSo5K38KrrQXPLuLX3ZZ/bELwNAWU7k/0/
+1VWyysxVcmuxeGy1sYSpmZzw1WZYrWtyrFRrC4sc/8aBIs=
=0fPX
-----END PGP SIGNATURE-----

Download attachment "xsa546-linux.patch" of type "application/octet-stream" (4140 bytes)
