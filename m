X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/11
Message-ID: <20261217180913.4e283c3b@atlas-11>
Date: Thu, 17 Dec 2026 18:09:13 +0000
From: Denis Ovsienko <denis@...ienko.info>
To: oss-security@...ts.openwall.com
Subject: Fw: [racktables-users] RackTables 0.22.1 fixes CVE-2026-74910, please upgrade
Content-Type: text/plain; charset=utf-8



Begin forwarded message:

Date: Thu, 17 Dec 2026 18:00:39 +0000
From: Denis Ovsienko <dmarc-noreply@...elists.org>
To: racktables-users <racktables-users@...elists.org>
Subject: [racktables-users] RackTables 0.22.1 fixes CVE-2026-74910,
please upgrade


Hello all.

RackTables 0.22.1 has been published.  The main point of this release
is the fix for CVE-2026-74910, which is a vulnerability that in
specific web server configurations allows an attacker to inject PHP
code into RackTables.  The simplest workaround for this vulnerability
is to remove wwwroot/inc/install.php from the web server after the
installation.  Please do that now and plan a routine upgrade to release
0.22.1 even if your web server configuration is not affected.

The initial proof-of-concept exploit was provided by Aleksandar
Djordjevic through a responsible disclosure.  Subsequent analysis of a
different (weaponised) exploit of the same vulnerability was performed
by Julien (JaXX) Banchet - CUSAE SAS.  Based on my analysis of the
exploits and my knowledge of the software and its potential use cases,
I have assigned CVSS score 9.9 (critical) to CVE-2026-74910.  This is
consistent with the standard method of considering the worst-case
scenario.

Also please note that other vulnerabilities exist in RackTables,
including XSS and XSRF, and these have not been fixed yet.  I may be
able to address these other vulnerabilities later if I have time.
Meanwhile the simplest workarounds for these other vulnerabilities
would be:

* to disable access to RackTables web interface from untrusted networks,
* to disable access to RackTables web interface by untrusted users, and
* to use RackTables web interface from a dedicated separate web browser
  (not just a different tab or a different window).

Complete details of CVE-2026-74910 are available at [1].  If you have
not used cve.org before, please mind that it does not display complete
details about CVEs in the HTML representation.  To see the complete
details of a CVE, the user needs to look at the source .json file
(labelled "View JSON" at the time of this writing).  Many other web
sites that copy data from cve.org tend to copy the HTML representation
(or a subset thereof) only.  If you need the complete original version
with all details, it is in the JSON representation only.

Pre-release testing of RackTables 0.22.1 was done using Ubuntu 26.04
(PHP 8.5.4 and MariaDB 11.8.6).  The complete change log section for
this release is as follows:
-----------------------------------------------------------------
CVE-2026-74910: Fix an RCE via init_config().
bugfix: squelch some warnings with PHP 8.0 (GH #280 by Dirk Meyer)
bugfix: fix warnings from shellcheck 0.9.0 in git-commit
bugfix: remove assertions that broke on PHP >= 8.0
bugfix: fix searching for colon-separated WWN addresses (Mantis#2083)
bugfix: Reuse array_first() and array_last() in PHP >= 8.5.0.
update: use PHP namespaces for SimpleSAMLphp (GH #284 by Jacob LeMire)
update: upgrade CodeMirror to 5.65.21
update: manage database mutexes in a more portable way
-----------------------------------------------------------------

Cheers.

1: https://www.cve.org/CVERecord?id=CVE-2026-74910

-- 
    Denis Ovsienko



-- 
    Denis Ovsienko
