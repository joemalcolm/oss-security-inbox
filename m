X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/4
Message-ID: <448a41c3-1693-4e01-a837-2e2c518d032d@thomas-ward.net>
Date: Fri, 25 Dec 2026 19:06:03 -0500
From: Thomas Ward <teward@...mas-ward.net>
To: oss-security@...ts.openwall.com, Sebastian Pipping <sebastian@...ping.org>, Michal Zalewski <lcamtuf@...edump.cx>
Cc: cschaez@...gle.com, team@...urity.debian.org, Hanno Böck <hanno@...eck.de>
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Hello.

On 12/24/26 17:56, Sebastian Pipping wrote:
> On 12/24/26 23:27, Michal Zalewski wrote:
>> ...
>
> Has anyone talked tu Ubuntu Security? They don't seem to have this
> reverted but still ship with "Add support for checking scripts"
> included.

I forwarded your email from yesterday (my time) to the Security email 
address at Canonical/Ubuntu and got a response at 4AM local time 
(UTC-5). The Ubuntu Security Team was aware of this and already working 
on releasing patches, and have made those available to fix this despite 
the holiday.

The Ubuntu Security Team released USN-9926-1 approximately 10 hours ago 
from the time of this email here - 
https://ubuntu.com/security/notices/USN-9926-1 - based on Security Team 
analysis only Ubuntu 26.10 is impacted (see related CVE 
https://ubuntu.com/security/CVE-2026-159651) and they have released a 
fixed package version that has removed the malicious changes.

The Ubuntu Security Team rapidly moved on this it seems within the past 
24 hours, as soon as it got forwarded to them. The CVE includes the 
backdoor information from this list 
(https://www.openwall.com/lists/oss-security/2026/12/24/12) and has 
already been patched in Ubuntu 26.10 on the -security pocket of the 
repositories.


Thomas Ward, CISSP
teward@...mas-ward.net
(and teward@...ntu.com)
