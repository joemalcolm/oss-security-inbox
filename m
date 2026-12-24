X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/20
Message-ID: <ay2LfOtn-CHQtee3@eldamar.lan>
Date: Thu, 24 Dec 2026 22:15:40 +0100
From: Salvatore Bonaccorso <carnil@...ian.org>
To: oss-security@...ts.openwall.com
Cc: team@...urity.debian.org
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Hi Charlie,

On Thu, Dec 24, 2026 at 07:59:00AM +0000, Charlie Schaezlein wrote:
> Hello,
> 
> During an audit of Debian packages, we discovered a backdoor in anacron
> affecting versions 2.3-46 through 2.3-53. This backdoor allows an attacker
> to run a 4KB payload matching a specific sha256 hash as root. The specific
> payload is unknown, but presumably is a stager that runs additional code.

FYI: While still not known what the specific payload would be, we have
reverted the introduced code with:
https://salsa.debian.org/debian/anacron/-/commit/1a02eb9a1b1adfa23c789dfcfadab5324d498ad7
(and released the version)

Regards,
Salvatore
