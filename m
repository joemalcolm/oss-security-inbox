X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/24
Message-ID: <CAH5Fz2HddPoqdhTxyCPE_UidGLq+XvgYX8AGxS2tiE9wVJKvag@mail.gmail.com>
Date: Thu, 24 Dec 2026 14:38:19 -0800
From: Shmulik Cohen <shmulik@...iro.com>
To: oss-security@...ts.openwall.com
Subject: Re: backdoor in upstream anacron since Dec 2025
Content-Type: text/plain; charset=utf-8

Hi,

Two additions for anyone checking systems.

1. The trigger file does not stay at 4096 bytes. After the hash matches,
anacron appends mail headers, a Message-ID line with the base64 hash, and
the payload text to the same file. I tested the amd64 binaries from Debian
2.3-53 and Ubuntu 2.3-50ubuntu1 with the hash replaced by one for a
harmless payload, and the file ended up at about 4300 bytes. If the payload
prints anything, the output overwrites the start of the file, so hashing
the first 4096 bytes can fail too.

For the real payload, the line to search for would be:

grep -laF 'Message-ID:1_LbOyJPOl_kNlU008ZLv4k_Uym-q9aY08ZfuTlk0B0='
/tmp/anacron-*

The attacker owns the file and can delete it, so no match does not rule out
use.

2. The Ubuntu 26.10 desktop manifest and the 27.04 daily desktop manifest
both list anacron 2.3-50ubuntu1, so it is installed by default there.
Raspbian testing also ships an affected 2.3-53 (armhf).

Shmulik
Apiiro

