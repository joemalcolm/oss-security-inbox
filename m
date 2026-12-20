X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/20/3
Message-ID: <223fcaec-d829-4638-a4c2-2dbf3bf85155@cpansec.org>
Date: Sun, 20 Dec 2026 19:59:53 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-151779: Cache::FileCache versions before 2.00 for Perl allow local users to run shell commands as the cache's user via file names planted in the cache directory
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-151779                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151779

   Distribution:  Cache-Cache
       Versions:  before 2.00
       MetaCPAN:  https://metacpan.org/dist/Cache-Cache


Cache::FileCache versions before 2.00 for Perl allow local users to run
shell commands as the cache's user via file names planted in the cache
directory

Description
-----------
Cache::FileCache versions before 2.00 for Perl allow local users to run
shell commands as the cache's user via file names planted in the cache
directory.

Cache::FileCache implements the Cache::Cache interface with entries
stored as files.

get_keys() lists every file in the namespace directory tree and reads
each one with a two-argument open(), so a file name ending in | runs as
a shell command. purge() and size() call get_keys(), as does every
set() on a Cache::SizeAwareFileCache with a max_size. By default the
cache is kept in the system temporary directory, and every directory in
it is created world-writable.

Any local user who can create a file in the cache tree can run commands
as the account that uses the cache.

Problem types
-------------
- CWE-78 Improper Neutralization of Special Elements used in an OS
   Command ('OS Command Injection')

Workarounds
-----------
For deployments that cannot upgrade to Cache-Cache 2.00, set cache_root
to a directory that only the cache's user can write to.

Solutions
---------
Upgrade to Cache-Cache 2.00 or later.

References
----------
https://metacpan.org/release/RJBS/Cache-Cache-2.00/changes

