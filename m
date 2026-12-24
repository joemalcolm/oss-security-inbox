X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/23
Message-ID: <20261224223608.h1JyGiE4@steffen%sdaoden.eu>
Date: Thu, 24 Dec 2026 23:36:08 +0100
From: Steffen Nurpmeso <steffen@...oden.eu>
To: oss-security@...ts.openwall.com
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Christoph Anton Mitterer wrote in
 <cd7757a9e2b401baf9cabfdfdf83961cfe00e8a2.camel@...entia.org>:
 |Hey.
 |
 |
 |Can anything be said on how likely an actual compromise is?
 |
 |
 |As far as I can see, this doesn’t allow for any direct RCE (or calling
 |home to some C&C server or so).
 |
 |It seems this would require the adversary to already have some local
 |account or somehow else be able to create a /tmp/anacron-XXXXXXX file,
 |right?
 |
 |
 |In other words... there’s good chances that one is actually safe,
 |unless one was compromised somehow else (or had some service running
 |that allowed an attacker control over /tmp/anacron-XXXXXXX).
 |So in that scenario, it would be "merely" like a privilege escalation.
 |
 |
 |Or do I miss anything?
 |
 |
 |Other than for concealing it better, it seems a bit unexpected that
 |someone sneaks in such backdoor, without direct remote exploitability.

With squirrels you never know -- these are terrible animals.

But congratulations that you made it through this convoluted code
in that webinterface, and that on Christmas.
I guess he couldn't believe he really got that help string
through, and all that.  And continued data flow after the error
was taken.

 |Perhaps some targeted attack on someone (perhaps even Debian itself)
 |specifically?

I thought too .. did they run a checksum check on all files in
a "big" installation.  I presumed they would have said it if they
would have found something that matches...

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
