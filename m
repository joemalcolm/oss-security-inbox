X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/10
Message-ID: <63d0a984-f1c7-489c-a08b-ddc2c6751f11@apache.org>
Date: Thu, 17 Dec 2026 16:51:23 +0100
From: Giovanni Bechis <gbechis@...che.org>
To: oss-security@...ts.openwall.com
Subject: Apache SpamAssassin 4.0.3 released: fixes for 60 security issues
Content-Type: text/plain; charset=utf-8

Hello,

Apache SpamAssassin 4.0.3 has been released. It fixes 60 security issues, listed below. Every one is fixed in 4.0.3. Earlier releases are affected in the version ranges shown.

All users should upgrade to 4.0.3. Some distributions backport fixes to older packages, so check your distribution's advisories too.

Full details and links to each CVE record:
https://spamassassin.apache.org/security.html#4.0.3

Download: https://spamassassin.apache.org/downloads.html
Release date: 2026-12-17


== Code execution, privilege and file-safety issues ==

CVE-2026-92866   Code execution from rulesets that evade sa-update checks (4.0.0 - 4.0.2)
CVE-2026-133485  Code execution as root through one user's spamd preferences (3.4.2 - 4.0.2)
CVE-2026-133550  Code execution from crafted rule configuration files in sa-compile (3.4.0 - 4.0.2)
CVE-2026-133506  Installed rule files replaced through tampered DNS answers to sa-update (3.4.0 - 4.0.2)
CVE-2026-133529  sa-update plugin restriction bypassed by a rules channel (3.2.0 - 4.0.2)
CVE-2026-133962  spamd functions called through one user's preferences (3.4.0 - 4.0.2)
CVE-2026-134926  File writes with other users' groups or root's group when spamd is started as root (3.4.2 - 4.0.2)
CVE-2026-140458  World-writable user preference files after a failed AWL database open (3.0.0 - 4.0.2)
CVE-2026-117482  Path traversal in spamd --virtual-config-dir (3.0.0 - 4.0.2)

== Injection ==

CVE-2026-117480  SQL injection in spamd user preferences via user_scores_sql_custom_query (3.0.0 - 4.0.2)
CVE-2026-140344  SQL injection via the spamd user name with SQL preferences (3.0.0 - 4.0.2)
CVE-2026-117481  LDAP filter injection in spamd user preferences lookup (3.0.0 - 4.0.2)
CVE-2026-117484  spamc protocol header injection (3.0.0 - 4.0.2)
CVE-2026-134653  Regular expression injection from a crafted To header (3.0.0 - 4.0.2)
CVE-2026-134724  Regular expression injection from a crafted X-Spam-Prev- header (3.0.0 - 4.0.2)

== One spamd user affecting other users ==

CVE-2026-120392  Other users' welcomelists changed through one user's spamd preferences (3.0.0 - 4.0.2)
CVE-2026-120393  Other users' DNS lookups controlled through one user's spamd preferences (3.3.1 - 4.0.2)
CVE-2026-120395  Spam scoring of other users' mail changed through one user's spamd preferences (3.3.0 - 4.0.2)
CVE-2026-120396  Locking of shared databases changed through one user's spamd preferences (3.0.0 - 4.0.2)
CVE-2026-134738  Rules removed from other users' scans through one user's spamd preferences (3.4.3 - 4.0.2)

== Filtering and sender-authentication bypass ==

CVE-2026-120182  spamc delivers a message unscanned when spamd's reply is too large (3.0.0 - 4.0.2)
CVE-2026-134726  Spam scoring bypassed by a crafted MIME parameter with Perl Encode before 2.77 (4.0.2 only)
CVE-2026-141153  DNS blocklist and sender authentication bypass via crafted envelope addresses (3.0.2 - 4.0.2)
CVE-2026-145765  Forged mail matches DKIM welcomelist entries via a crafted DKIM signature (4.0.0 - 4.0.2)
CVE-2026-145774  Forged mail matches SPF welcomelist entries via crafted envelope addresses (4.0.0 - 4.0.2)

== Denial of service and resource exhaustion ==

spamd:
CVE-2026-116373  Denial of service in spamd with SSL enabled (3.0.0 - 4.0.2)
CVE-2026-138548  Denial of service in spamd from hosts outside --allowed-ips (3.0.0 - 4.0.2)
CVE-2026-150048  Excessive spamd processing time from crafted Message-ID headers (3.0.0 - 4.0.2)

Scan time limits:
CVE-2026-120193  Scan time limits bypassed by crafted headers (3.4.0 - 4.0.2)
CVE-2026-134736  Scan time limits reached through DNS lookups for crafted headers (3.3.0 - 4.0.2)

Excessive scan time from crafted headers:
CVE-2026-115944  Crafted header fields (4.0.0 - 4.0.2)
CVE-2026-118362  Crafted Received headers (3.0.0 - 4.0.2)
CVE-2026-118416  A crafted Received header (3.0.2 - 4.0.2)
CVE-2026-134621  A crafted Received header (3.0.0 - 4.0.2)
CVE-2026-138680  Crafted Received headers (3.0.0 - 4.0.2)
CVE-2026-118473  A crafted address header (4.0.0 - 4.0.2)
CVE-2026-134723  A crafted address header (3.3.0 - 4.0.2)
CVE-2026-138601  Crafted address headers (4.0.0 - 4.0.2)
CVE-2026-137712  Crafted From and Reply-To headers (4.0.0 - 4.0.2)
CVE-2026-119454  A crafted header (3.1.2 - 4.0.2)
CVE-2026-119455  Crafted headers (3.1.2 - 4.0.2)
CVE-2026-119456  A crafted header (3.1.2 - 4.0.2)
CVE-2026-138116  Crafted headers (4.0.0 - 4.0.2)
CVE-2026-120181  A crafted MIME part header (4.0.2 only)
CVE-2026-137332  A crafted MIME part header (3.1.0 - 4.0.2)

Excessive scan time from crafted content:
CVE-2026-115939  Crafted content (3.0.0 - 4.0.2)
CVE-2026-120183  Crafted quoted-printable content (3.0.0 - 4.0.2)
CVE-2026-118980  A crafted attachment with ExtractText (4.0.0 - 4.0.2)
CVE-2026-119464  A crafted HTML attribute (4.0.0 - 4.0.2)
CVE-2026-120137  A crafted HTML style (3.2.0 - 4.0.2)
CVE-2026-138587  An HTML meta refresh tag (4.0.0 - 4.0.2)

Excessive memory, CPU, DNS or other resource use:
CVE-2026-92875   Excessive CPU/memory from UTF-16 text parts (3.4.2 - 4.0.2)
CVE-2026-134737  Excessive scan time and memory from crafted links (3.0.0 - 4.0.2)
CVE-2026-137282  Excessive memory from a crafted HTML message (3.2.0 - 4.0.2)
CVE-2026-137808  Excessive memory from crafted messages (3.4.2 - 4.0.2)
CVE-2026-138233  Excessive memory from crafted address headers (3.0.0 - 4.0.2)
CVE-2026-138234  Excessive memory from crafted From headers (4.0.2 only)
CVE-2026-138228  Excessive DNS queries from a crafted message (3.0.0 - 4.0.2)
CVE-2026-138260  Excessive resource use from nested MIME parts (3.4.3 - 4.0.2)
CVE-2026-117483  Denial of service in the OLEVBMacro plugin (3.4.3 - 4.0.2)


== Mitigations ==

Upgrading to 4.0.3 is the fix. Until you can upgrade, the project's general hardening guidance applies:

- Run sa-update regularly and keep GPG verification enabled.
- Do not use sa-update --allowplugins.
- Run spamd with least privilege and restrict which hosts can connect (--allowed-ips).
- Keep the default scan time and size limits.
- Protect stored data such as SQL/LDAP user preferences and Bayes/AWL databases.

Regards,
Giovanni Bechis
on behalf of the Apache SpamAssassin Project
-- 
Giovanni Bechis
V.P. Apache SpamAssassin
gbechis@...che.org

