X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/29/2
Message-ID: <e26c0c133a40db90491b6cddb9a60918@cpansec.org>
Date: Mon, 28 Dec 2026 17:48:23 -0400
From: Timothy Legge <timlegge@...nsec.org>
To: Cve Announce <cve-announce@...urity.metacpan.org>, Oss Security <oss-security@...ts.openwall.com>
Subject: CVE-2026-160917: Net::SAML2 versions from 0.86 before 0.91 for Perl allow SAML authentication bypass via an IdP-signed element nested in a forged Assertion when part of the Response is encrypted
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-160917                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-160917

   Distribution:  Net-SAML2
       Versions:  from 0.86 before 0.91
       MetaCPAN:  https://metacpan.org/dist/Net-SAML2
       VCS Repo:  https://github.com/perl-net-saml2/perl-Net-SAML2


Net::SAML2 versions from 0.86 before 0.91 for Perl allow SAML
authentication bypass via an IdP-signed element nested in a forged
Assertion when part of the Response is encrypted

Description
-----------
Net::SAML2 versions from 0.86 before 0.91 for Perl allow SAML
authentication bypass via an IdP-signed element nested in a forged
Assertion when part of the Response is encrypted.

new_from_xml trusts an element when a Signature anywhere in the
Response references its ID and verification of that element succeeds.
Verification succeeds when any signature inside the element is valid,
so a forged Assertion carrying an IdP-signed element, such as in its
Advice, is trusted through a second Signature the IdP never made.

The check before decryption rejects that second Signature unless it or
the forged Assertion is encrypted. Decryption requires key_file, so
calls without key_file are not affected.

An attacker holding any element signed by the IdP, such as their own
Assertion or the IdP's signed metadata, can authenticate as any user.

Problem types
-------------
- CWE-347 Improper Verification of Cryptographic Signature

Solutions
---------
Upgrade to Net-SAML2 0.91 or later.

References
----------
https://metacpan.org/release/TIMLEGGE/Net-SAML2-0.91/changes
https://github.com/perl-net-saml2/perl-Net-SAML2/commit/0b5be7794f5b6b756dfb88e16fa7e1af1cf1d7c2.patch

Credits
-------
musicurgy, finder
Dylan Tirandaz of Thoughtful Lab, finder


