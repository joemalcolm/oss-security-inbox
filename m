X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/29/4
Message-ID: <2e6e1317e37b91ac0e6ce24d33ccc46a@ryanc.org>
Date: Tue, 29 Dec 2026 12:22:44 +0000
From: Ryan Castellucci <secure@...nc.org>
To: oss-security@...ts.openwall.com
Subject: Multiple terminal emulators: Kitty Graphics protocol size/existence oracle
Content-Type: text/plain; charset=utf-8

Multiple terminal emulators implement the kitty graphics protocol. The 
file-based image display option has a design error that allows it to be 
used as a file existence/size oracle. I have built a service that 
demonstrates this via SSH.

`ssh hoopsnake.rya.nc`

A sample report for kitty 0.48.2:

https://hoopsnake.rya.nc/r/Lqp9gNP9rRn5/#Knq5wpJKRC2hnjxxCf

This also is confirmed to work on wezterm, ghostty, and the latest 
version of kitty compiled from source.

The implementations vary in severity of the leak - more recent versions 
of kitty check a denylist both before and and after resolving symlinks, 
which prevents hardware enumeration, but this does not prevent, for 
example, discovery of web browsing history via the error oracle.

**I recommend restricting support for kitty's graphics protocol to `t=d` 
only, returning `EBADF:Failed to read image file` for `t=f`, `t=t`, and 
`t=s` so compliant clients fall back to inline `t=d`.**
View attachment "kitty_size.py" of type "text/x-python" (10733 bytes)

View attachment "kitty_dump.py" of type "text/x-python" (53392 bytes)

Download attachment "kitty_info_leak_github.pdf" of type "application/pdf" (173031 bytes)

Download attachment "kitty_still_leaks_github.pdf" of type "application/pdf" (187800 bytes)
