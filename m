X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/2
Message-ID: <20261217104828.00d49873@plasteblaster>
Date: Thu, 17 Dec 2026 10:48:28 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@...-hamburg.de>
To: <oss-security@...ts.openwall.com>
Subject: Re: CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (2018) to v7.4-rc6
Content-Type: text/plain; charset=utf-8

Am Wed, 16 Dec 2026 19:59:08 +0000
schrieb Eddie Chapman <eddie@...k.net>:

> # make sure none of these are loaded:
> lsmod | grep -E 'tls|bonding|cxgb4i|cxgb4|cxgb4i|cxgbit|chcr'
> 
> KVER=$(uname -r)
> 
> for THIS in drivers/net/bonding drivers/net/ethernet/chelsio/cxgb4 
> drivers/scsi/cxgbi/cxgb4i drivers/target/iscsi/cxgbit 
> drivers/crypto/chelsio net/tls; do
> if [ -d /lib/modules/${KVER}/kernel/${THIS} ]; then
> rm -frv /lib/modules/${KVER}/kernel/${THIS}/
> fi
> done
> 
> depmod -ae -F /boot/System.map-${KVER} ${KVER}

Simpler:

sysctl -w kernel.kexec_load_disabled=1

At least on a server, once all services are up an running, I see no
need to allow further module loading. If you plug in some new hardware,
you need a reboot …

The above has saved our posterior from so many LPEs in the past months
that I'm not keeping a count.


Alrighty then,

Thomas

-- 
Dr. Thomas Orgis
HPC @ Universität Hamburg
