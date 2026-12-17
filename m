X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/9
Message-ID: <abd478e9-f577-46fe-80b9-8ed756d5186a@gmail.com>
Date: Thu, 17 Dec 2026 07:34:58 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-061] OpenStack Glance: Image ownership can be changed through the JSON-PATCH add operation (CVE-2026-145740)
Content-Type: text/plain; charset=utf-8

==================================================================================
OSSA-2026-061: Image ownership can be changed through the JSON-PATCH add 
operation
==================================================================================

:Date: December 17, 2026
:CVE: CVE-2026-145740


Affects
~~~~~~~
- Glance: >=11.0.0 <31.1.1, ==32.0.0, ==33.0.0


Description
~~~~~~~~~~~
Grzegorz Grasza from Red Hat reported a vulnerability in Glance's
image update API, later independently reported by Lucas Henry and
Ozgun Kultekin. The JSON-PATCH "add" operation does not enforce the
administrator-only restriction on changing an image's owner that
the "replace" operation enforces. A project member may therefore
transfer an image they own to another project, counting it against
that project's quota, or drop the owner entirely, leaving the image
outside all quotas and, with the default secure-RBAC policies,
invisible to non-administrative users. Only deployments using the
Glance v2 API are affected.



Patches
~~~~~~~
- https://review.opendev.org/1021209 (2025.2/flamingo)
- https://review.opendev.org/1021208 (2026.1/gazpacho)
- https://review.opendev.org/1021207 (2026.2/hibiscus)
- https://review.opendev.org/1021206 (2027.1/indri (development))


Credits
~~~~~~~
- Grzegorz Grasza from Red Hat
- Lucas Henry from OVHcloud
- Ozgun Kultekin from wakefield.co


References
~~~~~~~~~~
- https://bugs.launchpad.net/glance/+bug/2173517
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-145740


--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
