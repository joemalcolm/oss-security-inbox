X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/14
Message-Id: <E1xdRXu-0000000D7Yg-40no@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:22:18 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 541 v3 (CVE-2026-142562) - Arm: incorrect unmap of grants
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-142562 / XSA-541
                              version 3

                    Arm: incorrect unmap of grants

UPDATES IN VERSION 3
====================

Add a missing credit.

ISSUE DESCRIPTION
=================

On Arm, Xen does not check that the address given to
GNTTABOP_unmap_grant_ref is where the grant is mapped.  This allows a
domain to keep a granted page mapped in its second stage translation
after the grant has been released.

No reference to the page is held for such a left-over mapping, so the
page can be freed and re-used while the domain still has access to it.

IMPACT
======

A domain can retain access to memory it's no longer supposed to access.
This can lead to privilege escalation, Denial of Service (DoS) affecting
the entire host, and information leaks.

VULNERABLE SYSTEMS
==================

All Xen versions from 4.3 onwards are vulnerable.  Xen versions 4.2 and
earlier are not vulnerable.

Only Arm systems are vulnerable.  x86 systems are not vulnerable.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Michal Orzel of AMD.  It was also
independently discovered by Yasuaki Torimaru.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa541.patch           xen-unstable - Xen 4.18.x
xsa541-4.17.patch      Xen 4.17.x

$ sha256sum xsa541*
ae5b917a17fd9f5cf06858c4e7895c4eda408a870defc65b4f9300af0476b71c  xsa541.patch
0e0be48254b45264eb74e7722ce46413466e9724a55b4c98fb3ebb84498da440  xsa541-4.17.patch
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshMPEMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZXeoIALjiswksX8MDDEqiRMoAvZRFhj7Mx1vKxJyKkeTk
Eps9FxxtDfmUMDD70gQo7JvjDiJYSsuz3mvDLfA014cwSHSwIu0V7xexNhcsSjWP
cedqkffmLZxtlseKRzfEBPd2/jOWxYBhsKln/ZP9OZtmoG1zaG/18z21E1DjGLIx
UxbtMfCi0pBgcHtvSCcFl4OH7U+W9O4MGlIrSFFy7LfRjH2o8QXHY6nxizNq6vlP
cijtu09xbOenzZVXlPqG7QAaGrDb9WRjEWb89Sh5kwkNCqZpetccNXIwc01dJMyU
RfmUSbTNuQ/12zHuWcenrOH0pD7PWvTAwtbUHLvF0GXjiw8=
=uTkD
-----END PGP SIGNATURE-----

Download attachment "xsa541.patch" of type "application/octet-stream" (2767 bytes)

Download attachment "xsa541-4.17.patch" of type "application/octet-stream" (2760 bytes)
