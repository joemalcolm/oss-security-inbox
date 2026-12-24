X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/7
Message-ID: <36f3401c-a8cf-47c8-922f-9c2c17bc9f2f@cpansec.org>
Date: Thu, 24 Dec 2026 00:52:05 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-149924: HTTP::Promise versions before 0.8.0 for Perl free the headers of a request still in use when cloning it to follow a redirect
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-149924                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149924

   Distribution:  HTTP-Promise
       Versions:  before 0.8.0
       MetaCPAN:  https://metacpan.org/dist/HTTP-Promise
       VCS Repo:  https://gitlab.com/deguest/HTTP-Promise


HTTP::Promise versions before 0.8.0 for Perl free the headers of a
request still in use when cloning it to follow a redirect

Description
-----------
HTTP::Promise versions before 0.8.0 for Perl free the headers of a
request still in use when cloning it to follow a redirect.

HTTP::Promise is an asynchronous HTTP client that returns promises.

HTTP::Promise::Headers keeps its header list in C memory held by
HTTP::XSHeaders extension magic. clone deep-copies the whole message,
then replaces the copy's headers with a fresh copy. With
Module::Generic before v1.9.0 and Clone 0.48_03 to 0.51, the deep copy
shares the original's C list, so replacing it frees the list the
original still uses.

send clones the request for each redirect, and follows redirects by
default. A server answering with a redirect leaves the caller's request
on freed memory, which is freed again when the request is destroyed. On
a threaded perl the redirect crashes the process.

Problem types
-------------
- CWE-416 Use After Free
- CWE-415 Double Free

Workarounds
-----------
For deployments that cannot upgrade HTTP-Promise, upgrade
Module-Generic to v1.9.0 or later.

Solutions
---------
Upgrade to HTTP-Promise v0.8.0 or later.

References
----------
https://metacpan.org/release/JDEGUEST/HTTP-Promise-v0.8.0/changes

