X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/5
Message-ID: <6c17be62-8d57-4037-9f2c-b9a34d4ac610@cpansec.org>
Date: Sat, 26 Dec 2026 15:13:51 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-160301: Catalyst::Plugin::CSRFToken versions from 1.001 before 1.100 for Perl expose a stable CSRF token to a BREACH compression oracle
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-160301                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-160301

   Distribution:  Catalyst-Plugin-CSRFToken
       Versions:  from 1.001 before 1.100
       MetaCPAN: https://metacpan.org/dist/Catalyst-Plugin-CSRFToken
       VCS Repo: https://github.com/jjn1056/Catalyst-Plugin-CSRFToken


Catalyst::Plugin::CSRFToken versions from 1.001 before 1.100 for Perl
expose a stable CSRF token to a BREACH compression oracle

Description
-----------
Catalyst::Plugin::CSRFToken versions from 1.001 before 1.100 for Perl
expose a stable CSRF token to a BREACH compression oracle.

Catalyst::Plugin::CSRFToken provides CSRF protection for Catalyst
applications.

csrf_token generates one token per session and form ID and returns the
same value on every call for that token's lifetime. When a response
carrying the token also echoes attacker-controlled input and is
compressed, the chosen values and the resulting compressed lengths form
a BREACH oracle.

An attacker able to query it can recover the token and pass the CSRF
check.

Problem types
-------------
- CWE-204 Observable Response Discrepancy
- CWE-352 Cross-Site Request Forgery (CSRF)

Solutions
---------
Upgrade to Catalyst-Plugin-CSRFToken 1.100 or later.

References
----------
https://metacpan.org/release/JJNAPIORK/Catalyst-Plugin-CSRFToken-1.100/changes

