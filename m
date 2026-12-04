X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/5
Message-ID: <20261204171259.GA17031@openwall.com>
Date: Fri, 4 Dec 2026 18:12:59 +0100
From: Solar Designer <solar@...nwall.com>
To: security@...drelic.org
Cc: oss-security@...ts.openwall.com
Subject: Re: Vast.ai: 276-entry assessment, 17 Critical returned as P4 or Duplicate, no fix confirmed on day 46
Content-Type: text/plain; charset=utf-8

On Fri, Dec 04, 2026 at 02:27:08PM +0000, security@...drelic.org wrote:
> An external assessment of Vast.ai's open source release chain and its tenant
> isolation was submitted on 2026-10-19: 276 catalogued entries, 111 independent
> root causes, 17 rated Critical.
> 
> The open source surface matters here because it is what users install: packages on
> npm and PyPI that carry the vendor's own tool names, and container images pulled
> from public registries by the template catalogue. We found third-party packages
> claiming names that correspond to the vendor's CLI and tooling, one of which
> instructs users to supply their real platform API key, with further matching names
> left unregistered. We found no build provenance across the vendor's published
> artefacts: no PEP 740 attestations, no signed images, no digest pinning on
> catalogue-referenced images.

This reads to me like an excuse to get your abusive postings through.

What you appear to be doing is unsolicited AI-assisted pentests - or at
least you claim to have those numerous findings, which you may or may
not actually have.  Either way, this is not oss-security material.  You
then seek monetary rewards and attention.  I can see how posting to
oss-security can be helpful for you, but I don't see it as helpful for
the subscribers.  I also don't support your questionable business
practices, to put it extremely lightly, and I don't want us to provide a
means for you to put pressure on the companies.

Let this last posting from you serve as illustration of this phenomenon.

Please don't post anything more.

Alexander
