X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/9
Message-Id: <E1xdRFm-0000000CiN3-2Py7@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:34 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 536 v2 (CVE-2026-119784) - init-dom0less: Xenstore entries written with wrong permissions
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-119784 / XSA-536
                              version 2

    init-dom0less: Xenstore entries written with wrong permissions

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

The init-dom0less helper is used to write Xenstore entries related to
domUs which have been started via the dom0less feature at system boot
directly by the hypervisor.

The Xenstore entries beneath the /local/domain path are all written
with the respective domain as the owner, resulting in those entries
being writable by the domUs owning them.  When a domain is created via
Xen tools, those entries will partially be owned by dom0, in order to
avoid the domUs being able to modify them.

The wrong permissions enable the domUs to modify entries which the Xen
tools rely on to be correct, e.g. the /local/domain/<domid>/name entry,
which is used by Xen tools to translate a domain name into a domid.

IMPACT
======

A domU started via the dom0less feature is able to make other domains
unmanageable via normal administration commands, or to gain access to
resources (e.g. disks) of other domains.

VULNERABLE SYSTEMS
==================

All Xen systems with version 4.17 or newer using the dom0less feature
to start domains are vulnerable.  Systems with Xen 4.16 or older are
not vulnerable.

Only Arm systems are vulnerable, as the dom0less feature is available
on Arm only.  x86 systems are not vulnerable.

MITIGATION
==========

There is no mitigation available.

CREDITS
=======

This issue was discovered by Roger Pau Monné of AMD.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa536.patch           xen-unstable - Xen 4.17

$ sha256sum xsa536*
a438cd86463a95308891602856bae07f0b1cd84deae441c9ade3296beefe1817  xsa536.patch
$

DEPLOYMENT DURING EMBARGO
=========================

Deployment of patches or mitigations is NOT permitted (except where
all the affected systems and VMs are administered and used only by
organisations which are members of the Xen Project Security Issues
Predisclosure List).  Specifically, deployment on public cloud systems
is NOT permitted.

This is because the patch is causing a guest visible change.

Deployment is permitted only AFTER the embargo ends.


(Note: this during-embargo deployment notice is retained in
post-embargo publicly released Xen Project advisories, even though it
is then no longer applicable.  This is to enable the community to have
oversight of the Xen Project Security Team's decisionmaking.)

For more information about permissible uses of embargoed information,
consult the Xen Project community's agreed Security Policy:
  http://www.xenproject.org/security-policy.html
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGkMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ7ggH/1Ap598yO5D4EKstg/lv5Y+NAq+BUIsoJ8kd/sLv
BBr9x5QLC67K8SRimhtBIjqo309U/mIbmiOuDtMR+c2uQqKNb4oxYv+jbnZo9DQZ
KjtSNiN10W3x8KLn0gHd8FBpTmCi8ieSw7Axq8WJ3cLaPgg5kTPJg9G6emsMQRVs
v48cYbPBaIkVgWO+q3H4RzzYlKlHrHudS6OO2ADXBxijiCUbQwJ3CvJUQdAIQcbj
/VAORPBoEUpf8xftTTXqhI/G8JAvqej51ZPC80GddOF+0mfj10K0HiaXnd8Xh1af
+eP+yDG1jT9qK8aosy26B+eYOb4aMIn3crYIlJjDbvJE9A0=
=ensH
-----END PGP SIGNATURE-----

Download attachment "xsa536.patch" of type "application/octet-stream" (6662 bytes)
