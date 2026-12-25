X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/25/6
Message-ID: <87o6a9ir8b.fsf@mid.deneb.enyo.de>
Date: Fri, 25 Dec 2026 11:34:12 +0100
From: Florian Weimer <fw@...eb.enyo.de>
To: Collin Funk <collin.funk1@...il.com>
Cc: oss-security@...ts.openwall.com,  cschaez@...gle.com
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

* Collin Funk:

> Michal Zalewski <lcamtuf@...edump.cx> writes:
>
>> Impact-wise, yes, that's my understanding and I'd assume that someone
>> working on a long time horizon (i.e., probably intelligence) had a
>> *very* specific itch to scratch. That or someone just trying to mess
>> with Debian just to see if they could, but that's probably less likely
>> this day and age.
>>
>> What I honestly find more puzzling than the backdoor itself is that
>> this was accepted by the maintainer when it's such a weird,
>> out-of-place feature to add. I almost wonder if it's a serious case of
>> not paying attention or if the maintainer account was compromised too.
>
> On a similar note, I was a bit surprised to see Debian patching in a new
> feature like this. Generally I do not see Debian doing that.

Upstream version 2.3 was released in 2000:

  <https://sourceforge.net/projects/anacron/files/anacron/2.3/>

Cron-like packages seem to have tendency to get abandoned upstream and
maintained by distributions.
