X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/6
Message-ID: <2c8cf9bf-8f04-4de3-93af-239a0f757506@gmail.com>
Date: Thu, 10 Dec 2026 07:10:32 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-057] OpenStack Skyline: Skyline Prometheus query API leaks metrics across projects (CVE-2026-131921)
Content-Type: text/plain; charset=utf-8

=========================================================================
OSSA-2026-057: Skyline Prometheus query API leaks metrics across projects
=========================================================================

:Date: December 10, 2026
:CVE: CVE-2026-131921


Affects
~~~~~~~
- Skyline-apiserver: >=1.0.0 <7.0.1, ==8.0.0, ==9.0.0


Description
~~~~~~~~~~~
Daniel Gines from Estabilis reported a vulnerability in
skyline-apiserver's Prometheus query API. By rewriting the
project_id label inside a PromQL expression, any authenticated user
may read any series stored in the Prometheus server configured for
Skyline, including other projects' metrics and
platform/infrastructure metrics, resulting in cross-project
information disclosure. Only deployments where skyline-apiserver is
configured with a Prometheus endpoint are affected.



Patches
~~~~~~~
- https://review.opendev.org/1020034 (2025.2/flamingo)
- https://review.opendev.org/1020033 (2026.1/gazpacho)
- https://review.opendev.org/1020032 (2026.2/hibiscus)
- https://review.opendev.org/1020031 (2027.1/indri (development))


Credits
~~~~~~~
- Daniel Gines from Estabilis (CVE-2026-131921)


References
~~~~~~~~~~
- https://launchpad.net/bugs/2172655
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-131921

--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
