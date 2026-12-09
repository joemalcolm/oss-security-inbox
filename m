X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/13
Message-ID: <51e3b8d4-fac4-41e3-bee9-e5bb9fb43a47@cpansec.org>
Date: Wed, 9 Dec 2026 17:46:39 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-123098: Time::Zone versions from 2.34_02 before 2.36 for Perl pass any zone name containing a slash to the C library as TZ, so a zone naming a FIFO or device blocks the process in tz_offset
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-123098                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-123098

   Distribution:  TimeDate
       Versions:  from 2.34_02 before 2.36
       MetaCPAN:  https://metacpan.org/dist/TimeDate
       VCS Repo:  https://github.com/cpan-authors/TimeDate


Time::Zone versions from 2.34_02 before 2.36 for Perl pass any zone
name containing a slash to the C library as TZ, so a zone naming a FIFO
or device blocks the process in tz_offset

Description
-----------
Time::Zone versions from 2.34_02 before 2.36 for Perl pass any zone
name containing a slash to the C library as TZ, so a zone naming a FIFO
or device blocks the process in tz_offset.

Time::Zone provides miscellaneous time zone manipulation routines.

tz_offset and tz2zone take such a name as an IANA time zone name, set
the TZ environment variable to it and call tzset. The C library opens a
TZ value that starts with "/" as a zone file, so a FIFO or blocking
device hangs the process inside tzset. The zone argument of Date::Parse
str2time and strptime reaches tz_offset too.

Problem types
-------------
- CWE-73 External Control of File Name or Path

Workarounds
-----------
For deployments that cannot upgrade to 2.36, reject zone names that
contain "/" unless they match
^[A-Za-z][A-Za-z0-9_+-]*(/[A-Za-z][A-Za-z0-9_+-]*)+$ before passing
them to tz_offset, tz2zone, str2time or strptime.

Solutions
---------
Upgrade to TimeDate 2.36 or later.

References
----------
https://metacpan.org/release/ATOOMIC/TimeDate-2.35/source/lib/Time/Zone.pm
https://github.com/cpan-authors/TimeDate/commit/82a93a7f36e63afb34417b9a2ca24bd18f734795.patch
https://github.com/cpan-authors/TimeDate/commit/9da4290167f334d391ac6b01ed7d0a58505e793f.patch
https://metacpan.org/release/ATOOMIC/TimeDate-2.36/changes
https://github.com/cpan-authors/TimeDate/security/advisories/GHSA-978p-9q5g-2633

