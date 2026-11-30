X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/2
Message-ID: <291cc99a-535e-481d-9113-0461be11142e@cpansec.org>
Date: Mon, 30 Nov 2026 00:02:28 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-120362: Email::Address::XS versions before 1.06 for Perl allow injection of extra addresses when formatting a display name that contains "=?"
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-120362                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-120362

   Distribution:  Email-Address-XS
       Versions:  before 1.06
       MetaCPAN:  https://metacpan.org/dist/Email-Address-XS
       VCS Repo:  https://github.com/pali/Email-Address-XS


Email::Address::XS versions before 1.06 for Perl allow injection of
extra addresses when formatting a display name that contains "=?"

Description
-----------
Email::Address::XS versions before 1.06 for Perl allow injection of
extra addresses when formatting a display name that contains "=?".

The formatter treats any display name or group name containing "=?" as
an RFC 2047 encoded word and writes it without quoting or escaping. A
name such as "=? <admin@...mple.com>, x" is emitted as address-list
syntax.

An attacker who controls a display name passed to
format_email_addresses or format can add recipients to the formatted
address list.

Problem types
-------------
- CWE-116 Improper Encoding or Escaping of Output

Solutions
---------
Upgrade to Email-Address-XS 1.06 or later.

References
----------
https://metacpan.org/release/PALI/Email-Address-XS-1.06/changes
https://metacpan.org/release/PALI/Email-Address-XS-1.06/diff/PALI/Email-Address-XS-1.05

