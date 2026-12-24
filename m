X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/9
Message-ID: <80a44e8d-8d55-48ba-b5ed-61c71c811f6e@cpansec.org>
Date: Thu, 24 Dec 2026 00:57:26 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-158693: URI::Template versions from 0.14_01 before 0.25 for Perl allow checks on template values to be bypassed via NFKC normalization before percent-encoding
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-158693                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-158693

   Distribution:  URI-Template
       Versions:  from 0.14_01 before 0.25
       MetaCPAN:  https://metacpan.org/dist/URI-Template
       VCS Repo:  http://github.com/bricas/uri-template


URI::Template versions from 0.14_01 before 0.25 for Perl allow checks
on template values to be bypassed via NFKC normalization before
percent-encoding

Description
-----------
URI::Template versions from 0.14_01 before 0.25 for Perl allow checks
on template values to be bypassed via NFKC normalization before
percent-encoding.

URI::Template expands URI templates (RFC 6570).

Variable values and list elements are NFKC-normalized before they are
percent-encoded. A character with an ASCII compatibility form is
emitted as that ASCII text, not as its percent-encoded UTF-8 octets.
U+2025 expands to "..", and fullwidth letters expand to ASCII letters.
RFC 6570 has no such step.

An application that checks a value and then expands it sends a
different value from the one it checked. An attacker can get "..", a
reserved name or another user's identifier past a check that rejects
them.

Problem types
-------------
- CWE-180 Incorrect Behavior Order: Validate Before Canonicalize

Solutions
---------
Upgrade to URI-Template 0.25 or later.

References
----------
https://github.com/bricas/uri-template/commit/41fd88cb2631e738c7aeaa56fd9be520bedf0cc7.patch
https://metacpan.org/release/BRICAS/URI-Template-0.25/changes
https://datatracker.ietf.org/doc/html/rfc6570#section-1.6

