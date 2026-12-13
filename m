X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/13/6
Message-ID: <78093617-eeaf-422e-85eb-af1ffe707ce5@cpansec.org>
Date: Sun, 13 Dec 2026 23:50:41 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Mail-DKIM2 for Perl (4 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-129847
   Mail::DKIM2 versions from 0.22 before 0.35 for Perl allow a signed
   message to be altered without breaking its signature by adding a
   header line that is not a header field

CVE-2026-129848
   Mail::DKIM2 versions from 0.20 before 0.35 for Perl allow CPU
   exhaustion via long runs of white space inside DKIM2 tag values in
   split_tag_list

CVE-2026-129849
   Mail::DKIM2::Validate versions from 0.18 before 0.35 for Perl allow
   CPU exhaustion via many DKIM2-Signature fields in report

CVE-2026-151122
   Mail::DKIM2 versions from 0.23 before 0.37 for Perl allow CPU
   exhaustion via a quadratic white space trim of the DKIM2-Signature
   mf= address


========================================================================
CVE-2026-129847                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-129847

   Distribution:  Mail-DKIM2
       Versions:  from 0.22 before 0.35
       MetaCPAN:  https://metacpan.org/dist/Mail-DKIM2
       VCS Repo:  https://github.com/dkim2wg/interop


Mail::DKIM2 versions from 0.22 before 0.35 for Perl allow a signed
message to be altered without breaking its signature by adding a header
line that is not a header field

Description
-----------
Mail::DKIM2 versions from 0.22 before 0.35 for Perl allow a signed
message to be altered without breaking its signature by adding a header
line that is not a header field.

Mail::DKIM2 signs and verifies email with DKIM2.

The header parser drops a line in the header section that does not
parse as a field, such as a line with no colon, without hashing or
reporting it. Other mail parsers still read such a line, for example as
part of the previous field's value.

An attacker who can modify a message in transit can change what a
recipient reads in a signed field, such as Subject, while verification
still passes.

Problem types
-------------
- CWE-347 Improper Verification of Cryptographic Signature

Solutions
---------
Upgrade to Mail-DKIM2 0.35 or later.

References
----------
https://metacpan.org/release/BRONG/Mail-DKIM2-0.35/changes


========================================================================
CVE-2026-129848                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-129848

   Distribution:  Mail-DKIM2
       Versions:  from 0.20 before 0.35
       MetaCPAN:  https://metacpan.org/dist/Mail-DKIM2
       VCS Repo:  https://github.com/dkim2wg/interop


Mail::DKIM2 versions from 0.20 before 0.35 for Perl allow CPU
exhaustion via long runs of white space inside DKIM2 tag values in
split_tag_list

Description
-----------
Mail::DKIM2 versions from 0.20 before 0.35 for Perl allow CPU
exhaustion via long runs of white space inside DKIM2 tag values in
split_tag_list.

Mail::DKIM2 signs and verifies email with DKIM2.

The tag-list parser trims a value's trailing white space with a regular
expression that takes quadratic time in a run of white space inside the
value. The run can be built from folded lines, so no single line is
long. The verifier parses DKIM2-Signature and Message-Instance fields
while it reads the header section, before any signature or key check.

Any sender can make verification of one message take minutes of CPU
time.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to Mail-DKIM2 0.35 or later.

References
----------
https://metacpan.org/release/BRONG/Mail-DKIM2-0.35/changes


========================================================================
CVE-2026-129849                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-129849

   Distribution:  Mail-DKIM2
       Versions:  from 0.18 before 0.35
       MetaCPAN:  https://metacpan.org/dist/Mail-DKIM2
       VCS Repo:  https://github.com/dkim2wg/interop


Mail::DKIM2::Validate versions from 0.18 before 0.35 for Perl allow CPU
exhaustion via many DKIM2-Signature fields in report

Description
-----------
Mail::DKIM2::Validate versions from 0.18 before 0.35 for Perl allow CPU
exhaustion via many DKIM2-Signature fields in report.

Mail::DKIM2::Validate builds a per-level report of a message's DKIM2
signature chain for display in a validator.

report walks the chain one level for each i= value it finds on a
DKIM2-Signature field, and parses the whole message again at every
level. It does not apply the 32-level chain limit, so it walks messages
the verifier has already rejected for exceeding it.

A remote attacker who can submit a message to report can consume
minutes of CPU time with one request.

Problem types
-------------
- CWE-606 Unchecked Input for Loop Condition

Solutions
---------
Upgrade to Mail-DKIM2 0.35 or later.

References
----------
https://metacpan.org/release/BRONG/Mail-DKIM2-0.35/changes


========================================================================
CVE-2026-151122                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-151122

   Distribution:  Mail-DKIM2
       Versions:  from 0.23 before 0.37
       MetaCPAN:  https://metacpan.org/dist/Mail-DKIM2
       VCS Repo:  https://github.com/dkim2wg/interop


Mail::DKIM2 versions from 0.23 before 0.37 for Perl allow CPU
exhaustion via a quadratic white space trim of the DKIM2-Signature mf=
address

Description
-----------
Mail::DKIM2 versions from 0.23 before 0.37 for Perl allow CPU
exhaustion via a quadratic white space trim of the DKIM2-Signature mf=
address.

Mail::DKIM2 signs and verifies email with DKIM2.

The verifier trims the mf= address with a single regular expression
alternation that is quadratic in a run of white space inside it. This
happens before any key is fetched or signature checked, and since mf=
is base64-encoded, the decoded address can hold an arbitrarily long
run.

A remote attacker can consume CPU time on a verifying host with each
message they send.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to Mail-DKIM2 0.37 or later.

References
----------
https://metacpan.org/release/BRONG/Mail-DKIM2-0.37/changes

