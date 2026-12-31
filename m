X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/5
Message-ID: <2026123146-hunting-sterilize-9cfb@gregkh>
Date: Thu, 31 Dec 2026 08:37:30 +0100
From: Greg KH <greg@...ah.com>
To: Jose R Rodriguez <jose.r.r@...ztli.com>
Cc: oss-security@...ts.openwall.com, Edward Shishkin <edward.shishkin@...il.com>, Reiserfs Devel <reiserfs-devel@...r.kernel.org>
Subject: Re: NoisyTCP — CVE-2026-99288 (Was Re:  Backports available - cBPF JIT spray hardening)
Content-Type: text/plain; charset=utf-8

On Wed, Dec 30, 2026 at 08:19:45PM -0800, Jose R Rodriguez wrote:
> Fact is there are no reiser4 patches for 6.x.y, much less 7.x.y.
> Accordingly, looking at 5.15.227 LTS even CVE-2026-157840 "ConfusedTCP" has
> not made it yet. Thus, I have, as well, backported a patch to address
> referenced vulnerability (as I have resources online running LTS):

The 5.15.y kernel branch is end-of-life, as can be seen on the front
page of kernel.org which always lists the actively supported branches,
which is why this, and thousands of other known kernel CVEs, are not
fixed in that branch.

thanks,

greg k-h
