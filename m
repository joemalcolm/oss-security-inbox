X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/6
Message-ID: <e49e92a1-ae8a-4167-a49f-4d0be22072f5@cpansec.org>
Date: Tue, 15 Dec 2026 16:38:39 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Clone versions before 0.52 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-149919
   Clone versions before 0.52 for Perl copy perl-internal and XS
   extension magic to the clone, causing memory corruption and binding
   clones of %ENV and %SIG to the process

CVE-2026-151076
   Clone versions from 0.48_07 before 0.52 for Perl corrupt hash keys
   containing non-ASCII bytes when cloning a threads::shared hash


========================================================================
CVE-2026-149919                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149919

   Distribution:  Clone
       Versions:  before 0.52
       MetaCPAN:  https://metacpan.org/dist/Clone
       VCS Repo:  https://github.com/cpan-authors/Clone


Clone versions before 0.52 for Perl copy perl-internal and XS extension
magic to the clone, causing memory corruption and binding clones of
%ENV and %SIG to the process

Description
-----------
Clone versions before 0.52 for Perl copy perl-internal and XS extension
magic to the clone, causing memory corruption and binding clones of
%ENV and %SIG to the process.

Clone recursively copies Perl data structures.

clone copies nearly every type of magic from a value to its copy,
including magic that holds caches, internal pointers or process state.
A store into a clone of %ENV changes the process environment, and a
store into a clone of %SIG installs a signal handler. Magic holding
caches or internal pointers may cause out-of-bounds reads and writes.

 From version 0.48_03, extension magic with a dup callback is attached
to the copy with the original's data pointer, and the callback is
called with NULL parameters. Perl calls this callback only when it
copies an interpreter for a new thread. A callback that does nothing on
an unthreaded perl leaves both objects pointing at one C structure. A
callback that uses its parameters on a threaded perl dereferences NULL.

When two objects share a C structure, freeing either leaves the other
using freed memory, and the structure is freed a second time when that
one is destroyed.

Problem types
-------------
- CWE-416 Use After Free
- CWE-476 NULL Pointer Dereference

Solutions
---------
Upgrade to Clone 0.52 or later.

References
----------
https://github.com/cpan-authors/Clone/commit/18623b5602edb11490f6e09edbce6d3beab8b1a1.patch
https://github.com/cpan-authors/Clone/commit/ced8cab5bec14cf1e09d4b46e0de2d427908b395.patch
https://github.com/cpan-authors/Clone/commit/fcfe3136b51a96d958ef993623ec4fbb4ce5257f.patch
https://github.com/cpan-authors/Clone/commit/af14b142bf1b5553b8a74e3f2d80c0b046582677.patch
https://github.com/cpan-authors/Clone/commit/d844ea8456e730b20d2197e97b05febfbc0991da.patch
https://github.com/cpan-authors/Clone/commit/5f1c78f77643c2aea2ac02a0e96aed01234f407e.patch
https://metacpan.org/release/ATOOMIC/Clone-0.52/changes


========================================================================
CVE-2026-151076                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151076

   Distribution:  Clone
       Versions:  from 0.48_07 before 0.52
       MetaCPAN:  https://metacpan.org/dist/Clone
       VCS Repo:  https://github.com/cpan-authors/Clone


Clone versions from 0.48_07 before 0.52 for Perl corrupt hash keys
containing non-ASCII bytes when cloning a threads::shared hash

Description
-----------
Clone versions from 0.48_07 before 0.52 for Perl corrupt hash keys
containing non-ASCII bytes when cloning a threads::shared hash.

Clone recursively copies Perl data structures.

clone copies a threads::shared hash by iterating it through its tie,
where each entry holds its key as a scalar. It tests the entry with
HeKUTF8, which reads a byte of the key length in place of the key's
flags. On little-endian platforms the test is always true, so every key
is stored as UTF-8 without converting its bytes. From version 0.50 the
same applies to a tied hash nested past the recursion limit.

In the copy, a byte-string key with non-ASCII bytes becomes a different
key if those bytes are valid UTF-8, and malformed UTF-8 if not. Lookups
by the original keys miss, distinct keys can merge, and a malformed key
may be read past its end.

Problem types
-------------
- CWE-843 Access of Resource Using Incompatible Type ('Type Confusion')

Solutions
---------
Upgrade to Clone 0.52 or later.

References
----------
https://github.com/cpan-authors/Clone/commit/fab64f887154d9798632cf29161db171368dd120.patch
https://metacpan.org/release/ATOOMIC/Clone-0.52/changes

