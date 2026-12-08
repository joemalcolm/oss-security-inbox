X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/14
Message-ID: <d0eb1196-2259-4e0b-9172-926bb63bc43c@cpansec.org>
Date: Tue, 8 Dec 2026 18:06:44 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: CPAN-InGit versions before 0.011 for Perl (3 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-144506
   CPAN::InGit::Server versions from 0.007 before 0.011 for Perl allow
   unauthenticated clients to exhaust memory by browsing a highly
   compressed distribution archive

CVE-2026-144507
   CPAN::InGit versions before 0.011 for Perl allow an upstream mirror
   to overwrite files outside the working tree via a .. path in its
   package index

CVE-2026-144508
   CPAN::InGit::Server versions from 0.006 before 0.011 for Perl allow
   unauthenticated clients to exhaust memory via letter-case variants of
   a commit id in the tree cache


========================================================================
CVE-2026-144506                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-144506

   Distribution:  CPAN-InGit
       Versions:  from 0.007 before 0.011
       MetaCPAN:  https://metacpan.org/dist/CPAN-InGit
       VCS Repo:  https://github.com/nrdvana/perl-CPAN-InGit


CPAN::InGit::Server versions from 0.007 before 0.011 for Perl allow
unauthenticated clients to exhaust memory by browsing a highly
compressed distribution archive

Description
-----------
CPAN::InGit::Server versions from 0.007 before 0.011 for Perl allow
unauthenticated clients to exhaust memory by browsing a highly
compressed distribution archive.

CPAN::InGit::Server is a Mojolicious controller that serves CPAN trees
from a git repository.

Browsing a distribution on a mirror branch downloads its archive from
the upstream and unpacks every member into memory, with no limit on
expanded size, member size or member count. An archive that fails to
unpack is not remembered, so each repeated request unpacks it again.

Problem types
-------------
- CWE-409 Improper Handling of Highly Compressed Data (Data
   Amplification)

Solutions
---------
Upgrade to CPAN-InGit 0.011 or later.

References
----------
https://metacpan.org/release/NERDVANA/CPAN-InGit-0.011/changes


========================================================================
CVE-2026-144507                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-144507

   Distribution:  CPAN-InGit
       Versions:  before 0.011
       MetaCPAN:  https://metacpan.org/dist/CPAN-InGit
       VCS Repo:  https://github.com/nrdvana/perl-CPAN-InGit


CPAN::InGit versions before 0.011 for Perl allow an upstream mirror to
overwrite files outside the working tree via a .. path in its package
index

Description
-----------
CPAN::InGit versions before 0.011 for Perl allow an upstream mirror to
overwrite files outside the working tree via a .. path in its package
index.

CPAN::InGit manages custom CPAN trees in git to pin versions for
projects.

When cpangit-add imports a distribution, the path column of the
upstream's 02packages.details.txt becomes the file name unchecked. With
the target branch checked out, set_path creates each directory and
writes the file in the working tree before libgit2 rejects the path, so
a path such as ../../.git/config replaces that file with bytes the
upstream serves.

A malicious upstream, or an attacker on the network path to an http://
upstream, can overwrite any file the operator can write, including
.git/config, where a planted setting runs commands on the next git
command.

Problem types
-------------
- CWE-22 Improper Limitation of a Pathname to a Restricted Directory
   ('Path Traversal')

Solutions
---------
Upgrade to CPAN-InGit 0.011 or later.

References
----------
https://metacpan.org/release/NERDVANA/CPAN-InGit-0.011/changes


========================================================================
CVE-2026-144508                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-144508

   Distribution:  CPAN-InGit
       Versions:  from 0.006 before 0.011
       MetaCPAN:  https://metacpan.org/dist/CPAN-InGit
       VCS Repo:  https://github.com/nrdvana/perl-CPAN-InGit


CPAN::InGit::Server versions from 0.006 before 0.011 for Perl allow
unauthenticated clients to exhaust memory via letter-case variants of a
commit id in the tree cache

Description
-----------
CPAN::InGit::Server versions from 0.006 before 0.011 for Perl allow
unauthenticated clients to exhaust memory via letter-case variants of a
commit id in the tree cache.

CPAN::InGit::Server is a Mojolicious controller that serves CPAN trees
from a git repository.

The server caches one tree with its parsed package index per URL. A
~commit URL matches the commit id in any letter case, and the cache is
keyed by the URL text, so each casing of one id adds an entry. The
cache was meant to be a 20-entry LRU, but the check for Tree::RB::XS
always fails, so no entry is ever evicted.

Problem types
-------------
- CWE-770 Allocation of Resources Without Limits or Throttling

Solutions
---------
Upgrade to CPAN-InGit 0.011 or later.

References
----------
https://metacpan.org/release/NERDVANA/CPAN-InGit-0.011/changes

