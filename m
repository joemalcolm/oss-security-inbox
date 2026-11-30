X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/19
Message-ID: <20261130151127.GA17118@openwall.com>
Date: Mon, 30 Nov 2026 16:11:27 +0100
From: Solar Designer <solar@...nwall.com>
To: ipedrosa@...hat.com
Cc: Alejandro Colomar <alx+shadow@...nel.org>, oss-security@...ts.openwall.com, serge@...lyn.com, Dickson Wu <dickson.wu@...tik.com>
Subject: Re: Re: [PATCH v7 0/2] shadow: Security fix for newgidmap(1)
Content-Type: text/plain; charset=utf-8

Hi,

I'm sorry I'm late to follow up on this.

On Wed, Nov 25, 2026 at 09:05:05AM +0100, ipedrosa@...hat.com wrote:
> I'll shed a bit of light on this matter. Yesterday, someone from Red Hat's 
> internal security team got in touch with me and shared the link, asking 
> whether I thought it was necessary to open a CVE. To be honest, I hadn't 
> been following this discussion very closely, but from what I had gathered, 
> it did seem necessary to open one. Given that the link was already public, 
> I didn't think it was necessary to place an embargo on it.

Yes, what you did was right.  Alejandro previously gave linux-distros
including Red Hat advance notice, but the embargo ended on November 22.

I am surprised Red Hat does not appear to be tracking this CVE further
yet, beyond this Bugzilla entry.  No "access" page for this CVE yet.
Was it overlooked while on linux-distros?  Severity under-estimated?
I expect it will be an Important once you score it.

> On 24/11/2026 22:47, Alejandro Colomar <alx+shadow@...nel.org> wrote:
> >Yup; I was a bit confused by the report coming encrypted but having
> >a link to a public github page with the report.  We kept it embargoed
> >because
> >
> >1)  The issue wasn't too critical, so even if some people might have
> >     found that, I don't think they could do much harm.
> >
> >2)  There were some chances that nobody had found that link.  Hopefully,
> >     the reporter didn't share that link with other people.
> >
> >3)  If we went public before having a fix, we'd have given that link
> >     more publicity.

This makes sense to me.  Thank you!

Alexander
