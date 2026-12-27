X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/27/2
Message-ID: <azGWrxzW8p2SnoiY@256bit.org>
Date: Sun, 27 Dec 2026 23:52:31 +0100
From: Christian Brabandt <cb@...bit.org>
To: oss-security@...ts.openwall.com
Subject: [vim-security] security advisories for Vim
Content-Type: text/plain; charset=utf-8

Hi,

The following vulnerabilities have been fixed in Vim patches 9.2.1606 - 9.2.1611.
All of those are of MEDIUM severity, except 9.2.1608 which is HIGH.

9.2.1606: CVE-2026-160590  [MEDIUM] code injection when opening a Ruby file
  https://github.com/vim/vim/security/advisories/GHSA-7xr8-23mp-36rv

9.2.1607: CVE-2026-160589  [MEDIUM] code injection when opening a cucumber feature file
  https://github.com/vim/vim/security/advisories/GHSA-jph8-cmhh-37fc

9.2.1608: CVE-2026-160591  [HIGH] key codes can be set from a modeline, leading to command execution
  https://github.com/vim/vim/security/advisories/GHSA-f7c2-f595-5frh

9.2.1609: CVE-2026-160592  [MEDIUM] command execution via backticks in a directory name
  https://github.com/vim/vim/security/advisories/GHSA-jjw7-3x6c-rj82

9.2.1610: CVE-2026-160593  [MEDIUM] command injection via remote and marked file names in netrw
  https://github.com/vim/vim/security/advisories/GHSA-fp5m-83jm-j4j8

9.2.1611: CVE-2026-160641  [MEDIUM] code execution via gf on a crafted Vim import line
  https://github.com/vim/vim/security/advisories/GHSA-5q3g-mrj2-w34q

Best,
Christian
