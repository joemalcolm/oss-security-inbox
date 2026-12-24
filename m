X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/26
Message-ID: <f5365a96-8727-4dd9-ab70-4aa57a15df45@pipping.org>
Date: Thu, 24 Dec 2026 23:56:49 +0100
From: Sebastian Pipping <sebastian@...ping.org>
To: oss-security@...ts.openwall.com, Michal Zalewski <lcamtuf@...edump.cx>
Cc: cschaez@...gle.com, team@...urity.debian.org, Hanno Böck <hanno@...eck.de>
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

On 12/24/26 23:27, Michal Zalewski wrote:
> What I honestly find more puzzling than the backdoor itself is that
> this was accepted by the maintainer when it's such a weird,
> out-of-place feature to add. I almost wonder if it's a serious case of
> not paying attention or if the maintainer account was compromised too.

The way I read https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1120956
a person named Henri P was stating…

  "The big issue is that anacron can't detect if a script
   changed after it was added as a job. Please add this feature to at
   least make the error messages more clear."

…and later:

  "Regardless, I can save you some time. I have a great idea for how to
   fix the error messages and scripts changing and my proof of concept is
   almost there! I'll send you the finalised patch later."

My understanding is that the patch was sent by mail directly
because the Debian issue does not show any diff/patch content
and the change log credits Henri P for the change rather than just the
report (but that may be my reading).

Are there any statements from Henri P and/or Lance Lin on this issue?

Has anyone talked tu Ubuntu Security? They don't seem to have this
reverted but still ship with "Add support for checking scripts"
included.

What I fail to understand why stuff like that is patched downstream
without getting upstream involved. Part of the answer seems to be that
upstream on SourceForge looks dead.

Best



Sebastian

