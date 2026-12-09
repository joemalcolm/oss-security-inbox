X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/22
Message-Id: <E1xbNOi-00000005TUA-1Msi@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:32:16 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 547 v1 - Linux: guest can trigger DoS via xen-netback
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

                    Xen Security Advisory XSA-547

             Linux: guest can trigger DoS via xen-netback

ISSUE DESCRIPTION
=================

For efficiency the PV-network protocols allows the frontend to setup
a hash cache for selecting the queue a package should be put on. For
setting up the hash cache the guest needs to provide a control ring.
When the frontend disconnects, the hash cache is destroyed, but the
configuration parameters of it are not cleared.

If the guest reconnects without control-ring, but with multiple queues,
the xen-netback driver will try to use the hash cache again, as its
configuration hasn't been cleared. This triggers a BUG(), as the
cache is not present.

The CNA covering Linux has declined to assign a CVE at this juncture.

IMPACT
======

A malicious guest can cause a xen-netback driver creash, resulting in
a host Denial-of-Service (DoS).

VULNERABLE SYSTEMS
==================

Systems running Linux 4.7 or newer using the Linux kernel's xen-netback
driver as the network backend for guests are vulnerable.

Systems running Linux 4.6 or older are not vulnerable. Systems not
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

xsa547-linux.patch     Linux

$ sha256sum xsa547*
8c0cdd17cadbf95f4d81f87accc10fd91e0cd5274b6489974a4178e3488861da  xsa547-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrFQMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ1d8IAIWppo3tUAa9FSdJ60h8zoMn6Sc/4CPOZYo361s2
b1JtE95tw8SRSn4VEIqZF/dveMAwMBJN4yKhEKFmra/wIxgznqBWIiouvXU5ebjW
Dsz8sJ8cJPJZoVQ1FiYK6kJ+6XSqseOk4EfGeVoFOnHsBGdSGHRUYwRLcKTyXBaj
NSG/aWLrCH0zBG7kHhf4OiOKziQ3b7YFfbfC8XOiI5SvjAqShgCYzCVwO49tFjsm
7HvShcRQJOnxPSFevzJ8mhKYploniZiZmZA7eMlR/d2fG6dC66KP+DdC0rWBnCZ4
cIeRnay5klfk0dOwL5YpxNp9xkvV8xpKI9qhvWxQaSDBl6I=
=s2/W
-----END PGP SIGNATURE-----

Download attachment "xsa547-linux.patch" of type "application/octet-stream" (3630 bytes)
