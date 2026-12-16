X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/8
Message-ID: <d48b674d-d831-4f4a-abbb-12288f33ef46@gmail.com>
Date: Wed, 16 Dec 2026 13:01:32 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-052] OpenStack keystonemiddleware: ReDoS in AppCred access_rules processing (CVE-2026-131922) Errata 2
Content-Type: text/plain; charset=utf-8

==========================================================================
OSSA-2026-052: keystonemiddleware ReDoS in AppCred access_rules processing
==========================================================================

:Date: November 17, 2026
:CVE: CVE-2026-131922


Affects
~~~~~~~
- Keystonemiddleware: <10.13.1, >=11.0.0 <12.1.1, >=13.0.0 <13.0.3


Description
~~~~~~~~~~~
Rock Xu reported a vulnerability in keystonemiddleware access rule path 
matching. By supplying a malicious regular expression when creating an 
application credential access_rules entry, an authenticated user may 
consume resources in the consuming process making a service 
unresponsive. All OpenStack service deployments may be affected.



Errata
~~~~~~
- **Errata 1:** MITRE assigned CVE-2026-131922 for this vulnerability on
   2026-11-18.

- **Errata 2:** The changes referenced in the original advisory were
   abandoned and replaced. During public review, Andriy Kurilin from 
Mirantis
   identified a second amplification vector. Adjacent wildcards such as
   '**' can cause polynomial backtracking, in addition to the unescaped
   regular expression metacharacters described in the original
   advisory. The team has published newer changes that resolve this
   new finding as well as the original flaw. Deployments that applied
   the original patches should switch to the Errata 2 patches. The VMT
   regrets publishing an advisory whose referenced changes were subsequently
   abandoned, and is strengthening its processes so that advisories
   are durable.



Patches
~~~~~~~
- **Original** https://review.opendev.org/1016061 (2025.1/epoxy 
(unmaintained))
- **Errata 2** https://review.opendev.org/1017150 (2025.1/epoxy 
(unmaintained))
- **Original** https://review.opendev.org/1016060 (2025.2/flamingo (stable))
- **Errata 2** https://review.opendev.org/1017121 (2025.2/flamingo (stable))
- **Original** https://review.opendev.org/1016059 (2026.1/gazpacho (stable))
- **Errata 2** https://review.opendev.org/1017120 (2026.1/gazpacho (stable))
- **Original** https://review.opendev.org/1016058 (2026.2/hibiscus (stable))
- **Errata 2** https://review.opendev.org/1016932 (2026.2/hibiscus (stable))
- **Original** https://review.opendev.org/1016057 (2027.1/indri 
(development))
- **Errata 2** https://review.opendev.org/1016292 (2027.1/indri 
(development))


Credits
~~~~~~~
- Rock Xu


References
~~~~~~~~~~
- https://launchpad.net/bugs/2167923
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-131922


Notes
~~~~~
- The unmaintained/2025.1 branch is not actively maintained and no
   longer receives new releases, but a patch is being provided as a
   convenience.


OSSA History
~~~~~~~~~~~~
- 2026-12-16 - Errata 2
- 2026-11-18 - Errata 1
- 2026-11-17 - Original Version


--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
