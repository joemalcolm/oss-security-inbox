X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/1
Message-ID: <ax89o9jbnS8HGO_8@markesler.com>
Date: Mon, 14 Dec 2026 00:54:48 +0000
From: Mark Esler <mark@...kesler.com>
To: oss-security@...ts.openwall.com
Subject: Re: MediaTek mt_wifi AP driver: WPA2/WPA3 authentication bypass, SAE key recovery, pre-auth DoS, and more
Content-Type: text/plain; charset=utf-8

On Sat, Dec 12, 2026, Mohammed al-Ramadany wrote:
> This is published without prior coordination.

I've sent your write-up to MediaTek and the router makers it names,
and asked MediaTek to assign CVE IDs to the issues that don't have
one.

I'm all in favor of full disclosure when it helps users. When a vendor
sits on a report, telling everyone is often the only way to make it
act.

Moving to OpenWrt and mt76, as you suggest, avoids mt_wifi's bugs,
but it still loads MediaTek's closed chip firmware, where your
write-up also found bugs. OpenWrt 25.12 ships MT7986 and MT7981
firmware built in 2024-08, and main has 2026-05 builds. I haven't
checked whether those are affected.

Readers here can make that move, but the people most hurt by how
you disclosed this are families and small shops with routers running
mt_wifi 7.6.x, who won't hear about any of this. MediaTek may well
have been slow, but now the PoC is public and everyone else has to
catch up. Until fixed firmware ships, anyone parked outside can get
onto those networks without the password or DoS the router.

Mark
