X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/29/6
Message-ID: <28703f15-51e8-447a-93ca-13bb85fe92cb@cpansec.org>
Date: Sun, 29 Nov 2026 22:38:17 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: HTTP-Message-Signature for Perl (3 CVEs)
Content-Type: text/plain; charset=utf-8


CVE-2026-138257
   HTTP::Message::Signature versions before 0.0.4 for Perl do not limit
   the number of public keys read from a signatures directory

CVE-2026-138258
   HTTP::Message::Signature versions before 0.1.1 for Perl download
   public keys from a client-named host without a response size limit

CVE-2026-138259
   HTTP::Message::Signature versions from 0.1.0 before 0.1.1 for Perl
   decompress a downloaded signatures directory without a size limit


========================================================================
CVE-2026-138257                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-138257

   Distribution:  HTTP-Message-Signature
       Versions:  before 0.0.4
       MetaCPAN:  https://metacpan.org/dist/HTTP-Message-Signature
       VCS Repo: https://github.com/robrwo/perl-HTTP-Message-Signature


HTTP::Message::Signature versions before 0.0.4 for Perl do not limit
the number of public keys read from a signatures directory

Description
-----------
HTTP::Message::Signature versions before 0.0.4 for Perl do not limit
the number of public keys read from a signatures directory.

The directory is fetched from the host named in the request's
Signature-Agent header. Every key in it is decoded and kept, and verify
searches all of them for the signature's keyid.

A remote client can point the verifier at a directory holding a very
large number of keys, using memory and CPU for each request it
verifies.

Problem types
-------------
- CWE-770 Allocation of Resources Without Limits or Throttling

Solutions
---------
Upgrade to HTTP-Message-Signature v0.0.4 or later.

References
----------
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/32d707433c8079198da95e547940e7c3e3ce63e4.patch
https://metacpan.org/release/RRWO/HTTP-Message-Signature-v0.0.4/changes


========================================================================
CVE-2026-138258                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-138258

   Distribution:  HTTP-Message-Signature
       Versions:  before 0.1.1
       MetaCPAN:  https://metacpan.org/dist/HTTP-Message-Signature
       VCS Repo: https://github.com/robrwo/perl-HTTP-Message-Signature


HTTP::Message::Signature versions before 0.1.1 for Perl download public
keys from a client-named host without a response size limit

Description
-----------
HTTP::Message::Signature versions before 0.1.1 for Perl download public
keys from a client-named host without a response size limit.

To verify a request, the module fetches the signatures directory from
the host named in the Signature-Agent header. The default user agent
sets no maximum response size, so the whole response is read into
memory.

A remote client can send a signed request naming its own server, which
then returns an arbitrarily large response and exhausts the verifier's
memory.

Problem types
-------------
- CWE-770 Allocation of Resources Without Limits or Throttling

Solutions
---------
Upgrade to HTTP-Message-Signature v0.1.1 or later.

References
----------
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/c5f19544d6458e01e07d760c8481563a8b56b538.patch
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/e58ce6b710db6476c9dea4a69c06f945e906e791.patch
https://metacpan.org/release/RRWO/HTTP-Message-Signature-v0.1.1/changes


========================================================================
CVE-2026-138259                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-138259

   Distribution:  HTTP-Message-Signature
       Versions:  from 0.1.0 before 0.1.1
       MetaCPAN:  https://metacpan.org/dist/HTTP-Message-Signature
       VCS Repo: https://github.com/robrwo/perl-HTTP-Message-Signature


HTTP::Message::Signature versions from 0.1.0 before 0.1.1 for Perl
decompress a downloaded signatures directory without a size limit

Description
-----------
HTTP::Message::Signature versions from 0.1.0 before 0.1.1 for Perl
decompress a downloaded signatures directory without a size limit.

The directory is fetched from the host named in the request's
Signature-Agent header and decoded according to the response's
Content-Encoding, with no limit on the decoded size.

A remote client can name a server that returns a small compressed
response which expands to exhaust the verifier's memory.

Problem types
-------------
- CWE-409 Improper Handling of Highly Compressed Data (Data
   Amplification)

Solutions
---------
Upgrade to HTTP-Message-Signature v0.1.1 or later.

References
----------
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/7f04a8b182dc3677b5e878dd1331e82151a8be77.patch
https://github.com/robrwo/perl-HTTP-Message-Signature/commit/9218ac9fd60224301501eae4aebb4ffa3f9e7112.patch
https://metacpan.org/release/RRWO/HTTP-Message-Signature-v0.1.1/changes

