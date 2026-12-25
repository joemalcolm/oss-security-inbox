X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/25/8
Message-ID: <ay6Q6lXPLONwInZW@syra.dlitz.net>
Date: Fri, 25 Dec 2026 10:38:26 -0600
From: Darsey Litzenberger <dlitz@...tz.net>
To: oss-security@...ts.openwall.com
Cc: Michal Zalewski <lcamtuf@...edump.cx>, cschaez@...gle.com,  team@...urity.debian.org, Hanno Böck <hanno@...eck.de>
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

On Fri, Dec 25, 2026 at 07:42:00AM +0100, Christoph Anton Mitterer wrote:
>On Fri, 2026-12-25 at 09:52 +0400, Loganaden Velvindron wrote:
>> He appears to be a new developer and he is a debian maintainer and
>> not yet
>> a debian developer.
>
>I’ve just realised that it’s apparently no longer necessary[0] to
>actually have physically met some DD and got one’s identity verified.

Yikes.  As someone who had two separate Debian Developer applications 
languish twice since I first applied in the 1990s, I'm a little 
resentful that someone could become a DD so easily and then accept this 
kind of trash into such a widely-installed, privileged package without 
any consequences and without anyone even knowing who they really are.  
This is such obviously-obfuscated and/or low-quality code that I can't 
help but wonder if the maintainer was also an attacker here.

At the very least, this commit should have been split into separate 
functional patches.  Why is a syntax-checking patch touching logging?  
Why is it bringing in base64 and sha256?  Why is it changing how 
regular-expression matching is done?  Why is it changing how temporary 
files are created(!)?  Why is it (from my cursory reading) apparently 
changing the syntax of anacrontab without updating the anacrontab.5 man 
page?  How do I even use this new "feature"?

Why was it acceptable for all of this to be applied as one commit with a 
useless commit message?

The commit says "See bug#1120956", but I don't understand what complaint 
in the original bug report this patch is trying to solve.  It seems to 
be complaining that the user's /etc/anacrontab was broken because it 
contained "@weekly"?  Why is hashing a solution to that?  It's well 
beyond out-of-scope for anacron to be attempting to do cryptographic 
integrity-checking of the shell scripts it invokes.  Is that what this 
patch is trying to achieve?

Also, why use this weird base64 encoding for a SHA256 hash instead of 
the more usual lowercase hex?  Then users could use sha256sum instead of 
importing... wait, is there pathname being encoded into this "hash"??  
Why are we casually adding undocumented "parse_..." functions to 
privileged code in 2025, anyway?

*Really*?

-- 
Darsey Litzenberger <dlitz@...tz.net>
