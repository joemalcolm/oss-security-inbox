X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/3
Message-ID: <20261217105249.6ed90938@plasteblaster>
Date: Thu, 17 Dec 2026 10:52:49 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@...-hamburg.de>
To: <oss-security@...ts.openwall.com>
Subject: Re: CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (2018) to v7.4-rc6
Content-Type: text/plain; charset=utf-8

Am Wed, 16 Dec 2026 23:21:41 +0000
schrieb Philip Cass <p.cass@...c.ed.ac.uk>:

> > You might have other modules built against your kernel that depend
> > on tls, I don't know what else if anything relies on it other than
> > bonding & the above Chelsio drivers.  
> 
> It's also a requirement for mlx5, for Mellanox NICs.

It is only if you have these kernel config options:

< CONFIG_MLX5_EN_IPSEC=y
< CONFIG_MLX5_EN_TLS=y

I dropped IPSec and TLS from our kernel builds now. Stuff we don't use
and which presents attack surface (if modules happen to get loaded).


Alrighty then,

Thomas

PS: Oh, yes, the irony of well-intentioned security related features
    bringing in local privilege escalations, repeatedly.

-- 
Dr. Thomas Orgis
HPC @ Universität Hamburg
