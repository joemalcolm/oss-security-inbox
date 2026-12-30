X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/5
Message-ID: <20261230060031.GA16554@openwall.com>
Date: Wed, 30 Dec 2026 07:00:31 +0100
From: Solar Designer <solar@...nwall.com>
To: oss-security@...ts.openwall.com
Cc: Juan Agustin Niccolini <juanagusnicco@...il.com>
Subject: Re: CVE-2026-157840 "ConfusedTCP": Linux remote kernel memory corruption on default configuration from v3.6 (2012-09-30) to v7.4
Content-Type: text/plain; charset=utf-8

Hi,

On Tue, Dec 29, 2026 at 02:01:59PM -0500, Juan Agustin Niccolini wrote:
> I am writing to inform you about CVE-2026-157840, "ConfusedTCP", a flaw
> in the Linux IP/TCP stack that allows a remote unauthenticated attacker
> to trigger an out-of-bounds read of a value that the kernel uses as a
> pointer for an increment.
> 
> Servers that support both IPv4 and IPv6 are vulnerable. The flaw is
> remotely reachable in three different ways

Does triggering this issue require an IPv6 address to be configured and
reachable, or can it be triggered via IPv4 as long as IPv6 is supported
in the kernel (even if not configured)?

Red Hat's current statement here:

https://access.redhat.com/security/cve/cve-2026-157840

says "The issue arises when IPv4 ICMP error routines process packets
directed at IPv6 sockets. Systems running default configurations of Red
Hat Enterprise Linux with active IPv6 interfaces exposed to untrusted
network traffic are susceptible to remote exploitation."

I wonder if "active IPv6 interfaces exposed to untrusted network
traffic" is in fact a requirement or not?  My reading of your message
suggested that it is not, so this statement surprised me.

> Mitigation
> ----------
> The two default configuration attack methods involve an ICMPv4 error
> that quotes a packet sent from 127.0.0.6 to 127.0.0.6. While such packet
> is valid, a legitimate client will never send it. Block it:
> 
>     sudo iptables -I INPUT ! -i lo -p icmp --icmp-type destination-unreachable -m u32 --u32 "0>>22&0x3C@20=0x7f000006" -j DROP

Should this be in INPUT or maybe in PREROUTING -t raw?

On Tue, Dec 29, 2026 at 02:25:17PM -0500, Juan Agustin Niccolini wrote:
> The web archive altered the iptables rule in my message, because it
> mistook part of it for an email address.

I found this unfortunate enough that I've just patched it in blists, the
tool we use to publish the web archive.

Thanks,

Alexander
