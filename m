X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/20
Message-Id: <E1xbNOb-00000005T7v-1AQ4@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:32:09 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 545 v1 - Linux: pciback allows reads of unassigned PCI config space
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

                    Xen Security Advisory XSA-545

      Linux: pciback allows reads of unassigned PCI config space

ISSUE DESCRIPTION
=================

The Linux xen-pciback driver is used to do PCI passthrough to PV guests.
All accesses to a PCI-device's config space of the guest are routed
through xen-pciback, which should prohibit any accesses outside the
config space of the assigned PCI-devices.

The access parameters (size and offset into the config space) are
only partially validated and they are given as signed integers.
Especially the offset is tested only to have a valid alignment and the
PCI subsystem only allows offsets below the size of the config space.

For PCI domain 0 the offset is clamped via a bitwise AND to be in the
range 0..4095, but for other PCI domains a negative offset can result
in accesses to the config space of other PCI devices. As write accesses
are matched against known config offsets, only read accesses can result
in data leakage or device side effects.

The CNA covering Linux has declined to assign a CVE at this juncture.

IMPACT
======

An unprivileged guest which has an assigned PCI-device outside of PCI
domain 0 is able to read data from other device's PCI space, no matter
whether those are assigned to any guest or to dom0 only.

Leakage of sensitive data or side effects on other devices can't be
ruled out.

VULNERABLE SYSTEMS
==================

All systems running PV guests with passed through PCI-devices outside
of PCI domain 0 are affected.

Systems not using PCI passthrough to PV guests are not affected.
Systems passing through only PCI devices of PCI domain 0 are not
affected.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Yehyeong Lee of Hyundai Mobis.

RESOLUTION
==========

Applying the attached patch resolves this issue.

xsa545-linux.patch           Linux

$ sha256sum xsa545*
9ddcb3c5c3a74fca3a09d71c9261a890f5442884d871ad71f2d7e7f75ef5eac7  xsa545-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrFEMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ16sIAK/8z237O4KwM0j/ScA4GlIB9Xgsze/dJB7n/FW/
WnKExthY0jmzdaR9v6uQKJMPZQavwhDfPycAUvzbv/kl+N0yabOcr8NMQDzxaV31
YpinLXXl1lTk7OBs5hb04P01ZpKuNNUk+P8Zwu5bEJdTBaFK4GTChYhuAv/j8whL
bTD7P8y1Y/HlptMV5C2tysy2uDH5K6g68AD283NdBkQ7wYETC9zFmGA2FQ2yMmg0
rAhU7wr0lBqjyPpZfMuAusXiWYgluV3gRBfjPi27JFpHwgiaU7bz4voRqeuwlTw5
waABxMIHWxKfslT5K6UoV7CPTWgXkS+30Y0U2FNfsxOWVig=
=tdyN
-----END PGP SIGNATURE-----

Download attachment "xsa545-linux.patch" of type "application/octet-stream" (2224 bytes)
