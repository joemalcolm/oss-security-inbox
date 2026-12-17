X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/8
Message-ID: <cded609b-7a14-4075-a48f-5f2cd205c519@gmail.com>
Date: Thu, 17 Dec 2026 07:33:52 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-060] OpenStack glance_store: glance_store single-tenant Swift SSRF leaks configured application credential (CVE-2026-144710)
Content-Type: text/plain; charset=utf-8

============================================================================================
OSSA-2026-060: glance_store single-tenant Swift SSRF leaks configured 
application credential
============================================================================================

:Date: December 17, 2026
:CVE: CVE-2026-144710


Affects
~~~~~~~
- Glance_store: >=5.4.0 <5.7.1, ==5.8.0


Description
~~~~~~~~~~~
Abhishek Kekane from Red Hat reported a vulnerability in
glance_store's single-tenant Swift store driver. By adding an image
location whose Swift URI points at a host they control, an
authenticated user may cause Glance to authenticate against the
attacker's endpoint using the configured Swift application
credential, resulting in disclosure of a persistent
service-account credential that can be reused to access Swift (and
any other APIs the credential authorizes) as the Glance service
account until it is rotated. Only deployments using the
single-tenant Swift store (swift_store_multi_tenant = False) with
application credentials configured, and where untrusted users can
add image locations, are affected.



Patches
~~~~~~~
- https://review.opendev.org/1021212 (2026.1/gazpacho)
- https://review.opendev.org/1021211 (2026.2/hibiscus)
- https://review.opendev.org/1021210 (2027.1/indri (development))


Credits
~~~~~~~
- Abhishek Kekane from Red Hat


References
~~~~~~~~~~
- https://bugs.launchpad.net/glance-store/+bug/2168796
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-144710


Notes
~~~~~
- Swift application-credential support was added in the 2026.1/gazpacho
   cycle; older series are not affected.


--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
