X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/25
Message-ID: <CADk+mPCp-3sazUVzET7X4VVtzEGgDYeiAgo5BPHd+nXk=sXExA@mail.gmail.com>
Date: Tue, 1 Dec 2026 12:20:05 -0600
From: rgerhards@...scon.com
To: oss-security@...ts.openwall.com
Subject: Re: rsyslog: imuxsock can leak SCM_RIGHTS descriptors, enabling local file-descriptor exhaustion (GHSA-rj3v-jjhc-8vpf)
Content-Type: text/plain; charset=utf-8

Hello,

follow-up: the fix is merged and fixed packages are available.
Merged: https://github.com/rsyslog/rsyslog/pull/8149
GHSA-rj3v-jjhc-8vpf: fixed in 2026-12-01 daily stable
(https://github.com/rsyslog/rsyslog/security/advisories/GHSA-rj3v-jjhc-8vpf)

Regards,
the rsyslog security team
(sent automatically by the rsyslog release system)
