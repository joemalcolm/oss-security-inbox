X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/29/12
Message-ID: <87jykrvmg8.fsf@gentoo.org>
Date: Tue, 29 Dec 2026 20:52:39 +0000
From: Sam James <sam@...too.org>
To: oss-security@...ts.openwall.com
cc: Özgün Kültekin <ozgun@...efield.co>
Subject: Re: The GNU C Library security advisories update for 2026-12-08
Content-Type: text/plain; charset=utf-8

Siddhesh Poyarekar <siddhesh.poyarekar@...il.com> writes:

> The following security advisories have been published:
>
> GLIBC-SA-2026-0033
> ==================
>
> Privilege escalation in AT_SECURE programs using OUTPUT_CHARSET
> environment variable
>
> The OUTPUT_CHARSET environment variable is not sanitized and is passed
> to AT_SECURE programs in the GNU C Library versions from 2.2 to 2.44,
> which may allow an attacker to pass a crafted value for the environment
> variable, resulting in a privilege escalation.
>
> The attacker must have access to influence the environment on the target
> system to exploit this, and must also have access to execute standard
> setuid programs on that system.
>
> CVE-Id: CVE-2026-136270
> Public-Date: 2026-12-08
> Vulnerable-Commit: c90a2db6e0c4661091a9c5b1454a9beffc611e9e
> (glibc-2.1.9000-385)
> Fix-Commit: 360590d3b2339f1418e82806c334a3dffc7313e7 (2.45)
> CVSS: CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H - 7.8
> Reported-By: ozgun kultekin, wakefield (wakefield.co)

The writeup for this one is now available:
https://wakefield.co/research/glibc-local-privilege-escalation

> [...]

sam

Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
