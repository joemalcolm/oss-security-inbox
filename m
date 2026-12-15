X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/8
Message-Id: <E1xdRFg-0000000CiGP-1C7z@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:28 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 534 v2 (CVE-2026-142561) - x86: XPTI protection incomplete
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-142561 / XSA-534
                              version 2

                    x86: XPTI protection incomplete

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

Xen Page Table Isolation (XPTI) was introduced to mitigate the Meltdown
vulnerability (XSA-254, CVE-2017-5754).  When XPTI is active 64-bit PV
guests run on minimal page tables, to prevent them from obtaining
information pertaining to other guests by way of speculation.  However,
the current logic fails to hide the map-cache holding transient mappings
of pages with varying ownership.

IMPACT
======

Xen guests may be able to infer the contents of arbitrary host memory,
including memory assigned to other guests.

VULNERABLE SYSTEMS
==================

Systems running all versions of Xen are affected.

Only Intel systems are vulnerable.  AMD systems as well as Arm ones are
not vulnerable.

Only systems with RAM above the 5 TiB (CONFIG_BIGMEM=y: 3.5 TiB) boundary
are affected.  Systems with no RAM above the 5 TiB (CONFIG_BIGMEM=y: 3.5
TiB) boundary are not affected.

Only 64-bit PV guests can leverage the vulnerability.  HVM, PVH, and
32-bit PV guests cannot leverage the vulnerability

MITIGATION
==========

Not running 64-bit PV guests will avoid the vulnerability.

Running 64-bit PV guests only in shim mode will also avoid the vulnerability.

CREDITS
=======

This issue was discovered by George Dunlap.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa534.patch           xen-unstable - Xen 4.21.x
xsa534-4.20.patch      Xen 4.20.x - Xen 4.17.x

$ sha256sum xsa534*
5800b5db207a916201766e3b75a5529bc4ee9c51b6fc92de37f28c06c141a649  xsa534.patch
24b15bcdbad0c382bc0436c20a3f47dcdb7ad0e42aa81512316fb251fde4f2ba  xsa534-4.20.patch
$

DEPLOYMENT DURING EMBARGO
=========================

Deployment of the patches described above (or others which are
substantially similar) is permitted during the embargo, even on public-
facing systems with untrusted guest users and administrators.

HOWEVER, deployment of the mitigation is NOT permitted (except where
all the affected systems and VMs are administered and used only by
organisations which are members of the Xen Project Security Issues
Predisclosure List).  Specifically, deployment on public cloud systems
is NOT permitted.

This is because running guests under the PV shim is a guest-visible
configuration change.

Deployment of this mitigation is permitted only AFTER the embargo ends.

AND: Distribution of updated software is prohibited (except to other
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGkMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ5+QIAIl0J8+2Um7vSsMNim/yAM3MGArk85e1l1MLZx8A
uzHcn8uhH7OlDfMMX/cgTPR9OY/CN3azqTz8sr3e/OuCdWvumzn1U/uXfQaFTcat
wiCi6E8a+c/Pb7xgKo5ETEdod3kecZuZkbQEbUgwr05tD3JbLRwJ+Za1QYsQGyqT
3d7AcZ6T2i0PblefK9PEfV8S9Hb26sp37pogm0iBTyBwQStv+8wgZbtwEMWMqcn7
3p6iLfAu6VH4gEks4eFdxWSR4/WVO0gLml8WjWWFAaGqpEF9DG254dI+cD7TJ8u3
MvFjxgcWka3UCLo4EWamBZD1cQiOajLDSmsDt/Nc+TcBwOU=
=vY5n
-----END PGP SIGNATURE-----

Download attachment "xsa534.patch" of type "application/octet-stream" (10024 bytes)

Download attachment "xsa534-4.20.patch" of type "application/octet-stream" (9979 bytes)
