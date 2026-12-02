X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/02/13
Message-ID: <918befec-b6d1-497b-a2f5-007003efc953@jvf.cc>
Date: Wed, 2 Dec 2026 15:25:48 -0800
From: Jay Faulkner <jay@....cc>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-054] Ironic: autodetect deploy interface and skip first cleaning (CVE-2026-74250)
Content-Type: text/plain; charset=utf-8

=======================================================================
OSSA-2026-054: Ironic autodetect deploy interface can skip 1st cleaning
=======================================================================

:Date: December 02, 2026
:CVE: CVE-2026-74250


Affects
~~~~~~~
- Ironic: >=35.0.0 <35.2.1, >=36.0.0 <39.0.0


Description
~~~~~~~~~~~
Jed Preist reported an issue in Ironic's autodetect deploy_interface. A 
step-based workflow, such as cleaning, may silently be skipped when it 
is attempted before a successful deployment.

Deployments that moved existing ACTIVE nodes to the autodetect deploy 
interface are the most likely to be impacted by this issue, since the 
next step-based workflow typically run -- automated cleaning -- would be 
skipped.



Patches
~~~~~~~
- https://review.opendev.org/1014083 (2026.1/gazpacho)
- https://review.opendev.org/1000074 (2026.2/hibiscus)
- https://review.opendev.org/1018684 (Bugfix/37.0)
- https://review.opendev.org/1002838 (Bugfix/38.0)


Credits
~~~~~~~
- Jed Preist from StackHPC (CVE-2026-74250)


References
~~~~~~~~~~
- https://launchpad.net/bugs/2163017
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-74250


Notes
~~~~~
- Patches for bugfix/37.0 and bugfix/38.0 are provided as a courtesy.
   New releases will not be cut for these branches.
- Patches are not needed for 2027.1/indri as the fix was merged before
   development opened on that branch.

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (496 bytes)
