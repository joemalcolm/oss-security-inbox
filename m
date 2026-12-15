X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/13
Message-Id: <E1xdRG1-0000000CidA-3XAl@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:49 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 540 v2 (CVE-2026-142560) - x86: use-after-free of grant table v2 status frames
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-142560 / XSA-540
                              version 2

          x86: use-after-free of grant table v2 status frames

UPDATES IN VERSION 2
====================

Fix typo in backport commit message.

Public release.

ISSUE DESCRIPTION
=================

Grant tables come in two versions, and domains are permitted to freely
change between them (subject to certain constraints).  For domains to use
the facility, both the "normal" shared pages (applicable to v1 and v2) and
the "status" pages (applicable to v2 only) need to be mapped by the domain
into its address space.

When transitioning from v2 to v1, it's possible for domains to keep access
to the status pages after those are freed.  HVM/PVH domains can keep the
pages mapped in the p2m, while PV domains can keep stale TLB entries
pointing to them.

Additionally, HVM/PVH domains can trigger a BUG_ON() during the transition
from v2 -> v1.

IMPACT
======

A guest can retain access to memory it no longer owns.  This can lead to
privilege escalation, Denial of Service (DoS) affecting the entire host,
and information leaks.

VULNERABLE SYSTEMS
==================

Xen versions 4.11 and newer are vulnerable.  Older versions are vulnerable
if they contain the XSA-255 fixes, which upstream were backported to the
4.6 to 4.10 stable branches.  Further attempts to fix the issue afterwards,
XSA-379 and XSA-387, didn't fully fix it either.

Only x86 systems are vulnerable.  Arm systems are not vulnerable as grant
table v2 is not security supported there (see XSA-268).

MITIGATION
==========

Not allowing the usage of grant table v2 will mitigate the issue.  This
will break any domains which require v2 functionality.

This can be applied host-wide from the Xen command line using
gnttab=max-ver:1 or on a per-guest basis using max_grant_version=1 in the
xl.cfg domain configuration file.

CREDITS
=======

This issue was discovered by an automated scan run by AMD.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa540.patch           xen-unstable - Xen 4.22.x
xsa540-4.21.patch      Xen 4.21.x - Xen 4.17.x

$ sha256sum xsa540*
5867c72c44a046e1f6330ce965eb509c4ac7d2664ec532eaf8f813a4ba436057  xsa540.patch
0e3b2a43e961adfd992934bd32a805fbce8531252b7b24048a294288a864caa4  xsa540-4.21.patch
$

DEPLOYMENT DURING EMBARGO
=========================

Deployment of the patches and/or mitigations described above (or
others which are substantially similar) is permitted during the
embargo, even on public-facing systems with untrusted guest users and
administrators.

But: Distribution of updated software is prohibited (except to other
members of the predisclosure list).

Predisclosure list members who wish to deploy significantly different
patches and/or mitigations, please contact the Xen Project Security
Team.

(Note: this during-embargo deployment notice is retained in
post-embargo publicly released Xen Project advisories, even though it
is then no longer applicable.  This is to enable the community to have
oversight of the Xen Project Security Team's decisionmaking.)

For more information about permissible uses of embargoed information,
consult the Xen Project community's agreed Security Policy:
  http://www.xenproject.org/security-policy.html
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGsMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZJPIIAMonpGwujQfc4PmbkF51xSfhDbuFqEWKQlb4I2M2
GVEtUtmcQRupSNbMa4e8boGoQ90eX6IiXxFwiVajcG065Yc2GNCCjKWuosY86cuy
TpCWthwnjVZIH+gGOxB3QHLrub7EcpVmEX0tL8KhDQhtMCEA1UPMdxNv2f/upTj/
BnJld0z/XKb1V2ugGvIvRGs/EYiAnlkQtFQ21KvVefcDB5apxMnoF9IShjbBdPb4
GDb8XmJyz9Xn1b56lASNeKsqL8A6amnxqnX1rEf0zTjIY3YMtmCunhS++wqJaV1g
1xul4ujkQ7Co7gWg4e8KJKpqPphsKvahP3aAiPUOqW8dorQ=
=yeyD
-----END PGP SIGNATURE-----

Download attachment "xsa540.patch" of type "application/octet-stream" (9180 bytes)

Download attachment "xsa540-4.21.patch" of type "application/octet-stream" (9641 bytes)
