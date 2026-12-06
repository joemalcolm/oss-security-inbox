X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/06/1
Message-ID: <324b806f-a5cb-48b0-8b22-453ecc4a983c@cpansec.org>
Date: Sun, 6 Dec 2026 11:10:04 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: Text-Minify-XS versions before 0.7.10 for Perl (2 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-136756
   Text::Minify::XS versions from 0.3.0 before 0.7.10 for Perl have a
   heap buffer overflow in minify on malformed UTF-8 when utf8 warnings
   are disabled

CVE-2026-145760
   Text::Minify::XS versions before 0.7.10 for Perl terminate the
   process when minify is called with a number or a reference

========================================================================
CVE-2026-136756                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-136756

   Distribution:  Text-Minify-XS
       Versions:  from 0.3.0 before 0.7.10
       MetaCPAN:  https://metacpan.org/dist/Text-Minify-XS
       VCS Repo:  https://github.com/robrwo/Text-Minify-XS


Text::Minify::XS versions from 0.3.0 before 0.7.10 for Perl have a heap
buffer overflow in minify on malformed UTF-8 when utf8 warnings are
disabled

Description
-----------
Text::Minify::XS versions from 0.3.0 before 0.7.10 for Perl have a heap
buffer overflow in minify on malformed UTF-8 when utf8 warnings are
disabled.

Text::Minify::XS removes indentation and trailing whitespace from
multi-line text.

With utf8 warnings disabled in the calling scope, a malformed byte
decodes to a replacement character that takes more bytes to encode than
were read, overflowing the output buffer, which is sized to the input.
minify_utf8 is an alias for minify.

The fix for CVE-2026-7040 in version 0.7.8 rejects malformed UTF-8 only
when perl reports a decoding error, which it does only when utf8
warnings are enabled.

An application that minifies untrusted text with utf8 warnings
disabled, for example under "no warnings", allows heap corruption and a
crash.

Problem types
-------------
- CWE-122 Heap-based Buffer Overflow

Workarounds
-----------
For deployments that cannot upgrade, check that input is well-formed
UTF-8 before passing it to minify or minify_utf8.

Solutions
---------
Upgrade to Text-Minify-XS v0.7.10 or later.

References
----------
https://github.com/robrwo/Text-Minify-XS/commit/49b8ace258f2089547e0e3c4ef343477b6a1910a.patch
https://metacpan.org/release/RRWO/Text-Minify-XS-v0.7.10/changes
https://www.cve.org/CVERecord?id=CVE-2026-7040

========================================================================
CVE-2026-145760                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-145760

   Distribution:  Text-Minify-XS
       Versions:  before 0.7.10
       MetaCPAN:  https://metacpan.org/dist/Text-Minify-XS
       VCS Repo:  https://github.com/robrwo/Text-Minify-XS


Text::Minify::XS versions before 0.7.10 for Perl terminate the process
when minify is called with a number or a reference

Description
-----------
Text::Minify::XS versions before 0.7.10 for Perl terminate the process
when minify is called with a number or a reference.

Text::Minify::XS removes indentation and trailing whitespace from
multi-line text.

minify and minify_ascii read the argument's string buffer directly,
without converting a number or reference first. For such an argument
the pointer and length are meaningless, and the call exits with an "Out
of memory" error, or crashes, which eval cannot catch. minify_utf8 is
an alias for minify.

An attacker who can send a number or a JSON boolean where an
application expects a string, for example in a JSON request body passed
to minify, can terminate the process.

Problem types
-------------
- CWE-843 Access of Resource Using Incompatible Type

Workarounds
-----------
For deployments that cannot upgrade, convert the argument to a string
before calling minify, minify_utf8 or minify_ascii, for example
minify("$text").

Solutions
---------
Upgrade to Text-Minify-XS v0.7.10 or later.

References
----------
https://github.com/robrwo/Text-Minify-XS/commit/3459af7081e697cd0149845038be22b3194f674f.patch
https://metacpan.org/release/RRWO/Text-Minify-XS-v0.7.10/changes

