X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/25
Message-ID: <m1ecb6qp11.fsf@gmail.com>
Date: Thu, 24 Dec 2026 14:42:18 -0800
From: Collin Funk <collin.funk1@...il.com>
To: oss-security@...ts.openwall.com
Cc: cschaez@...gle.com,  team@...urity.debian.org
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Michal Zalewski <lcamtuf@...edump.cx> writes:

> Impact-wise, yes, that's my understanding and I'd assume that someone
> working on a long time horizon (i.e., probably intelligence) had a
> *very* specific itch to scratch. That or someone just trying to mess
> with Debian just to see if they could, but that's probably less likely
> this day and age.
>
> What I honestly find more puzzling than the backdoor itself is that
> this was accepted by the maintainer when it's such a weird,
> out-of-place feature to add. I almost wonder if it's a serious case of
> not paying attention or if the maintainer account was compromised too.

On a similar note, I was a bit surprised to see Debian patching in a new
feature like this. Generally I do not see Debian doing that.

Is this a case of the anacron upstream being dead (in terms of activity)
causing Debian, and maybe other distros separately, becoming its new
home? I wouldn't be surprised if this is the case, e.g., I remember the
Debian maintainer for CVS makes changes there since they don't have
access to the Savannah repository. It would be good to know if something
similiar is the case here.

Collin
