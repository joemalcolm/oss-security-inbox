X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/7
Message-ID: <be1b45a8-cc51-4462-b91c-bd2bcbc113d4@gmail.com>
Date: Thu, 10 Dec 2026 08:27:52 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-058] OpenStack Mistral: Mistral X-Target headers allow cross-tenant resource access (CVE-2026-144709)
Content-Type: text/plain; charset=utf-8

==========================================================================
OSSA-2026-058: Mistral X-Target headers allow cross-tenant resource access
==========================================================================

:Date: December 10, 2026
:CVE: CVE-2026-144709


Affects
~~~~~~~
- Mistral: >=3.0.0 <21.0.1, ==22.0.0, ==23.0.0


Description
~~~~~~~~~~~
Yuliang Xiao, an independent researcher, reported a vulnerability in
Mistral's request context handling. By sending X-Target-* headers with an
arbitrary project ID, any authenticated user may read, create, update or
delete another project's workflows, executions, action executions, cron
triggers and environments. Only deployments with [pecan] auth_enable=True
and no edge proxy stripping X-Target-* headers are affected.



Patches
~~~~~~~
- https://review.opendev.org/1020060 (2025.2/flamingo)
- https://review.opendev.org/1020057 (2026.1/gazpacho)
- https://review.opendev.org/1020047 (2026.2/hibiscus)
- https://review.opendev.org/1020035 (2027.1/indri (development))


Credits
~~~~~~~
- Yuliang Xiao (CVE-2026-144709)


References
~~~~~~~~~~
- https://launchpad.net/bugs/2168954
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-144709


Notes
~~~~~
- The fixes are merged as a series with a related hardening of the trust
   handed to target cloud actions; all of these are proposed under the
   same bug report.
- The mistral-extra plugin is not affected by this vulnerability itself,
   but it relies on the faulty code in Mistral. Companion patches that
   adapt its OpenStack actions to the fixed Mistral code are proposed for
   master (https://review.opendev.org/1020037 and
   https://review.opendev.org/1020038) and for the maintained stable
   branches (https://review.opendev.org/1020051 and
   https://review.opendev.org/1020052 for 2026.2,
   https://review.opendev.org/1020053 and
   https://review.opendev.org/1020054 for 2026.1, and
   https://review.opendev.org/1020055 and
   https://review.opendev.org/1020056 for 2025.2). Deployments running
   the mistral-extra plugin should apply these alongside the fixes listed
   above.

--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
