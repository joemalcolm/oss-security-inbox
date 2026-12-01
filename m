X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/9
Message-Id: <4A11E067-4FDB-426E-909C-ED1C1F6AC2C5@oxide.computer>
Date: Tue, 1 Dec 2026 12:13:38 -0500
From: Dan McDonald <danmcd@...decomputer.com>
To: oss-security@...ts.openwall.com
Subject: illumos: 16 bugfixes addressing 15 CVES now in illumos-gate
Content-Type: text/plain; charset=utf-8

Pardon the top-post,
Dan

> Begin forwarded message:
> 
> From: Dan McDonald <danmcd@...de.computer>
> Subject: 16 bugfixes addressing 15 CVES now in illumos-gate
> Date: December 1, 2026 at 11:10:43 AM EST
> To: illumos-developer <developer@...ts.illumos.org>
> 
> Hello folks!
> 
> Multiple security fixes for illumos just landed in -gate. Your favorite
> illumos distros will all have distro-specific instruction on how to upgrade
> to get these fixes.
> 
> Here's the overview of what just landed:
> 
> https://illumos.org/issues/18019 / CVE-2026-16344
> 
>        This is an SMB client panic fix. Discovered by Sourque.
> 
> https://illumos.org/issues/18604 / CVE-2026-115530
> 
>        This fixes processing of ICMP messages reporting IP-in-IPv4 problems.
>        Discovered by Project Glasswing.
> 
> https://illumos.org/issues/18605 / CVE-2026-115531
> 
>        This fixes processing of ICMPv6 messages with weird inner headers.
>        Discovered by Project Glasswing.
> 
> https://illumos.org/issues/18606 / CVE-2026-115532
> 
>        This adds robustness to SCTP INIT tag processing. Discovered by
>        Project Glasswing.
> 
> https://illumos.org/issues/18608 / CVE-2026-113871
> 
>        This hardens VMM against malicious guest viona drivers. Discovered by
>        Ayoub Faouzi.
> 
> https://illumos.org/issues/18612 / CVE-2026-113880
> 
>        This prevents malicious NFSv3 file handles from scribbling into
>        kernel memory. Discovered by French, Wynne, et. al.
> 
> https://illumos.org/issues/18648 / CVE-2026-114586
> https://illumos.org/issues/18759 / CVE-2026-114586
> 
>        These two harden STREAMS message processing. The first one fixes a
>        potential privilege escalation. Discovered by French, Wynne, et. al.
> 
> https://illumos.org/issues/18740 / CVE-2026-134177
> 
>        This prevents a malicious self-encapsulated TCP SYN from panicking or
>        locking-up a machine. Discovered by Justin Azoff.
> 
> https://illumos.org/issues/18634 / CVE-2026-136233
> 
>        This hardens ipf against fragmented VLAN packets it's inspecting.
>        Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18636 / CVE-2026-136234
> 
>        This makes BHYVE check paddr_guest2host() for NULL returns more.
>        Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18640 / CVE-2026-136236
> 
>        This hardens BHYVE against scribbling into its own memory based on a
>        malicious guest viona driver.  Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18645 / CVE-2026-136238
> 
>        This prevents the viona driver from being plumbed on vnics visible
>        outside its zone. Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18622 / CVE-2026-136232
> 
>        This brings viona up to spec regarding page-straddling descriptors.
>        Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18641 / CVE-2026-136237
> 
>        This prevents a guest from setting viona MSI-X outside boundaries.
>        Discovered by Nick Wilkens.
> 
> https://illumos.org/issues/18644 / CVE-2026-136235
> 
>        This prevents BHYVE modern virtio from getting unbounded and/or
>        non-power-of-two ring sizes. Discovered by Nick Wilkens.
> 
> 
> In addition to the aforementioned discoverers (one of whom helped with code
> and testing), we'd like to thank Dan Cross, Andy Fiddaman, Dale Ghent, Dan
> McDonald, Robert Mustacchi, Hans Rosenfeld, Gordon Ross, Bill Sommerfeld,
> Toomas Soome, and Ryan Zeseski for fixes and/or reviews.
> 
> 
> Thanks!
> The illumos security team


