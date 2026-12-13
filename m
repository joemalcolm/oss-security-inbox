X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/13/5
Message-ID: <570a742d-d99e-4455-a1b9-ad199b9037f3@cpansec.org>
Date: Sun, 13 Dec 2026 23:38:14 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: ClearPress versions before 2026.12.13 for Perl (7 CVEs)
Content-Type: text/plain; charset=utf-8

CVE-2026-149260
   ClearPress::authenticator::db versions before 2026.12.13 for Perl
   store passwords as unsalted single-iteration digests, SHA-1 by
   default

CVE-2026-149261
   ClearPress::authenticator::session versions before 2026.12.13 for
   Perl use a hard-coded default session key, allowing forged session
   cookies

CVE-2026-149263
   ClearPress::authenticator::session versions before 2026.12.13 for
   Perl do not authenticate session tokens, allowing a user to change
   the username in their own token

CVE-2026-149264
   ClearPress::controller versions before 2026.12.13 for Perl skip
   request cleanup when a request is rejected, leaking a database handle
   per request under mod_perl2

CVE-2026-149265
   ClearPress versions before 2026.12.13 for Perl generate a standalone
   server that allows path traversal by removing "../" from the request
   path in a single pass

CVE-2026-149266
   ClearPress::controller versions before 2026.12.13 for Perl
   interpolate the first URL path segment into a regular expression
   unescaped, allowing denial of service in process_request

CVE-2026-149267
   ClearPress versions before 2026.12.13 for Perl allow cross-site
   scripting via a percent-encoded id in the URL path


========================================================================
CVE-2026-149260                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149260

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress::authenticator::db versions before 2026.12.13 for Perl store
passwords as unsalted single-iteration digests, SHA-1 by default

Description
-----------
ClearPress::authenticator::db versions before 2026.12.13 for Perl store
passwords as unsalted single-iteration digests, SHA-1 by default.

ClearPress is a web application framework.

Every password scheme supported by ClearPress::authenticator::db is one
call to a fast digest (MD5, SHA-1, SHA-2 or the MySQL PASSWORD
functions) over the password alone. None takes a salt or an iteration
count, and no adaptive scheme is available to select instead.

An attacker who obtains the password table can recover passwords with
precomputed tables or fast brute force, and users who share a password
have the same stored hash.

Problem types
-------------
- CWE-916 Use of Password Hash With Insufficient Computational Effort
- CWE-759 Use of a One-Way Hash without a Salt

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149261                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149261

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress::authenticator::session versions before 2026.12.13 for Perl
use a hard-coded default session key, allowing forged session cookies

Description
-----------
ClearPress::authenticator::session versions before 2026.12.13 for Perl
use a hard-coded default session key, allowing forged session cookies.

ClearPress is a web application framework.

Session tokens are encrypted with a key the application may supply.
When it does not, key() returns the constant "topsecretkey" from the
published source. ClearPress::authdecor creates the session
authenticator without a key and takes the username from whatever its
session cookie decrypts to.

A remote attacker can forge a session cookie for any username and be
authenticated as that user, in applications that use
ClearPress::authdecor or create the session authenticator without a
key.

Problem types
-------------
- CWE-1394 Use of Default Cryptographic Key

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149263                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149263

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress::authenticator::session versions before 2026.12.13 for Perl
do not authenticate session tokens, allowing a user to change the
username in their own token

Description
-----------
ClearPress::authenticator::session versions before 2026.12.13 for Perl
do not authenticate session tokens, allowing a user to change the
username in their own token.

ClearPress is a web application framework.

A session token is the CBC-mode encryption of a YAML dump of the user's
details, and decode_token decrypts and parses it with no integrity
check. The login script shipped with ClearPress puts the username and
password in the token, so a user knows the plaintext of their own
token. Appending ciphertext blocks that decrypt to a second username
line makes the parser return that username instead. Only the last
appended block decrypts to chosen text, which limits the new username
to a few characters, such as root.

An authenticated user can become another user without knowing the
session key, even when the application sets its own.

Problem types
-------------
- CWE-649 Reliance on Obfuscation or Encryption of Security-Relevant
   Inputs without Integrity Checking

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149264                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149264

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress::controller versions before 2026.12.13 for Perl skip request
cleanup when a request is rejected, leaking a database handle per
request under mod_perl2

Description
-----------
ClearPress::controller versions before 2026.12.13 for Perl skip request
cleanup when a request is rejected, leaking a database handle per
request under mod_perl2.

ClearPress is a web application framework.

When process_request rejects a request, handler calls handle_error,
which runs process_request again outside an eval. The second failure
propagates out of handler before the session is saved and before the
util object's cleanup runs. Under mod_perl2, ClearPress::util keeps
each request's util object, with the database handle the controller
opened, in a process-wide table that only cleanup removes. Any rejected
request triggers this without authentication, for example a method that
does not match the aspect.

A remote attacker can exhaust database connections, file descriptors
and worker memory by repeating rejected requests. Under CGI the process
exits without a response.

Problem types
-------------
- CWE-460 Improper Cleanup on Thrown Exception

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149265                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149265

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress versions before 2026.12.13 for Perl generate a standalone
server that allows path traversal by removing "../" from the request
path in a single pass

Description
-----------
ClearPress versions before 2026.12.13 for Perl generate a standalone
server that allows path traversal by removing "../" from the request
path in a single pass.

ClearPress is a web application framework.

The clearpress script writes a standalone development server into each
application it creates. The server maps the request path under htdocs
and removes "../" with one substitution, so "....//" becomes "../", and
serves the result if it is a regular file. It listens on all
interfaces. The GrandKids example in the distribution has the same
code.

A remote attacker can read files outside htdocs that the server user
can read, such as the application's data/config.ini with its database
credentials.

Problem types
-------------
- CWE-22 Improper Limitation of a Pathname to a Restricted Directory
   ('Path Traversal')
- CWE-182 Collapse of Data into Unsafe Value

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later, and replace the standalone
server of applications created with an earlier version.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149266                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149266

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress::controller versions before 2026.12.13 for Perl interpolate
the first URL path segment into a regular expression unescaped,
allowing denial of service in process_request

Description
-----------
ClearPress::controller versions before 2026.12.13 for Perl interpolate
the first URL path segment into a regular expression unescaped,
allowing denial of service in process_request.

ClearPress is a web application framework.

process_request takes the entity name from the first segment of the
request path and matches the path against a regular expression built
from that name without \Q. The client therefore supplies the pattern:
one with catastrophic backtracking holds the match, and an invalid one
makes it die. This happens for every request, before view lookup or
authentication.

A remote attacker can occupy every worker for as long as they choose
with a few short requests.

Problem types
-------------
- CWE-1333 Inefficient Regular Expression Complexity

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes


========================================================================
CVE-2026-149267                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-149267

   Distribution:  ClearPress
       Versions:  before 2026.12.13
       MetaCPAN:  https://metacpan.org/dist/ClearPress
       VCS Repo:  https://github.com/rmp/libclearpress-perl


ClearPress versions before 2026.12.13 for Perl allow cross-site
scripting via a percent-encoded id in the URL path

Description
-----------
ClearPress versions before 2026.12.13 for Perl allow cross-site
scripting via a percent-encoded id in the URL path.

ClearPress is a web application framework.

ClearPress::controller::process_request checks the id path segment
against a character class that admits "%", and percent-decodes it
afterwards, so any character can be written as %XX. The templates
generated by the clearpress script print the id without an HTML filter,
in links, the edit form action and a script string. A missing record
does not stop the page from rendering.

A remote attacker can run script in the application's origin for anyone
who follows a crafted link, with the id double-encoded so that it
survives the web server's own decoding.

Problem types
-------------
- CWE-79 Improper Neutralization of Input During Web Page Generation
   ('Cross-site Scripting')
- CWE-180 Incorrect Behavior Order: Validate Before Canonicalize

Solutions
---------
Upgrade to ClearPress 2026.12.13 or later, and update the templates of
applications created with an earlier version.

References
----------
https://github.com/rmp/libclearpress-perl/commit/b59171d5b61b40b22ae5c130fc6ab057f328eefa.patch
https://metacpan.org/release/RPETTETT/ClearPress-v2026.12.13/changes

