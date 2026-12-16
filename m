X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/17
Message-ID: <AMBPR05MB839302239DE326028E47EFBD8E805E2@AMBPR05MB839302.eurprd05.prod.outlook.com>
Date: Wed, 16 Dec 2026 23:21:41 +0000
From: Philip Cass <p.cass@...c.ed.ac.uk>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Subject: RE: CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (2018) to v7.4-rc6
Content-Type: text/plain; charset=utf-8

> You might have other modules built against your kernel that depend on tls, I don't know what else if anything relies on it other than bonding & the above Chelsio drivers.

It's also a requirement for mlx5, for Mellanox NICs.

We've gone down the route of denying loading of _every_ module which is not already loaded by the time a system reaches steady-state after boot; alas, "tls" is one of those required modules, for both bonding and mlx5.

Regards,
Phil
_________________________________________
Philip Cass
HPC Systems Specialist - Senior Systems Administrator
EPCC

 
Advanced Computing Facility
Bush Estate
Penicuik
 
Tel:                                        +44 (0)131 651 4700
Email:                                   p.cass@...c.ed.ac.uk 

_________________________________________
 
The University of Edinburgh is a charitable body, registered in Scotland, with registration number SC005336.
The information contained in this e-mail (including any attachments) is confidential and is intended for the use of the addressee only.  If you have received this message in error, please delete it and notify the originator immediately.
Please consider the environment before printing this email.
