X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/18/4
Message-ID: <ayWbRIeYKE+rQx9R@256bit.org>
Date: Fri, 18 Dec 2026 21:44:52 +0100
From: Christian Brabandt <cb@...bit.org>
To: oss-security@...ts.openwall.com, Yee Cheng Chin <ychin.macvim@...il.com>, "T.J. Townsend" <tj@...k.me>, Ken Takata <ktakata65536@...il.com>, Jiaqi Zhou <zeertzjq@...look.com>, Dominique Pelle <dominique.pelle@...il.com>, mattn.jp@...il.com, sthen@...nbsd.org, adamw@...ebsd.org, James McCoy <jamessan@...essan.com>, Yegappan Lakshmanan <yegappanl@...il.com>, Doug Kearns <dougkearns@...il.com>, glepnir <glephunter@...il.com>, Daniel Horecki <morr@...r.pl>, Zdenek Dohnal <zdohnal@...hat.com>, Foxe Chen <chen.foxe@...il.com>
Subject: [vim-security] security advisories for Vim
Content-Type: text/plain; charset=utf-8

Hi,

The following vulnerabilities have been fixed in Vim patches 9.2.1540 - 9.2.1545,
all of those are of MEDIUM severity.

9.2.1540: CVE-2026-154491  Ex command execution via newline in tags file names in C omni-completion
  https://github.com/vim/vim/security/advisories/GHSA-hrrc-wp6p-3mc7

9.2.1541: CVE-2026-155334  out-of-bounds read in terminal OSC string handling
  https://github.com/vim/vim/security/advisories/GHSA-2x85-p3fc-4wmv

9.2.1542: CVE-2026-155335  out-of-bounds read via shared node reference in spell file
  https://github.com/vim/vim/security/advisories/GHSA-f3v7-jmv2-27hx

9.2.1543: CVE-2026-155336  out-of-bounds read and untrusted pointer dereference via spell file prefix tree
  https://github.com/vim/vim/security/advisories/GHSA-p5j4-cw3q-3rm2

9.2.1544: CVE-2026-155337  command injection via directory names in netrw menus
  https://github.com/vim/vim/security/advisories/GHSA-32ch-fj3c-5m5h

9.2.1545: CVE-2026-155333: command execution via directory name in Hare filetype detection
  https://github.com/vim/vim/security/advisories/GHSA-vm8h-xq7x-9f6x

Best,
Christian
-- 
Viele Menschen warten ihr Leben lang auf die Gelegenheit, auf ihre Art
gut zu sein.
		-- Friedrich Wilhelm Nietzsche
