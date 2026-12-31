X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/4
Message-ID: <20261231063315.GA20987@openwall.com>
Date: Thu, 31 Dec 2026 07:33:15 +0100
From: Solar Designer <solar@...nwall.com>
To: oss-security@...ts.openwall.com
Cc: Özgün Kültekin <ozgun@...efield.co>, "Dmitry V. Levin" <ldv@...linux.org>, Gleb Fotengauer-Malinovskiy <glebfm@...linux.org>
Subject: Re: The GNU C Library security advisories update for 2026-12-08
Content-Type: text/plain; charset=utf-8

On Tue, Dec 29, 2026 at 08:52:39PM +0000, Sam James wrote:
> Siddhesh Poyarekar <siddhesh.poyarekar@...il.com> writes:
> 
> > The following security advisories have been published:
> >
> > GLIBC-SA-2026-0033
> > ==================
> >
> > Privilege escalation in AT_SECURE programs using OUTPUT_CHARSET
> > environment variable
> >
> > The OUTPUT_CHARSET environment variable is not sanitized and is passed
> > to AT_SECURE programs in the GNU C Library versions from 2.2 to 2.44,
> > which may allow an attacker to pass a crafted value for the environment
> > variable, resulting in a privilege escalation.
> >
> > The attacker must have access to influence the environment on the target
> > system to exploit this, and must also have access to execute standard
> > setuid programs on that system.
> >
> > CVE-Id: CVE-2026-136270
> > Public-Date: 2026-12-08
> > Vulnerable-Commit: c90a2db6e0c4661091a9c5b1454a9beffc611e9e
> > (glibc-2.1.9000-385)
> > Fix-Commit: 360590d3b2339f1418e82806c334a3dffc7313e7 (2.45)
> > CVSS: CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H - 7.8
> > Reported-By: ozgun kultekin, wakefield (wakefield.co)
> 
> The writeup for this one is now available:
> https://wakefield.co/research/glibc-local-privilege-escalation

Dmitry V. Levin patched this for Owl and ALT Linux over 21 years ago:

https://github.com/openwall/Owl/commit/03b1fd005496961bd951c3e794861884455e61ca

commit 03b1fd005496961bd951c3e794861884455e61ca
Author: Dmitry V. Levin <ldv@...linux.org>
Date:   Sun May 15 19:44:16 2005 +0000

    - Reworked sanitize-env patch to take into account AT_SECURE value
    of the auxiliary vector in addition to AT_*ID values.
    - Removed unneeded __locale_getenv() function which was introduced
    in 2.3.3.2004061600-owl1.

    CVS-ID: packages/glibc/glibc-2.3.5-owl-alt-sanitize-env.diff 1.2
    CVS-ID: packages/glibc/glibc.spec 1.91

 -            outcharset = getenv ("OUTPUT_CHARSET");
-+            outcharset = __locale_getenv ("OUTPUT_CHARSET");
++            outcharset = __secure_getenv ("OUTPUT_CHARSET");

As you can see, we had first hardened this differently, with our custom
__locale_getenv() thing you can see being removed above.  That earlier
code only protected against path traversal via locale-related env vars,
not against seemingly valid settings (unless they just happen to contain
path traversal characters in them).  Luckily, the above is when we
reconsidered that.

This patch - with __libc_secure_getenv() these days - got inherited by
Rocky Linux SIG/Security and CIQ's RLC Pro Hardened.

We didn't have OUTPUT_CHARSET in UNSECURE_ENVVARS until this recent
attack discovery, but per my understanding the __libc_secure_getenv()
alone, which covers SUID (and any AT_SECURE) exec, is sufficient:

This is different from the LANGUAGE and LANG issues that were also
patched in glibc recently.  No sane restricted ssh or sudo setup
would explicitly allow OUTPUT_CHARSET, unlike some presumably did for
LANGUAGE and LANG.  OUTPUT_CHARSET is a legacy feature that no one
setting something like this up would think of:

https://www.linux.org.tw/CLDP/HOWTO/Unicode-HOWTO-3.html

"GNU gettext has the ability to convert translations to the right
encoding. Until glibc-2.2 is released, all you have to do is to set the
OUTPUT_CHARSET environment variable.

    $ export OUTPUT_CHARSET=UTF-8

glibc-2.2 will not need this OUTPUT_CHARSET variable; it will correctly
infer it from the LC_CTYPE environment variable."

So glibc with the owl-alt-sanitize-env patch hasn't been vulnerable to
CVE-2026-136270 for 21+ years, and CIQ's RLC Pro Hardened not at all.

Some other glibc CVEs this patch happened to address proactively were
CVE-2010-3847 and CVE-2010-3856:

https://lists.openwall.net/full-disclosure/2010/10/18/7
https://lists.openwall.net/full-disclosure/2010/10/22/15

and CVE-2025-4802:

https://www.openwall.com/lists/oss-security/2025/05/17/2

Alexander
