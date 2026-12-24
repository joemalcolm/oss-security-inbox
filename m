X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/21
Message-ID: <cd7757a9e2b401baf9cabfdfdf83961cfe00e8a2.camel@scientia.org>
Date: Thu, 24 Dec 2026 23:18:01 +0100
From: Christoph Anton Mitterer <calestyo@...entia.org>
To: oss-security@...ts.openwall.com
Cc: cschaez@...gle.com, team@...urity.debian.org
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Hey.


Can anything be said on how likely an actual compromise is?


As far as I can see, this doesn’t allow for any direct RCE (or calling
home to some C&C server or so).

It seems this would require the adversary to already have some local
account or somehow else be able to create a /tmp/anacron-XXXXXXX file,
right?


In other words... there’s good chances that one is actually safe,
unless one was compromised somehow else (or had some service running
that allowed an attacker control over /tmp/anacron-XXXXXXX).
So in that scenario, it would be "merely" like a privilege escalation.


Or do I miss anything?


Other than for concealing it better, it seems a bit unexpected that
someone sneaks in such backdoor, without direct remote exploitability.
Perhaps some targeted attack on someone (perhaps even Debian itself)
specifically?


Thanks,
Chris.
