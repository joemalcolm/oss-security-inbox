X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/2
Message-ID: <20261229233442.GS5716@oevtugenva.nrevsny.pk>
Date: Tue, 29 Dec 2026 18:34:45 -0500
From: Rich Felker <dalias@...c.org>
To: musl@...ts.openwall.com
Cc: oss-security@...ts.openwall.com
Subject: Re: [musl] CVE-2026-107891: musl libc: multiple integer overflow in regcomp, possibly leading to incorrect allocation sizes and out-of-bounds heap writes
Content-Type: text/plain; charset=utf-8

On Wed, Oct 21, 2026 at 11:43:08AM -0400, Rich Felker wrote:
> CVE-2026-107891: musl libc: multiple integer overflow in regcomp,
> possibly leading to incorrect allocation sizes and out-of-bounds heap
> writes

The original fix for CVE-2026-107891 was incomplete and left some
avenues for integer overflow unfixed. The attached patch should be
applied on top of the original patch to close them off.

View attachment "0001-regex-fix-missed-int-overflow-check-in-regcomp.patch" of type "text/plain" (1446 bytes)
