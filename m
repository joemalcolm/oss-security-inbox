X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/1
Message-ID: <71609fb81b6bc4d303d5f6f2f7dbc698@cpansec.org>
Date: Tue, 15 Dec 2026 22:29:08 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: Net::SAML2 versions from 0.86 before 0.90 for Perl allow SAML authentication bypass via a forged Assertion inside the Signature element of a signed Response
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-151127                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151127

   Distribution:  Net-SAML2
       Versions:  from 0.86 before 0.90
       MetaCPAN:  https://metacpan.org/dist/Net-SAML2
       VCS Repo:  https://github.com/perl-net-saml2/perl-Net-SAML2


Net::SAML2 versions from 0.86 before 0.90 for Perl allow SAML
authentication bypass via a forged Assertion inside the Signature
element of a signed Response

Description
-----------
Net::SAML2 versions from 0.86 before 0.90 for Perl allow SAML
authentication bypass via a forged Assertion inside the Signature
element of a signed Response.

The enveloped-signature transform removes the Signature element before
the digest is computed, so nothing inside it is signed. new_from_xml
takes the first Assertion in document order under the signed Response,
including one inside its Signature, such as in a ds:Object.

An attacker holding one Response signed by the IdP can add an Assertion
to its Signature and authenticate as any user.

Problem types
-------------
- CWE-347 Improper Verification of Cryptographic Signature

Solutions
---------
Upgrade to Net-SAML2 0.90 or later.

References
----------
https://metacpan.org/release/TIMLEGGE/Net-SAML2-0.90/changes
https://github.com/perl-net-saml2/perl-Net-SAML2/commit/e28e9e588d3e72e5bd627c4f741b0c1ffbab14bc.patch

Credits
-------
Lin Ao of CALab, finder
