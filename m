X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/25/5
Message-ID: <66cdc13f544dc6f5a3300bada36b5ada74ef2367.camel@scientia.org>
Date: Fri, 25 Dec 2026 07:42:00 +0100
From: Christoph Anton Mitterer <calestyo@...entia.org>
To: oss-security@...ts.openwall.com
Cc: Michal Zalewski <lcamtuf@...edump.cx>, cschaez@...gle.com,  team@...urity.debian.org, Hanno Böck <hanno@...eck.de>
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

On Fri, 2026-12-25 at 09:52 +0400, Loganaden Velvindron wrote:
> He appears to be a new developer and he is a debian maintainer and
> not yet
> a debian developer.

I’ve just realised that it’s apparently no longer necessary[0] to
actually have physically met some DD and got one’s identity verified.

Phew... that does seem rather worrying.


Sure, there is no guarantee that knowing a developer’s true identity
prevents that from ever turning rogue (and I explicitly do not mean
lancelin here), but I’d say it rather makes attacks easier than harder.

In particular, it basically takes away any fears of ever being
criminally prosecuted.

Of course, distros would have anyway no control on whether upstreams
accept anonymous contributions - but still it seems to make these kinds
of attacks easier (just remember the XZ backdoor).


Cheers,
Chris


[0] https://wiki.debian.org/Keysigning/Endorsements
