X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/18
Message-ID: <53f5eb54-74ba-43a3-a74d-510e2dfb4446@cpansec.org>
Date: Wed, 9 Dec 2026 18:05:51 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: HTTP-Message-Signature for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-147787
   HTTP::Message::Signature versions from 0.1.1 before 0.2.0 for Perl
   decompress a downloaded signatures directory without a size limit
   when verify_public_keys is enabled

CVE-2026-147788
   HTTP::Message::Signature versions before 0.2.1 for Perl include
   unescaped key ids from the Signature-Input header in error messages


========================================================================
CVE-2026-147787                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-147787

   Distribution:  HTTP-Message-Signature
       Versions:  from 0.1.1 before 0.2.0
       MetaCPAN:  https://metacpan.org/dist/HTTP-Message-Signature
       VCS Repo: https://github.com/robrwo/perl-HTTP-Message-Signature


HTTP::Message::Signature versions from 0.1.1 before 0.2.0 for Perl
decompress a downloaded signatures directory without a size limit when
verify_public_keys is enabled

Description
-----------
HTTP::Message::Signature versions from 0.1.1 before 0.2.0 for Perl
decompress a downloaded signatures directory without a size limit when
verify_public_keys is enabled.

HTTP::Message::Signature verifies HTTP Message Signatures (RFC 9421).

The directory is fetched from the host named in the request's
Signature-Agent header. With the non-default verify_public_keys option,
the response body is decoded according to its Content-Encoding and
passed to the directory's signature check before the
max_public_keys_json_size limit is applied.

This is an incomplete fix for CVE-2026-138259, which added the limit in
version 0.1.1.

A remote client can name a server that returns a small compressed
response which expands to exhaust the verifier's memory.

Problem types
-------------
- CWE-409 Improper Handling of Highly Compressed Data (Data
   Amplification)

Solutions
---------
Upgrade to HTTP-Message-Signature v0.2.0 or later.

References
----------
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/1b7c6f7ec7b30b1dcc680c89fb7dfa85a3d04e83.patch
https://metacpan.org/release/RRWO/HTTP-Message-Signature-v0.2.0/changes
https://www.cve.org/CVERecord?id=CVE-2026-138259


========================================================================
CVE-2026-147788                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-147788

   Distribution:  HTTP-Message-Signature
       Versions:  before 0.2.1
       MetaCPAN:  https://metacpan.org/dist/HTTP-Message-Signature
       VCS Repo: https://github.com/robrwo/perl-HTTP-Message-Signature


HTTP::Message::Signature versions before 0.2.1 for Perl include
unescaped key ids from the Signature-Input header in error messages

Description
-----------
HTTP::Message::Signature versions before 0.2.1 for Perl include
unescaped key ids from the Signature-Input header in error messages.

HTTP::Message::Signature verifies HTTP Message Signatures (RFC 9421).

When a signature's keyid is not found in the public keys, or does not
match the signature algorithm, the error message includes the keyid as
sent by the client. The error for a query-param component with multiple
values includes the parameter name in the same way.

A remote client can insert misleading text into logs that record these
errors.

Problem types
-------------
- CWE-117 Improper Output Neutralization for Logs

Solutions
---------
Upgrade to HTTP-Message-Signature v0.2.1 or later.

References
----------
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/c89b5251ae2675afbb895549e3176529ff8e3e02.patch
https://metacpan.org/release/RRWO/HTTP-Message-Signature-v0.2.1/changes

