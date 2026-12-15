X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/7
Message-Id: <E1xdRFc-0000000CiBV-0tnT@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:24 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 533 v2 (CVE-2026-119785) - Xenstore-stubdom: UB in xen-9pfsd can break live update
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-119785 / XSA-533
                              version 2

        Xenstore-stubdom: UB in xen-9pfsd can break live update

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

Xenstore-stubdom uses xen-9pfsd as a file backend during live update.
For writing data, xen-9pfsd is using memcpy() to copy the data to be
written with potentially overlapping source and destination areas.  This
is undefined behavior for memcpy().

IMPACT
======

Depending on the used libc implementation, either a crash of Xenstore
or clobbered Xenstore data might happen during a live update operation
of Xenstore-stubdom, causing a DoS of the host regarding further domain
administration actions.

VULNERABLE SYSTEMS
==================

Only systems running Xen 4.21 and newer are vulnerable.  Systems running
Xen 4.20 or older are not vulnerable.

Only systems running C xenstore as a stubdom are vulnerable.  Systems
running oxenstored or C xenstore as a daemon are not vulnerable.

MITIGATION
==========

Not doing a live update of Xenstore stubdom avoids the vulnerability.

Switching to C xenstore as daemon or oxenstored avoids the vulnerability.

CREDITS
=======

This issue was discovered by Teddy Astie of Vates.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa533.patch           xen-unstable, Xen 4.22, Xen 4.21

$ sha256sum xsa533*
6d0571493d3c8f53976d4fbd6b1db0fc0bf0f8d9f403e8967b2cdd945c896704  xsa533.patch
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGEMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZwVQH/16epEiuVVQq+pIsrkyBsm7c8N2Rh54rpwbXZGI3
pEG+5RXA2Wx6E4bqVX1ncky/Retyfu+FbGk8S5G4FDCYH/7QZwnEyo1QLy6I1Tb4
N5IxuTnZ9axCwoVA4XfiMdaZCqyMEVq17oCNU/9PBK8mmjZXdrJLgL+V/9sbBzd1
vDpz9ewSEvaaj7Nu7QysGQaiO7tMk3Yyd7JH7rl7V/7dKStWiRfDa9MokpQ7KS3P
O4D4/JSW9a8hFzkH63EQcM4RKApNr9YASSXTN+Vtp99ELw6pBhKagA4o2JFj5Sdf
JG40fT3/lIb0ElUqn8KimVvZ90W9vURYOmhud8uVHSUXYpM=
=an7N
-----END PGP SIGNATURE-----

Download attachment "xsa533.patch" of type "application/octet-stream" (2527 bytes)
