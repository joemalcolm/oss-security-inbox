X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/9
Message-ID: <87ik0bt0f2.fsf@gentoo.org>
Date: Wed, 30 Dec 2026 12:31:29 +0000
From: Sam James <sam@...too.org>
To: Donald Buczek <buczek@...gen.mpg.de>
Cc: oss-security@...ts.openwall.com, Özgün Kültekin <ozgun@...efield.co>
Subject: Re: The GNU C Library security advisories update for 2026-12-08
Content-Type: text/plain; charset=utf-8

Sam James <sam@...too.org> writes:

> <#secure method=pgpmime mode=sign>
> Donald Buczek <buczek@...gen.mpg.de> writes:
>
>> I hate that nowadays everything assumes you are using a distribution. The report mentions several distribution versions
>> but omits the basic information: which glibc releases are affected. The major vendors coordinate everything among
>> themselves while the embargo is still active, yet upstream (glibc) doesn't even publish a release or a patch.
>>
>> If you are not using a distribution, you don't get any information until the embargo is lifted. And because distributions
>> have already fixed the issue, upstream does not seem to feel the need to help those who use glibc directly. We are left
>> to dig through repositories and cherry-pick the patches ourselves.
>>
>> I don't object to the embargo. I object to what we get when it ends. By then, large distributions have fixed packages
>> ready, but those who use glibc directly get no clear list of affected releases, no new release and no ready-to-apply
>> patch from upstream. The information should be complete and useful to everyone, not only to those who can wait for their
>> distribution. Free software should not leave small organisations and individuals to piece together their own security
>> fixes from the repository.
>
> The information is there: the Fix-Commit is one you can cherry-pick, the
> Fix-Commit also has a version after it, it's also on the
> e.g. release/2.44/master branch, and upstream have encouraged using that
> branch on a rolling basis (per-release) for a few cycles now in the
> announcements.
>
> (Vulnerable-Commit too has the first affected version after it.)

The format does allow Fix-Commits for each branch but I think at the
time Sid sent this, it wasn't yet backported to the various branches.

>
>>
>> Of course, my grumbling is not aimed at the author of the mail I am replying to. I only wanted to use the current case as
>> an example.
>>
>> Donald
>>
>> On December 29, 2026 9:52:39 PM GMT+01:00, Sam James <sam@...too.org> wrote:
>>
>>  Siddhesh Poyarekar <siddhesh.poyarekar@...il.com> writes:
>>
>>   The following security advisories have been published:
>>
>>  GLIBC-SA-2026-0033
>> -------------------------------------------------------------------------------------------------------------------------
>>  Privilege escalation in AT_SECURE programs using OUTPUT_CHARSET
>>  environment variable
>>
>>  The OUTPUT_CHARSET environment variable is not sanitized and is passed
>>  to AT_SECURE programs in the GNU C Library versions from 2.2 to 2.44,
>>  which may allow an attacker to pass a crafted value for the environment
>>  variable, resulting in a privilege escalation.
>>
>>  The attacker must have access to influence the environment on the target
>>  system to exploit this, and must also have access to execute standard
>>  setuid programs on that system.
>>
>>  CVE-Id: CVE-2026-136270
>>  Public-Date: 2026-12-08
>>  Vulnerable-Commit: c90a2db6e0c4661091a9c5b1454a9beffc611e9e
>>  (glibc-2.1.9000-385)
>>  Fix-Commit: 360590d3b2339f1418e82806c334a3dffc7313e7 (2.45)
>>  CVSS: CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H - 7.8
>>  Reported-By: ozgun kultekin, wakefield (wakefield.co)
>>
>> The writeup for this one is now available:
>> https://wakefield.co/research/glibc-local-privilege-escalation
>>
>>  [...]
>>
>> sam

Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
