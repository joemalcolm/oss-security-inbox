X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/07/4
Message-ID: <a4f66655-f393-4242-a94b-de4358702316@beuc.net>
Date: Mon, 7 Dec 2026 22:17:48 +0100
From: Sylvain Beucler <beuc@...c.net>
To: oss-security@...ts.openwall.com
Subject: Re: p7zip 16.02, p7zip-project 17.x and old 7-Zip: six memory-safety bugs fixed silently upstream (CVE-2026-138296, CVE-2026-139947 to CVE-2026-139951)
Content-Type: text/plain; charset=utf-8

Hi,

On 07/12/2026 17:05, Sujit Jaunjal wrote:
> 7-Zip has fixed a number of memory-safety bugs over the years without
> an advisory or a CVE. p7zip 16.02, the Unix port that several
> distributions still ship

> Affected, verified with stock packages:
> - Debian 11 without its 7-Zip-based security update (p7zip
> 16.02+dfsg-8): checked for CVE-2026-138296 and CVE-2026-139950.

> Not affected:
> - Debian 11 and 12 with current security updates (p7zip there is built
> from 7-Zip 25/26).
I can comment a bit on this, as I prepared the transition for multiple 
Debian versions after their release.

2 blockers to fix p7zip vulnerabilities:
- dead upstream
- 7-Zip pushes one (1) commit per release
   https://github.com/ip7z/7zip/commits/main/
   so isolating patches is near-impossible.

Debian 13, during its development phase, had fully replaced p7zip with 
standard 7-Zip (which had gained Unix support since), but this required 
some fixes in reverse dependencies such as the file-roller GUI:
https://bugs.debian.org/cgi-bin/pkgreport.cgi?archive=both;include=subject%3A7zip;submitter=cacin%40allfreemail.net

For older dists, we eventually opted to replace p7zip with a recent 
7-Zip + compatibility patches to help unmodified old reverse dependencies:
https://salsa.debian.org/debian/p7zip/-/tree/debian/bookworm/debian/patches
https://salsa.debian.org/debian/p7zip/-/blob/debian/bookworm/debian/NEWS

I backported this down to Debian 9 with minimal effort:
https://deb.freexian.com/extended-lts/tracker/source-package/p7zip

0 complaints since May, so apparently we didn't break things :)

Cheers!
Sylvain
