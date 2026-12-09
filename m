X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/17
Message-ID: <82e97444-d047-455d-83fd-fbdc8aad7a0c@cpansec.org>
Date: Wed, 9 Dec 2026 18:00:37 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Mojo-OAuth2 versions before 0.002 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-145688
   Mojo::OAuth2::Tokens versions before 0.002 for Perl send the bearer
   access token to HTTP proxies in the CONNECT request of the user agent
   from ua

CVE-2026-145689
   Mojo::OAuth2::Metadata versions before 0.002 for Perl stop refreshing
   the JSON Web Key Set after one failed fetch, so signing keys the
   provider removed stay trusted


========================================================================
CVE-2026-145688                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-145688

   Distribution:  Mojo-OAuth2
       Versions:  before 0.002
       MetaCPAN:  https://metacpan.org/dist/Mojo-OAuth2
       VCS Repo:  https://github.com/Leont/mojo-oauth2


Mojo::OAuth2::Tokens versions before 0.002 for Perl send the bearer
access token to HTTP proxies in the CONNECT request of the user agent
from ua

Description
-----------
Mojo::OAuth2::Tokens versions before 0.002 for Perl send the bearer
access token to HTTP proxies in the CONNECT request of the user agent
from ua.

Mojo::OAuth2::Tokens represents an OAuth2 token response.

The user agent returned by ua adds the Authorization header to every
request whose origin matches a configured origin. Mojo::UserAgent
builds the CONNECT request for an https:// request through an HTTP
proxy from the target URL, so that request matches too, and the token
reaches the proxy before TLS is set up.

A proxy operator, or anyone who can read the connection to the proxy,
gets the access token and can call the API as the user until it
expires.

Problem types
-------------
- CWE-201 Insertion of Sensitive Information Into Sent Data

Solutions
---------
Upgrade to Mojo-OAuth2 0.002 or later.

References
----------
https://metacpan.org/release/LEONT/Mojo-OAuth2-0.002/changes


========================================================================
CVE-2026-145689                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-145689

   Distribution:  Mojo-OAuth2
       Versions:  before 0.002
       MetaCPAN:  https://metacpan.org/dist/Mojo-OAuth2
       VCS Repo:  https://github.com/Leont/mojo-oauth2


Mojo::OAuth2::Metadata versions before 0.002 for Perl stop refreshing
the JSON Web Key Set after one failed fetch, so signing keys the
provider removed stay trusted

Description
-----------
Mojo::OAuth2::Metadata versions before 0.002 for Perl stop refreshing
the JSON Web Key Set after one failed fetch, so signing keys the
provider removed stay trusted.

Mojo::OAuth2::Metadata holds the metadata of an OAuth2 service,
including the keys that validate its tokens.

The refresh timer re-arms itself in a catch handler declared with an
empty signature. Mojo::Promise passes the rejection reason to that
handler, so it dies before re-arming, and a single connection error,
timeout or TLS failure ends refresh for the life of the process.
validate_token keeps using the last key set fetched.

An attacker holding a signing key the provider removed, for example
after a compromise, can keep forging tokens that validate.

Problem types
-------------
- CWE-324 Use of a Key Past its Expiration Date

Solutions
---------
Upgrade to Mojo-OAuth2 0.002 or later.

References
----------
https://metacpan.org/release/LEONT/Mojo-OAuth2-0.002/changes

