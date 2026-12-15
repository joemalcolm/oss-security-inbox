X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/12
Message-Id: <E1xdRFx-0000000CiXc-2hTd@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:45 +0000
From: Xen.org security team <security@....org>
To: xen-announce@...ts.xen.org, xen-devel@...ts.xen.org, xen-users@...ts.xen.org, oss-security@...ts.openwall.com
CC: Xen.org security team <security-team-members@....org>
Subject: Xen Security Advisory 539 v2 (CVE-2026-119788) - libxl: OoB write in libxl__ms_vm_genid_set()
Content-Type: text/plain; charset=utf-8

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-119788 / XSA-539
                              version 2

             libxl: OoB write in libxl__ms_vm_genid_set()

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

The VM Generation ID lives at a fixed position in guest memory chosen by
hvmloader, but the HVM_PARAM which hvmloader uses to communicates the
location to the toolstack is generally writable by the guest kernel.

When libxl comes to update the Generation ID, it maps only a single page
of guest RAM, without checking whether the ID crosses a page boundary.

IMPACT
======

A malicious guest kernel can cause libxl to write up to 15 bytes
out-of-bounds.  libxl typically runs as a root process in dom0.

VULNERABLE SYSTEMS
==================

Xen version 4.5 and onward are vulnerable.  Xen versions 4.4 and older
are not vulnerable.

Only guests configured with VM Generation IDs can leverage the
vulnerability.  Libxl limits this to x86 HVM guests only.

For the xl toolstack, `ms_vm_genid="generate"` must be specified in
guest configuration file to enable VM Generation ID support.  Guests
without this configuration cannot leverage the vulnerability.

MITIGATION
==========

There are no mitigations.

CREDITS
=======

This issue was discovered by 0 <1350430676@...com>.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa539.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa539*
b40bd78e77c7638b6698255462be00ad21057a98061e7fc74baa1cef7230936a  xsa539.patch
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGoMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZpLoH/jko+Lk94YkqVagu1zMe941azPxRVbuMZePdlSlh
HK+u/GP9y8JWEkmlYHP5k1mQN7jt6XUMsxxEeppG85M55dOR6OKVAzrnpA0mKv9i
VOhLT5+5c+Mon+pAR/0dDthk+72bZR3PDIZU+KP78JwCUdzs+2GzmsvXA0tt5TJ2
GA7edC0vYvWQ+5hHCkwVutTFfsGb35ovxKI6IizylUMf11Hr1qpy63MZQjQIZj+t
zPt9DaP6b0XECy42waxb0TaEgdcpmFXb13cHm5p7khAP913JnI3uE1ZaQMV2BRDz
s9J2FTF4QSkEQcinst5LR7u1jj6sWRMRM3jriDL115DteVM=
=mG6L
-----END PGP SIGNATURE-----

Download attachment "xsa539.patch" of type "application/octet-stream" (1981 bytes)
