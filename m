X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/19
Message-Id: <E1xbNOW-00000005SsM-18lX@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:32:04 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 544 v1 - Linux: frontends and backends can trigger UAF in each other
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

                    Xen Security Advisory XSA-544

      Linux: frontends and backends can trigger UAF in each other

ISSUE DESCRIPTION
=================

The fix of XSA-332 introduced delayed handling of events in order to
avoid continuous event handling in the kernel in case of event storms.

In case a frontend or a backend sets its connection state to "0", the
other side will normally react with removing the connected device.

In case an event has been delayed, handling it might access memory
which has been freed when the device was removed. Accesses include
writing to such memory, which might be in other use already.

Additionally the xen-blkback driver has a delayed handling of tearing
down some data, which might access the same memory area as the delayed
event handling, potentially causing the same problems.

The CNA covering Linux has declined to assign a CVE at this juncture.

IMPACT
======

The frontends and backends of the Linux kernel PV device drivers can
trigger a use after free (UAF) in each other, resulting in potential
crashes of the driver. This can cause Denial-of-Service either on the
guest side or on the host side.

Data leaks and privilege escalations cannot be ruled out.

VULNERABLE SYSTEMS
==================

All Linux systems (guest and host) with a kernel 5.10 or newer or with
the fix of XSA-332 are affected. Linux systems with a kernel 3.16 ...
5.9 and without the fix of XSA-332 are affected by the issue in the
xen-blkback driver only.

Linux systems with a kernel 3.15 or older are not affected. Linux
guests with a kernel 5.9 or older and without the fix of XSA-332 are
not affected.

MITIGATION
==========

There is no known mitigation.

RESOLUTION
==========

Applying the set of attached patches resolves this issue.

xsa544-linux-?.patch   Linux

$ sha256sum xsa544*
f9033bd6d93695b5e6c9413950898a06a18c8ab754502e740303f64d2ac7338c  xsa544-linux-1.patch
7b0ce616eab546775ac098ffe943766386582c61e34c4037efd180f74c719c5e  xsa544-linux-2.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was disclosed in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrEMMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZdboH/iCltfP4r164bHVYVShFBWCnc0lEiYxqdo3zZgRM
sPjBG+R0kOq4gfl48dQXCwDQE9bEHNIzhR86mEX12AEopCLaF5jznC40DLfJ9AS2
wDHrCwPSbOg73Iv7MtKugyphEC7rBdsNav9U0ufezqDatVkTlbZxYmlY6jlJs7/k
hZQ2rS0cjHItTwSVvGujbFmEz54S1vuzS1DY8mVB83TKYIasRX0+5VxtRHHobRh8
1jRg3gcWANlatldCCq0qxwlcxdfwadeQucNVNc/GHpluUDuZ0D5o1KpoZTZGBq2R
zc56qqcq3mqSR+4viDR4ujrCsyaMCvPY61/4tV1OFdbuBGY=
=sq/w
-----END PGP SIGNATURE-----

Download attachment "xsa544-linux-1.patch" of type "application/octet-stream" (1621 bytes)

Download attachment "xsa544-linux-2.patch" of type "application/octet-stream" (1759 bytes)
