X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/1
Message-ID: <20261231161306.1215278d@gmail.com>
Date: Thu, 31 Dec 2026 16:13:06 -0600
From: Aaron Rainbolt <arraybolt3@...il.com>
To: oss-security@...ts.openwall.com
Cc: arraybolt3@...eup.net
Subject: Northstar, abuse of supply chain infrastructure, and social engineering tactics against multiple Linux distributions
Content-Type: text/plain; charset=utf-8

I think most of us here who pay attention to Linux happenings in
general already know what's happening here, but in case some of us are
living under a rock, I figured it was worth bringing here.

Recently a largely LLM-vibe-coded web browser named Northstar [1]
(previously also known as Nordstjernen but that name seems to have been
dropped) has popped up. This in and of itself is no big news, people
vibecode things all the time. What is concerning is some of the tactics
the browser's author has been using against major open-source
infrastructure in an attempt to get their browser as widely available
as possible:

* At least two major threads on debian-devel have appeared regarding
  the browser [2] [3], in both of which the developer has been
  **extremely** (it's hard to overstate just how extremely) pushy at
  trying to get someone, anyone, to allow the browser to be packaged
  for Debian and placed into the official repos. This has included
  accusing the Linux kernel's ext4 filesystem maintainer of
  semi-malicious behavior in response to a security review they
  produced [4], repeatedly inferring that accepting the browser into
  the distribution is a moral obligation [5] [6], and potentially
  offering to bribe Debian developers into helping them [9], seemingly
  all to try to get their browser used by as many people as possible
  [7].
* Despite this, they (at least initially) displayed a serious lack of
  ability to create a secure product, as the ext4 filesystem maintainer
  pointed out quite powerfully [8].
* At the same time, they began pressuring Fedora into accepting the
  browser [10]. Apparently they have done similar things with Arch,
  however the Arch mailing list interface is down right now so I can't
  find a link to it.
* They intend to abuse popular programming package managers (Node's NPM,
  Python's PyPI, and Rust's crates.io) to act as distribution
  mechanisms for the browser. [11]

LWN did an article about some of these happenings [12], but some of
them are recent (as in, happened today) developments.

Given that web browsers have access to almost everything you could ever
know about a human in 2027 and often can be used to compromise
everything they use, this is, to state it gently, alarming. While I
haven't seen anyone find a backdoor in the browser *yet*, that doesn't
mean one won't be introduced later, that doesn't mean one is even
needed given that the browser appears to be about as secure as a spider
web acting as a front door, and that doesn't mean one won't be found
eventually (given that the browser is hundreds of thousands of lines
long).

If you are maintaining an operating system or distribution thereof, and
are interacting with Northstar and its developers, I would encourage
some level of caution. The world has seen these patterns of insistence
with at least two large-scale social engineering attacks (xz-utils and
anacron), and while this isn't an exact analog to either of them, the
similarities are there.

Stay safe, and happy new year everyone :)

[1] https://github.com/nordstjernen-web/northstar-web-browser
[2] https://lists.debian.org/debian-devel/2026/10/msg00114.html
[3] https://lists.debian.org/debian-devel/2026/12/msg00427.html
[4] https://lists.debian.org/debian-devel/2026/10/msg00226.html
[5] https://lists.debian.org/debian-devel/2026/12/msg00550.html
[6] https://lists.debian.org/debian-devel/2026/12/msg00529.html
[7] https://lists.debian.org/debian-devel/2026/10/msg00116.html
[8] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1142659
[9] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1142659
[10]
https://lists.fedoraproject.org/archives/list/devel@lists.fedoraproject.org/thread/N6EEYZA6Y5VSUE2GTDFOHRLGEATOJHP2/
[11] https://lists.debian.org/debian-devel/2026/12/msg00530.html
[12] https://lwn.net/Articles/1102738/

Content of type "application/pgp-signature" skipped
