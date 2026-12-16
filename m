X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/7
Message-ID: <49da9369-3a0e-4bf1-9895-515adabc973d@ehuk.net>
Date: Wed, 16 Dec 2026 19:59:08 +0000
From: Eddie Chapman <eddie@...k.net>
To: oss-security@...ts.openwall.com, Juan Agustin Niccolini <juanagusnicco@...il.com>
Subject: Re: CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (2018) to v7.4-rc6
Content-Type: text/plain; charset=utf-8

On 16/12/2026 17:22, Juan Agustin Niccolini wrote:
> Mitigation
> ----------
> Until a fixed kernel is installed, prevent the vulnerable module from
> loading:
> 
>      echo "install tls /bin/false" | sudo tee /etc/modprobe.d/dirtywrap.conf
>      sudo modprobe -r bonding tls
> 
> Then check that lsmod | grep -w tls prints nothing.
> 
> Blacklisting tls is not enough. Restricting unprivileged user namespaces
> only works if nothing else loads tls, which is not the case on Ubuntu
> 22.04, 24.04 and SLES 16.1 on AWS: they load tls on their own.
To avoid adding temporary mitigations to /etc/modprobe.d/ that I'll 
probably forget about, I'm doing this on my boxes:

# make sure none of these are loaded:
lsmod | grep -E 'tls|bonding|cxgb4i|cxgb4|cxgb4i|cxgbit|chcr'

KVER=$(uname -r)

for THIS in drivers/net/bonding drivers/net/ethernet/chelsio/cxgb4 
drivers/scsi/cxgbi/cxgb4i drivers/target/iscsi/cxgbit 
drivers/crypto/chelsio net/tls; do
if [ -d /lib/modules/${KVER}/kernel/${THIS} ]; then
rm -frv /lib/modules/${KVER}/kernel/${THIS}/
fi
done

depmod -ae -F /boot/System.map-${KVER} ${KVER}

You might have other modules built against your kernel that depend on 
tls, I don't know what else if anything relies on it other than bonding 
& the above Chelsio drivers.

And of course this all assumes you have tls as a module in the first 
place as opposed to built in. And that you are happy to permanently 
delete these from your currently running kernel.

Eddie
