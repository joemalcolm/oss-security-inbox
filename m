X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/14
Message-ID: <6a29edc1-8a63-440d-84dd-f9c7e02837c5@gmail.com>
Date: Thu, 3 Dec 2026 09:53:17 -0500
From: Brian Rosmaita <rosmaita.fossdev@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-055] Nova: Unauthorized volume access after failed rebuild of volume backed instance (CVE-2026-132810)
Content-Type: text/plain; charset=utf-8

====================================================================
OSSA-2026-055: Nova: Unauthorized volume access after failed rebuild
of volume backed instance
====================================================================

:Date: December 03, 2026
:CVE: CVE-2026-132810


Affects
~~~~~~~
- Nova: >=26.0.0 <32.2.2, >=33.0.0 <33.0.3, >=34.0.0 <34.0.1


Description
~~~~~~~~~~~
Jan Wasilewski from Atman reported a vulnerability in Nova
compute.  Unauthorized access to a volume can occur after a hard
reboot or start of a volume backed instance that underwent a
failure during the reimaging phase of an instance rebuild.  In
such a case the volume connection_info from the instance may refer
to a device that has been reused by the compute host in the
interim, leading to the instance attaching to another project's
volume.  This can happen for the instance's boot volume or for its
data volumes.

A failure that triggers this condition may be forced by causing a
timeout to occur during volume reimaging by requesting an image
whose virtual size is much larger than its Glance-reported size.
This can be done accidentally or intentionally by any authorized
user who has permission to create and rebuild a server.

Only deployments with iSCSI or FC volumes are affected.



Patches
~~~~~~~
- https://review.opendev.org/1018831 (2025.2/flamingo)
- https://review.opendev.org/1018830 (2026.1/gazpacho)
- https://review.opendev.org/1018829 (2026.2/hibiscus)
- https://review.opendev.org/1018828 (2027.1/indri (development))


Credits
~~~~~~~
- Jan Wasilewski from Atman


References
~~~~~~~~~~
- https://launchpad.net/bugs/2170617
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-132810


Notes
~~~~~
- Support for volume backed server rebuild was introduced in the Compute
   API microversion 2.93 (OpenStack Zed release, Nova 26.0.0).


Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (237 bytes)
