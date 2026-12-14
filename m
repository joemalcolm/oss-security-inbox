X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/19
Message-ID: <f4c362f2-8226-48c4-bfb7-2766d71e5cb2@cpansec.org>
Date: Mon, 14 Dec 2026 22:00:52 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: File-Path versions before 2.21 for Perl (4 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-139841
   File::Path versions before 2.21 for Perl change the mode or owner of
   arbitrary files when a directory just created by make_path is
   replaced with a symlink

CVE-2026-139842
   File::Path versions before 2.21 for Perl allow CPU and memory
   exhaustion via a long path of many components in make_path

CVE-2026-139843
   File::Path versions before 2.21 for Perl allow memory exhaustion via
   a deeply nested directory tree in remove_tree

CVE-2026-139845
   File::Path versions from 2.12_008 before 2.21 for Perl block
   indefinitely in remove_tree when a directory is replaced with a
   symlink to a FIFO


========================================================================
CVE-2026-139841                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-139841

   Distribution:  File-Path
       Versions:  before 2.21
       MetaCPAN:  https://metacpan.org/dist/File-Path
       VCS Repo:  https://github.com/jkeenan/File-Path

   Distribution:  perl
       Versions:  through 5.45.5
       MetaCPAN:  https://metacpan.org/dist/perl
       VCS Repo:  https://github.com/Perl/perl5


File::Path versions before 2.21 for Perl change the mode or owner of
arbitrary files when a directory just created by make_path is replaced
with a symlink

Description
-----------
File::Path versions before 2.21 for Perl change the mode or owner of
arbitrary files when a directory just created by make_path is replaced
with a symlink.

File::Path creates and removes directory trees.

When given the chmod, owner or group options, make_path and mkpath
create each directory and then apply chown and chmod to its pathname,
with no check that it still names that directory.

A local user who can write to the parent directory can swap in a
symlink between the two steps, so a privileged caller changes the mode
or owner of the symlink's target.

Problem types
-------------
- CWE-363 Race Condition Enabling Link Following

Workarounds
-----------
Install File-Path 2.21 or later into your @INC include path, so it
takes precedence over the vulnerable core module shipped with Perl.

Solutions
---------
Upgrade to File-Path 2.21 or later.

References
----------
https://github.com/jkeenan/File-Path/commit/8c962f3b6c8f977c5909c5a27081723192f016ad.patch
https://metacpan.org/release/JKEENAN/File-Path-2.21/changes


========================================================================
CVE-2026-139842                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-139842

   Distribution:  File-Path
       Versions:  before 2.21
       MetaCPAN:  https://metacpan.org/dist/File-Path
       VCS Repo:  https://github.com/jkeenan/File-Path

   Distribution:  perl
       Versions:  through 5.45.5
       MetaCPAN:  https://metacpan.org/dist/perl
       VCS Repo:  https://github.com/Perl/perl5


File::Path versions before 2.21 for Perl allow CPU and memory
exhaustion via a long path of many components in make_path

Description
-----------
File::Path versions before 2.21 for Perl allow CPU and memory
exhaustion via a long path of many components in make_path.

File::Path creates and removes directory trees.

For a missing directory, make_path and mkpath recurse on the parent
before calling mkdir, and every level holds its own copy of the path. A
path longer than the system allows fails every lookup, so the recursion
runs once per component before the first mkdir fails. CPU time and
memory grow with the square of the path length.

An attacker who can supply a path to make_path can exhaust CPU and
memory with a single long path.

Problem types
-------------
- CWE-407 Inefficient Algorithmic Complexity

Workarounds
-----------
Install File-Path 2.21 or later into your @INC include path, so it
takes precedence over the vulnerable core module shipped with Perl.

Solutions
---------
Upgrade to File-Path 2.21 or later.

References
----------
https://github.com/jkeenan/File-Path/commit/a9e666e9cd563a8442622f6642f6900ffbecf000.patch
https://metacpan.org/release/JKEENAN/File-Path-2.21/changes


========================================================================
CVE-2026-139843                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-139843

   Distribution:  File-Path
       Versions:  before 2.21
       MetaCPAN:  https://metacpan.org/dist/File-Path
       VCS Repo:  https://github.com/jkeenan/File-Path

   Distribution:  perl
       Versions:  through 5.45.5
       MetaCPAN:  https://metacpan.org/dist/perl
       VCS Repo:  https://github.com/Perl/perl5


File::Path versions before 2.21 for Perl allow memory exhaustion via a
deeply nested directory tree in remove_tree

Description
-----------
File::Path versions before 2.21 for Perl allow memory exhaustion via a
deeply nested directory tree in remove_tree.

File::Path creates and removes directory trees.

At every directory level, remove_tree and rmtree keep the path from the
top of the tree to the current entry, once for messages and once as the
prefix passed to the next level. The walk uses chdir, so the system's
path length limit does not bound the depth, and memory grows with the
square of the depth.

A local user who can create directories in a tree that another process
removes can exhaust that process's memory.

Problem types
-------------
- CWE-407 Inefficient Algorithmic Complexity

Workarounds
-----------
Install File-Path 2.21 or later into your @INC include path, so it
takes precedence over the vulnerable core module shipped with Perl.

Solutions
---------
Upgrade to File-Path 2.21 or later.

References
----------
https://github.com/jkeenan/File-Path/commit/ead90237bde0d4fe842b3f9e7ebaaab7a4444421.patch
https://metacpan.org/release/JKEENAN/File-Path-2.21/changes


========================================================================
CVE-2026-139845                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-139845

   Distribution:  File-Path
       Versions:  from 2.12_008 before 2.21
       MetaCPAN:  https://metacpan.org/dist/File-Path
       VCS Repo:  https://github.com/jkeenan/File-Path

   Distribution:  perl
       Versions:  from 5.27.1 through 5.45.5
       MetaCPAN:  https://metacpan.org/dist/perl
       VCS Repo:  https://github.com/Perl/perl5


File::Path versions from 2.12_008 before 2.21 for Perl block
indefinitely in remove_tree when a directory is replaced with a symlink
to a FIFO

Description
-----------
File::Path versions from 2.12_008 before 2.21 for Perl block
indefinitely in remove_tree when a directory is replaced with a symlink
to a FIFO.

File::Path creates and removes directory trees.

When remove_tree or rmtree cannot chdir into an entry that lstat
reported as a directory, they open it by name to change its
permissions, and compare the handle with the lstat result only
afterwards. The open follows symlinks and blocks. If the entry was
replaced with a symlink to a FIFO after the lstat, the chdir fails and
the open waits for a writer.

A local user who can rename entries in a tree that another process
removes can hang that process.

Problem types
-------------
- CWE-367 Time-of-check Time-of-use (TOCTOU) Race Condition

Workarounds
-----------
Install File-Path 2.21 or later into your @INC include path, so it
takes precedence over the vulnerable core module shipped with Perl.

Solutions
---------
Upgrade to File-Path 2.21 or later.

References
----------
https://github.com/jkeenan/File-Path/commit/1cd7cbf8123054d6d360e2a7846a2b5d7a75b5f5.patch
https://metacpan.org/release/JKEENAN/File-Path-2.21/changes

