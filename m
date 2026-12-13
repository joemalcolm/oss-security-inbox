X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/13/4
Message-ID: <d413cd31-c6f0-41d9-bfda-0a68e4f364e6@cpansec.org>
Date: Sun, 13 Dec 2026 23:23:50 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: TimeDate versions before 2.37 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-124547
   Date::Parse versions before 2.37 for Perl take quadratic time to
   strip nested parenthesised comments in str2time and strptime

CVE-2026-124548
   Date::Parse versions before 2.37 for Perl take quadratic time to
   parse a number followed by a long run of whitespace in str2time and
   strptime


========================================================================
CVE-2026-124547                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-124547

   Distribution:  TimeDate
       Versions:  before 2.37
       MetaCPAN:  https://metacpan.org/dist/TimeDate
       VCS Repo:  https://github.com/cpan-authors/TimeDate


Date::Parse versions before 2.37 for Perl take quadratic time to strip
nested parenthesised comments in str2time and strptime

Description
-----------
Date::Parse versions before 2.37 for Perl take quadratic time to strip
nested parenthesised comments in str2time and strptime.

Date::Parse parses date strings into time values.

Comments are stripped one innermost parenthesised group at a time, each
time rescanning from the start of the string. A run of nested opening
parentheses followed by as many closing ones is rescanned once per
level, so the time grows with the square of the nesting depth. Nothing
limits the length of the date string. The Date::Language parsers are
built from the same code.

An attacker who can supply a date string can exhaust CPU.

Problem types
-------------
- CWE-407 Inefficient Algorithmic Complexity

Workarounds
-----------
For deployments that cannot upgrade, reject date strings longer than
1024 characters before passing them to str2time or strptime.

Solutions
---------
Upgrade to TimeDate 2.37 or later.

References
----------
https://metacpan.org/release/ATOOMIC/TimeDate-2.36/source/lib/Date/Parse.pm
https://github.com/cpan-authors/TimeDate/commit/89aa50a5a2e3d673a1e1c9db8556d052a7f1e359.patch
https://metacpan.org/release/ATOOMIC/TimeDate-2.37/changes


========================================================================
CVE-2026-124548                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-124548

   Distribution:  TimeDate
       Versions:  before 2.37
       MetaCPAN:  https://metacpan.org/dist/TimeDate
       VCS Repo:  https://github.com/cpan-authors/TimeDate


Date::Parse versions before 2.37 for Perl take quadratic time to parse
a number followed by a long run of whitespace in str2time and strptime

Description
-----------
Date::Parse versions before 2.37 for Perl take quadratic time to parse
a number followed by a long run of whitespace in str2time and strptime.

Date::Parse parses date strings into time values.

The regex that matches a day before a month name has two \s*
quantifiers separated only by an optional ordinal suffix such as "st"
or "th". When a number is followed by a long run of whitespace and no
month name, the regex engine tries every split of the run between the
two quantifiers before failing, so the time grows with the square of
the run's length. Nothing limits the length of the date string. The
Date::Language parsers are built from the same code.

An attacker who can supply a date string can exhaust CPU.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Workarounds
-----------
For deployments that cannot upgrade, reject date strings longer than
1024 characters before passing them to str2time or strptime.

Solutions
---------
Upgrade to TimeDate 2.37 or later.

References
----------
https://metacpan.org/release/ATOOMIC/TimeDate-2.36/source/lib/Date/Parse.pm
https://github.com/cpan-authors/TimeDate/commit/41ff8dacdb701be89843aa30ef5770a50c7d1d77.patch
https://metacpan.org/release/ATOOMIC/TimeDate-2.37/changes

