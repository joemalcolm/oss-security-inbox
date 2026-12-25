X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/25/1
Message-ID: <CA+V=+psxaJ1OKoKboPVSb-3DuhCXvM=RSiDrMLM7PB8h-xP1hw@mail.gmail.com>
Date: Fri, 25 Dec 2026 01:01:14 +0000
From: Dimitri Ledkov <dimitri.ledkov@...inguard.dev>
To: oss-security@...ts.openwall.com
Cc: Michal Zalewski <lcamtuf@...edump.cx>, cschaez@...gle.com, team@...urity.debian.org,  Hanno Böck <hanno@...eck.de>
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

On Thu, Dec 24, 2026 at 11:01 PM Sebastian Pipping
<sebastian@...ping.org> wrote:
>
> Has anyone talked tu Ubuntu Security?

Yes.

Resolute 26.04 LTS and older are not affected.

Upload to development series is done, and backport for 26.10 is being prepared.

https://bugs.launchpad.net/ubuntu/+source/anacron/+bug/2194102
