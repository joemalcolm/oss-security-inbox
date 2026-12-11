X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/3
Message-ID: <1ddd4559-c64c-465f-af15-3467a1a7425f@gentoo.org>
Date: Thu, 10 Dec 2026 20:55:45 -0500
From: Eli Schwartz <eschwartz@...too.org>
To: oss-security@...ts.openwall.com
Subject: Re: Unpatched vulnerabilities in orjson
Content-Type: text/plain; charset=utf-8

On 12/10/26 8:37 PM, Alan Coopersmith wrote:
> https://blog.trailofbits.com/2026/12/10/unpatched-critical-
> vulnerabilities-in-orjson/
> discloses vulnerabilities found by Trail of Bits & OpenAI in the open
> source
> orjson Python module from https://github.com/ijl/orjson and their
> unsuccessful
> attempts to work with the maintainer to fix them.


>> There is no patched upstream release of orjson. Despite repeated
>> outreach attempts, the maintainer did not acknowledge or fix these
>> vulnerabilities. Starting on August 6, 2026, Trail of Bits reached out
>> to the maintainer twice, and OpenAI and CERT also tried to make
>> contact. Seth Larson from the Python Software Foundation received only
>> a single reply from the maintainer, and followed up several
>> times. Meanwhile, the maintainer shipped two new orjson releases
>> without fixing the reported issues.


Of particular note, upstream orjson deactivated their issues/PRs (and
called this out on January 9 2026 via a commit whose commit message was,
in full, "build, clippy misc"[1]) so *nobody* can contact them about
anything. You could email the maintainer's personal email, but it's a
rather un-promising sign regarding the likelihood of the project being
useful for anyone to depend on. Steps have explicitly been taken to
indicate an unwillingness to listen to bug reports. Purportedly this is
"due to signal-to-noise ratio".

Long before then, it still wasn't really a healthy environment for
collaboration or getting the maintainer to care about your concerns. It
was, frankly, a *real problem* whenever any distribution packages
depended on it. Which in principle is fine, people should be able to
scratch an itch and publish it in the open, but it's frankly not
marketed that way and even the new README claim doesn't have pretensions
of claiming such. And if this was about the LLM Slopocalypse then
codeberg would have been a more tactical move than turning into an
island and pullling up all the drawbridges on all sides.

So yeah, "signal to noise ratio" sounds more like "github finally
supports disabling PRs, which I've wanted to do for years already, yippee".

Nobody should be using orjson if they value having a working
relationship with their dependency tree. And, erm, that includes when
security issues turn up, yeah. :)


[1]:
https://github.com/ijl/orjson/commit/d58168733189f82b3fd0c058dff73e05d09202e6

-- 
Eli Schwartz


Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (237 bytes)
