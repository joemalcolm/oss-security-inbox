X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/7
Message-ID: <2cdb1eed-e8bf-42de-9cc6-aa9ab9956208@gmail.com>
Date: Thu, 17 Dec 2026 06:33:08 -0800
From: Goutham Pacha Ravi <gouthampravi@...il.com>
To: oss-security@...ts.openwall.com
Subject: [OSSA-2026-059] OpenStack Manila: Manila IPv6 access rule injection exposes NFS server root file system (CVE-2026-154844) Errata 1
Content-Type: text/plain; charset=utf-8

====================================================================================
OSSA-2026-059: Manila IPv6 access rule injection exposes NFS server root 
file system
====================================================================================

:Date: December 16, 2026
:CVE: CVE-2026-154844


Affects
~~~~~~~
- Manila: >=5.0.0 <21.0.4, >=22.0.0 <22.0.3, >=23.0.0 <23.0.2


Description
~~~~~~~~~~~
Ozgun Kultekin from wakefield.co reported a vulnerability in Manila's
validation of IP access rules. By adding an access rule with a crafted
IPv6 scope identifier to an NFS share, an authenticated project member
may inject entries into the NFS exports of the machine serving the share
(the manila-share manager host itself with the LVM driver). This lets
them export that machine's entire root file system read-write to any
client, resulting in full root compromise of that machine. Only
deployments running Python 3.9 or later with the LVM or generic share
drivers, or out-of-tree drivers that write IP access rules into NFS
export configuration, are affected.



Errata
~~~~~~
MITRE assigned CVE-2026-154844 for this vulnerability on 2026-12-17.



Patches
~~~~~~~
- https://review.opendev.org/1021078 (2024.1/dalmatian (unmaintained))
- https://review.opendev.org/1021077 (2025.1/epoxy (unmaintained))
- https://review.opendev.org/1021076 (2025.2/flamingo)
- https://review.opendev.org/1021075 (2026.1/gazpacho)
- https://review.opendev.org/1021074 (2026.2/hibiscus)
- https://review.opendev.org/1020677 (2027.1/indri (development))


Credits
~~~~~~~
- Ozgun Kultekin from wakefield.co


References
~~~~~~~~~~
- https://launchpad.net/bugs/2175658
- http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2026-154844


Notes
~~~~~
- Patches for unmaintained branches are provided as a courtesy.
- A CVE was requested from MITRE on 2026-12-14 and will be added to this
   advisory by errata once assigned.
- The fix rejects new IP access rules with an IPv6 scope identifier and
   sets existing ones to error, but does not remove exports already
   injected. Operators should check affected hosts for unexpected exports
   and rotate credentials on any host where one is found.


OSSA History
~~~~~~~~~~~~
- 2026-12-17 - Errata 1
- 2026-12-16 - Original Version



--
Goutham Pacha Ravi
OpenStack Vulnerability Management Team
https://security.openstack.org/vmt.html

On 12/16/26 2:05 PM, Goutham Pacha Ravi wrote:
> ====================================================================================
> OSSA-2026-059: Manila IPv6 access rule injection exposes NFS server root 
> file system
> ====================================================================================
> 
> :Date: December 16, 2026
> :CVE:
> 
> 
> Affects
> ~~~~~~~
> - Manila: >=5.0.0 <21.0.4, >=22.0.0 <22.0.3, >=23.0.0 <23.0.2
> 
> 
> Description
> ~~~~~~~~~~~
> Ozgun Kultekin from wakefield.co reported a vulnerability in Manila's
> validation of IP access rules. By adding an access rule with a crafted
> IPv6 scope identifier to an NFS share, an authenticated project member
> may inject entries into the NFS exports of the machine serving the share
> (the manila-share manager host itself with the LVM driver). This lets
> them export that machine's entire root file system read-write to any
> client, resulting in full root compromise of that machine. Only
> deployments running Python 3.9 or later with the LVM or generic share
> drivers, or out-of-tree drivers that write IP access rules into NFS
> export configuration, are affected.
> 
> 
> 
> Patches
> ~~~~~~~
> - https://review.opendev.org/1021078 (2024.1/dalmatian (unmaintained))
> - https://review.opendev.org/1021077 (2025.1/epoxy (unmaintained))
> - https://review.opendev.org/1021076 (2025.2/flamingo)
> - https://review.opendev.org/1021075 (2026.1/gazpacho)
> - https://review.opendev.org/1021074 (2026.2/hibiscus)
> - https://review.opendev.org/1020677 (2027.1/indri (development))
> 
> 
> Credits
> ~~~~~~~
> - Ozgun Kultekin from wakefield.co
> 
> 
> References
> ~~~~~~~~~~
> - https://launchpad.net/bugs/2175658
> 
> 
> Notes
> ~~~~~
> - Patches for unmaintained branches are provided as a courtesy.
> - A CVE was requested from MITRE on 2026-12-14 and will be added to this
>    advisory by errata once assigned.
> - The fix rejects new IP access rules with an IPv6 scope identifier and
>    sets existing ones to error, but does not remove exports already
>    injected. Operators should check affected hosts for unexpected exports
>    and rotate credentials on any host where one is found.
> 
> -- 
> Goutham Pacha Ravi
> OpenStack Vulnerability Management Team
> https://security.openstack.org/vmt.html


Download attachment "OpenPGP_0x0638DAD3B82C3988.asc" of type "application/pgp-keys" (3241 bytes)

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (841 bytes)
