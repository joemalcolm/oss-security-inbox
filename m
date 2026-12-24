X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/22
Message-ID: <CALx_OUA56vErAKYrzc7xO_OtZQRZWQsLbL8bLUZpYRZ9pRk=wg@mail.gmail.com>
Date: Thu, 24 Dec 2026 15:27:09 -0700
From: Michal Zalewski <lcamtuf@...edump.cx>
To: oss-security@...ts.openwall.com
Cc: cschaez@...gle.com, team@...urity.debian.org
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Impact-wise, yes, that's my understanding and I'd assume that someone
working on a long time horizon (i.e., probably intelligence) had a
*very* specific itch to scratch. That or someone just trying to mess
with Debian just to see if they could, but that's probably less likely
this day and age.

What I honestly find more puzzling than the backdoor itself is that
this was accepted by the maintainer when it's such a weird,
out-of-place feature to add. I almost wonder if it's a serious case of
not paying attention or if the maintainer account was compromised too.

/mz

On Thu, Dec 24, 2026 at 3:21 PM Christoph Anton Mitterer
<calestyo@...entia.org> wrote:
>
> Hey.
>
>
> Can anything be said on how likely an actual compromise is?
>
>
> As far as I can see, this doesn’t allow for any direct RCE (or calling
> home to some C&C server or so).
>
> It seems this would require the adversary to already have some local
> account or somehow else be able to create a /tmp/anacron-XXXXXXX file,
> right?
>
>
> In other words... there’s good chances that one is actually safe,
> unless one was compromised somehow else (or had some service running
> that allowed an attacker control over /tmp/anacron-XXXXXXX).
> So in that scenario, it would be "merely" like a privilege escalation.
>
>
> Or do I miss anything?
>
>
> Other than for concealing it better, it seems a bit unexpected that
> someone sneaks in such backdoor, without direct remote exploitability.
> Perhaps some targeted attack on someone (perhaps even Debian itself)
> specifically?
>
>
> Thanks,
> Chris.
