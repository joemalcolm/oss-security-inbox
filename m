X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/15
Message-ID: <2822d692-ac17-4a44-a2f2-a03e9d7ea709@cpansec.org>
Date: Sat, 26 Dec 2026 22:29:29 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Email-MIME-ContentType versions before 1.029 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8


CVE-2026-120614
   Email::MIME::ContentType versions from 1.023 before 1.029 for Perl
   allow CPU exhaustion via long parameter values when building headers

CVE-2026-120617
   Email::MIME::ContentType versions before 1.029 for Perl allow CPU
   exhaustion via headers with many parameters


========================================================================
CVE-2026-120614                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-120614

   Distribution:  Email-MIME-ContentType
       Versions:  from 1.023 before 1.029
       MetaCPAN:  https://metacpan.org/dist/Email-MIME-ContentType
       VCS Repo:  https://github.com/rjbs/Email-MIME-ContentType


Email::MIME::ContentType versions from 1.023 before 1.029 for Perl
allow CPU exhaustion via long parameter values when building headers

Description
-----------
Email::MIME::ContentType versions from 1.023 before 1.029 for Perl
allow CPU exhaustion via long parameter values when building headers.

Email::MIME::ContentType parses and builds MIME Content-Type and
Content-Disposition headers.

Values are checked for characters that need quoting with a pattern that
has nested repetition. For a long value with such a character at the
end, the check takes time quadratic in its length.

An attacker who controls the name of a file that an application
attaches to a message can keep the process busy for seconds with a name
of tens of kilobytes.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to Email-MIME-ContentType 1.029 or later.

References
----------
https://github.com/rjbs/Email-MIME-ContentType/commit/268db68186840f9407677e2e50e0a41aed1a57c8.patch
https://metacpan.org/release/RJBS/Email-MIME-ContentType-1.029/changes


========================================================================
CVE-2026-120617                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-120617

   Distribution:  Email-MIME-ContentType
       Versions:  before 1.029
       MetaCPAN:  https://metacpan.org/dist/Email-MIME-ContentType
       VCS Repo:  https://github.com/rjbs/Email-MIME-ContentType


Email::MIME::ContentType versions before 1.029 for Perl allow CPU
exhaustion via headers with many parameters

Description
-----------
Email::MIME::ContentType versions before 1.029 for Perl allow CPU
exhaustion via headers with many parameters.

Email::MIME::ContentType parses and builds MIME Content-Type and
Content-Disposition headers. Email::MIME uses it to parse every part of
a message.

Each parameter is removed from the front of the header value after it
has been parsed, and the rest of the value is copied. The time taken is
quadratic in the number of parameters.

An attacker can keep an application that parses a message busy for
seconds with a message of less than 1 MB.

Problem types
-------------
- CWE-407 Inefficient Algorithmic Complexity

Solutions
---------
Upgrade to Email-MIME-ContentType 1.029 or later.

References
----------
https://github.com/rjbs/Email-MIME-ContentType/commit/eb1b132cf2663f5648866cad9c82c816ece1bef5.patch
https://metacpan.org/release/RJBS/Email-MIME-ContentType-1.029/changes

