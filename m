X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/5
Message-ID: <0532f3d3-460f-4a5d-8aff-433c8cf9d58e@cpansec.org>
Date: Sun, 29 Nov 2026 21:42:55 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-130488: PAGI::FastAPI versions from 1.0.0 before 1.4.0 for Perl serve requests without registered authentication or CSRF middleware in applications built with to_app
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-130488                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-130488

   Distribution:  PAGI-FastAPI
       Versions:  from 1.0.0 before 1.4.0
       MetaCPAN:  https://metacpan.org/dist/PAGI-FastAPI
       VCS Repo:  https://github.com/manwar/PAGI-FastAPI


PAGI::FastAPI versions from 1.0.0 before 1.4.0 for Perl serve requests
without registered authentication or CSRF middleware in applications
built with to_app

Description
-----------
PAGI::FastAPI versions from 1.0.0 before 1.4.0 for Perl serve requests
without registered authentication or CSRF middleware in applications
built with to_app.

add_middleware keeps middleware objects in a separate stack. These
include PAGI::Middleware classes such as Auth::Basic, and the CSRF
middleware that enable_csrf installs. to_app, the entry point the
documentation deploys with, never applies that stack, and nothing warns
that the middleware does not run. Middleware registered as a code
reference is unaffected.

A remote attacker can call protected routes without credentials and
forge cross-site state-changing requests.

Problem types
-------------
- CWE-306 Missing Authentication for Critical Functionality
- CWE-352 Cross-Site Request Forgery

Solutions
---------
Upgrade to PAGI-FastAPI 1.4.0 or later.

References
----------
https://metacpan.org/release/MANWAR/PAGI-FastAPI-v1.4.0/changes

