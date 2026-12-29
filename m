X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/29/7
Message-ID: <f1280c64-6c4d-418a-a666-f7893f355d06@cpansec.org>
Date: Tue, 29 Dec 2026 15:46:11 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-161366: MIME::Lite versions from 3.039 before 3.040 for Perl send mail to an address hidden after an escaped quote in a display name when Mail::Address is not installed
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-161366                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-161366

   Distribution:  MIME-Lite
       Versions:  from 3.039 before 3.040
       MetaCPAN:  https://metacpan.org/dist/MIME-Lite
       VCS Repo:  https://github.com/rjbs/MIME-Lite


MIME::Lite versions from 3.039 before 3.040 for Perl send mail to an
address hidden after an escaped quote in a display name when
Mail::Address is not installed

Description
-----------
MIME::Lite versions from 3.039 before 3.040 for Perl send mail to an
address hidden after an escaped quote in a display name when
Mail::Address is not installed.

MIME::Lite is a lightweight MIME message generator.

Without Mail::Address, a built-in parser extracts the envelope
addresses for send_by_smtp and send_by_smtp_simple, and the sender for
sendmail -f. It ends a quoted string at a backslash-escaped quote, so
the rest of the display name is read as an address. A header such as
"\"<attacker@...mple.com>," <alice@...mple.org>, "Bob"
<bob@...mple.org> names Alice and Bob, but the message is sent to
attacker@...mple.com and Bob. This is an incomplete fix for
CVE-2026-118509.

An attacker who chooses the display name of an address, such as in a
sign-up form, can receive mail meant for that address, even when the
application escapes the name correctly.

Problem types
-------------
- CWE-436 Interpretation Conflict

Solutions
---------
Upgrade to MIME-Lite 3.040 or later.

Note that the maintainer recommends that users switch to alternatives,
sush as Email::MIME.

References
----------
https://github.com/rjbs/MIME-Lite/commit/166f7a9c4a338f5351c45129eadda193a6a8ef83.patch
https://metacpan.org/release/RJBS/MIME-Lite-3.040/changes
https://www.cve.org/CVERecord?id=CVE-2026-118509

