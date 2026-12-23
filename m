X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/23/6
Message-ID: <4430fabe-f2b0-47a5-9e73-b7e08b5d93d5@beuc.net>
Date: Wed, 23 Dec 2026 14:17:34 +0100
From: Sylvain Beucler <beuc@...c.net>
To: oss-security@...ts.openwall.com, "Dr. Thomas Orgis" <thomas.orgis@...-hamburg.de>
Subject: Re: CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (2018) to v7.4-rc6
Content-Type: text/plain; charset=utf-8

Hi,

On 17/12/2026 10:48, Dr. Thomas Orgis wrote:
> Simpler:
> 
> sysctl -w kernel.kexec_load_disabled=1
> 
> At least on a server, once all services are up an running, I see no
> need to allow further module loading. If you plug in some new hardware,
> you need a reboot …
Interesting, recent LPE mitigations didn't mention this technique.

Though don't we also need:
$ sysctl -w kernel.modules_disabled=1

kexec_load_disabled=1 doesn't seem to prevent modules loading:
$ modprobe bonding
# OK

kernel.modules_disabled=1 seems to be the one doing that:
$ modprobe bonding
modprobe: ERROR: could not insert 'bonding': Operation not permitted

We may need both, though I expect an attacker who's prepared to run 
'kexec' might as well run 'reboot'.

I'm also interested in where this kind of configuration if best placed, 
to run at the very end of the boot process (/etc/rc.local ?).

Cheers!
Sylvain
