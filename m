X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/02/11
Message-ID: <CAF1aazCSZLfAKgi8wa8YeH6CmF=iXCmNcKAcsQAjzJr=bJWt-Q@mail.gmail.com>
Date: Wed, 2 Dec 2026 17:24:09 -0500
From: Dave <snoopdave@...il.com>
To: oss-security@...ts.openwall.com
Subject: Apache Roller 6.1.8: fixes for 22 vulnerabilities (CVE-2026-134176 and others)
Content-Type: text/plain; charset=utf-8

Apache Roller 6.1.8 fixes the 22 vulnerabilities listed below. All affect
Apache Roller 6.1.7 and earlier releases in the ranges shown. Users are
recommended to upgrade to Apache Roller 6.1.8.

Download: https://roller.apache.org/downloads/downloads.html
Release notes: https://github.com/apache/roller/blob/roller-6.1.8/CHANGES.md

Summary:

CVE-2026-134176 Critical Unauthenticated remote code execution through the
installer page title
CVE-2026-138302 Important Registered users can take over other accounts
through the profile form
CVE-2026-134184 Important XML external entity processing in OpenID discovery
CVE-2026-134186 Important Denial of service through banned-word checks on
long comments
CVE-2026-134626 Important Remote code execution through a ping server's
error reply in Ping Now
CVE-2026-134187 Important External-login placeholder accepted as a password
CVE-2026-129487 Important Cross-site scripting through the tags parameter
of weblog pages
CVE-2026-134185 Important Reflected cross-site scripting through UI message
arguments and the registration page
CVE-2026-129486 Important Weblog administrators can edit templates while
custom themes are disabled
CVE-2026-134743 Moderate Denial of service through HTML formatting of long
comments
CVE-2026-136676 Moderate Stored cross-site scripting by weblog authors
through custom-theme script and stylesheet files
CVE-2026-134742 Moderate Stored cross-site scripting in the rich-text
editor through entry content and media file names
CVE-2026-134741 Moderate OAuth request-token endpoint returns stored token
credentials without a signature check
CVE-2026-129488 Moderate Stored cross-site scripting through entry titles
in the pager and calendar
CVE-2026-134189 Moderate Host header used for absolute URLs in cached feeds
and emails
CVE-2026-134190 Moderate Limited weblog members can publish entries through
AtomPub
CVE-2026-134183 Low Old password still accepted briefly after a password
reset or account disable
CVE-2026-134188 Low Other sessions not ended when a user changes their own
password
CVE-2026-138303 Low Mail header injection through entry titles and weblog
names in notification email
CVE-2026-134744 Low Weblog creation setting not enforced when the Create
weblog form is saved
CVE-2026-129489 Low HTML attribute injection through the entry search
description
CVE-2026-134745 Low Weblog templates can read the email address of a
signed-in visitor

------------------------------------------------------------------------
1. CVE-2026-134176: Apache Roller: Unauthenticated remote code execution
through the installer page title

Severity: Critical
CVSS 3.1: 9.8 CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
Affected: Apache Roller 6.1.6 through 6.1.7
Type: CWE-917

The installer took its page title from the request and looked it up as a
message key, and the Struts framework evaluated part of an unknown key
as an OGNL expression, so an unauthenticated attacker could run commands
on the server with a single request to a site whose setup is complete.
Logged-in weblog owners could do the same through other authoring pages.

Credit: Haruna Genri
References:
https://github.com/apache/roller/commit/2a289ce356890e789955089cd84af73a5cecaacb

------------------------------------------------------------------------
2. CVE-2026-138302: Apache Roller: Registered users can take over other
accounts through the profile form

Severity: Important
CVSS 3.1: 8.8 CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
Affected: Apache Roller 5.0.0 through 6.1.7
Type: CWE-915

Any registered user could change another user's account, including a
global administrator's, through request parameters added to the form
that saves their own profile, and so take over that account.

Credit: Haruna Genri
References:
https://github.com/apache/roller/pull/405

------------------------------------------------------------------------
3. CVE-2026-134184: Apache Roller: XML external entity processing in OpenID
discovery

Severity: Important
CVSS 3.1: 7.5 CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-611

The OpenID login handler was active even when OpenID login was not
enabled, and the OpenID library it used parsed discovery documents with
external entities enabled, so an unauthenticated attacker could make the
server read local files or send requests to other hosts.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/295

------------------------------------------------------------------------
4. CVE-2026-134186: Apache Roller: Denial of service through banned-word
checks on long comments

Severity: Important
CVSS 3.1: 7.5 CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-1333

Comments were checked against the banned-words list before their length
was limited, and some bundled rules took time that grew quadratically
with the length of the text, so an unauthenticated attacker could keep
the server's CPU busy by posting a few very long comments.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/296
https://github.com/apache/roller/pull/297

------------------------------------------------------------------------
5. CVE-2026-134626: Apache Roller: Remote code execution through a ping
server's error reply in Ping Now

Severity: Important
CVSS 3.1: 7.5 CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-917

When a weblog administrator used Ping Now and the ping server answered
with an error, Roller looked up the server's error message as a message
key, and the Struts framework evaluated part of an unknown key as an
OGNL expression. An attacker who controls the reply of a ping target
configured on the site, or who can modify traffic to a ping target
reached over plain HTTP, could run commands on the server when a weblog
administrator sends a ping to that target.

Credit: Matt Raible
References:
https://github.com/apache/roller/commit/24ae30a096a258da13ac8131a26a0ed03285cba7

------------------------------------------------------------------------
6. CVE-2026-134187: Apache Roller: External-login placeholder accepted as a
password

Severity: Important
CVSS 3.1: 7.4 CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-287

For users who log in through LDAP, Roller stores a placeholder value in
place of a password, and its password checks accepted that placeholder
as a password. When XML-RPC or AtomPub is enabled, or after a site that
used LDAP switches to database login, anyone who knows such a user's
name could log in as that user.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/304
https://github.com/apache/roller/pull/306
https://github.com/apache/roller/pull/364

------------------------------------------------------------------------
7. CVE-2026-129487: Apache Roller: Cross-site scripting through the tags
parameter of weblog pages

Severity: Important
CVSS 3.1: 6.1 CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 4.0.0 through 6.1.7
Type: CWE-79

Tag names given to a weblog page in its request were not always checked
against the weblog's tags and were included in the page without
encoding, so an unauthenticated attacker could craft a link that runs
script in the browser of a user who opens it. With the page cache on,
the response could also be served to other visitors.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/271
https://github.com/apache/roller/pull/274
https://github.com/apache/roller/pull/276

------------------------------------------------------------------------
8. CVE-2026-134185: Apache Roller: Reflected cross-site scripting through
UI message arguments and the registration page

Severity: Important
CVSS 3.1: 6.1 CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-79

Several pages of the authoring interface and the registration page
included request values in messages and form fields without encoding, so
an attacker could craft a link that runs script in the browser of a user
who opens it.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/298
https://github.com/apache/roller/pull/299
https://github.com/apache/roller/pull/318
https://github.com/apache/roller/pull/330
https://github.com/apache/roller/pull/347

------------------------------------------------------------------------
9. CVE-2026-129486: Apache Roller: Weblog administrators can edit templates
while custom themes are disabled

Severity: Important
CVSS 3.1: 5.4 CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 5.0.1 through 6.1.7
Type: CWE-863

When a site does not allow custom themes, the theme, stylesheet and
template pages and the XML-RPC blogger.setTemplate method still let a
weblog administrator change the weblog's templates. Where weblog
administrators are not trusted with script (weblogAdminsUntrusted=true,
the default since 6.1.4), this allows stored cross-site scripting
against the weblog's visitors.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/270
https://github.com/apache/roller/pull/275

------------------------------------------------------------------------
10. CVE-2026-134743: Apache Roller: Denial of service through HTML
formatting of long comments

Severity: Moderate
CVSS 3.1: 7.5 CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
Affected: Apache Roller 6.1.6 through 6.1.7
Type: CWE-1333

When HTML comments were enabled, formatting a comment's HTML took time
that grew quadratically with the length of the text, so an
unauthenticated attacker could keep the server's CPU busy by previewing
or posting a few very long comments. HTML comments are disabled by
default.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/330

------------------------------------------------------------------------
11. CVE-2026-136676: Apache Roller: Stored cross-site scripting by weblog
authors through custom-theme script and stylesheet files

Severity: Moderate
CVSS 3.1: 5.4 CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 5.0.0 through 6.1.7
Type: CWE-863

A weblog member with the Author role could replace the contents of a
custom theme's script or stylesheet files, which are kept in the
weblog's media library. The replaced file is served from the weblog to
all its visitors, so the author can run script in the browsers of
visitors, including logged-in administrators. This requires custom
themes and file uploads to be enabled; both are off by default.

Credit: Vulness Security Team
References:
https://github.com/apache/roller/pull/387

------------------------------------------------------------------------
12. CVE-2026-134742: Apache Roller: Stored cross-site scripting in the
rich-text editor through entry content and media file names

Severity: Moderate
CVSS 3.1: 5.4 CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-79

When a weblog used the rich-text editor, HTML saved in an entry and the
names of media files inserted into an entry reached the editor without
neutralization, so a weblog member could run script in the browser of
another member or an administrator who opened the entry or inserted the
media file. The plain-text editor, which is the default, is not
affected.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/331
https://github.com/apache/roller/pull/369

------------------------------------------------------------------------
13. CVE-2026-134741: Apache Roller: OAuth request-token endpoint returns
stored token credentials without a signature check

Severity: Moderate
CVSS 3.1: 5.3 CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-306

The OAuth 1.0a request-token endpoint returned the token and token
secret of an existing authorization record without checking the
request's signature, so an unauthenticated attacker who knew a consumer
key could obtain token credentials issued to that consumer. Using them
still requires the consumer's own signing secret.

Credit: Matt Raible
References:
https://github.com/apache/roller/commit/510f4c950f647890de64dfa66789c122eba06f37

------------------------------------------------------------------------
14. CVE-2026-129488: Apache Roller: Stored cross-site scripting through
entry titles in the pager and calendar

Severity: Moderate
CVSS 3.1: 4.4 CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:C/C:L/I:L/A:N
Affected: Apache Roller 5.0.1 through 6.1.7
Type: CWE-79

Entry titles submitted through AtomPub or XML-RPC were printed without
encoding in the next/previous entry links and the large archive
calendar, so a weblog author who is not trusted with script
(weblogAdminsUntrusted=true, the default since 6.1.4) could store script
that runs in visitors' browsers. AtomPub and XML-RPC are disabled by
default.

Credit: Matt Raible; William Blum (Microsoft MDASH)
References:
https://github.com/apache/roller/pull/272
https://github.com/apache/roller/pull/277

------------------------------------------------------------------------
15. CVE-2026-134189: Apache Roller: Host header used for absolute URLs in
cached feeds and emails

Severity: Moderate
CVSS 3.1: 4.3 CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-20

When the site's absolute URL was not set, Roller built absolute links
from the Host header of incoming requests, so an unauthenticated
attacker could place links to a host of their choice in cached feeds
served to other visitors and in notification emails. 6.1.8 takes the
site URL from setup.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/320
https://github.com/apache/roller/pull/337

------------------------------------------------------------------------
16. CVE-2026-134190: Apache Roller: Limited weblog members can publish
entries through AtomPub

Severity: Moderate
CVSS 3.1: 4.3 CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-862

When AtomPub is enabled, a weblog member with the Limited role, who may
only save drafts, could publish entries through AtomPub.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/316
https://github.com/apache/roller/pull/328

------------------------------------------------------------------------
17. CVE-2026-134183: Apache Roller: Old password still accepted briefly
after a password reset or account disable

Severity: Low
CVSS 3.1: 4.8 CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-613

After an administrator reset a user's password, the user changed it, or
the account was disabled, a server thread that had handled an earlier
login for that user could keep a stale copy of the account for a short
time, so the old password, or a remember-me cookie issued before the
change, could still be used to log in.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/302
https://github.com/apache/roller/pull/307

------------------------------------------------------------------------
18. CVE-2026-134188: Apache Roller: Other sessions not ended when a user
changes their own password

Severity: Low
CVSS 3.1: 4.8 CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
Affected: Apache Roller 6.1.5 through 6.1.7
Type: CWE-613

The fix for CVE-2025-24859 ended a user's other sessions when an
administrator changed the user's password, but not when users changed
their own password, so a session obtained before the change stayed
valid.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/321
https://github.com/apache/roller/pull/333

------------------------------------------------------------------------
19. CVE-2026-138303: Apache Roller: Mail header injection through entry
titles and weblog names in notification email

Severity: Low
CVSS 3.1: 4.6 CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
Affected: Apache Roller 5.0.0 through 6.1.7
Type: CWE-93

A weblog author, through an entry title, or a weblog administrator,
through the weblog name, could add headers such as Reply-To to
notification email that the site sends from its own address, for example
comment moderation mail and weblog invitations. This requires mail to be
configured, and a JavaMail implementation that does not fold line breaks
in the subject, such as JavaMail 1.4.7.

Credit: Immanuel Tikhonov
References:
https://github.com/apache/roller/pull/402

------------------------------------------------------------------------
20. CVE-2026-134744: Apache Roller: Weblog creation setting not enforced
when the Create weblog form is saved

Severity: Low
CVSS 3.1: 4.3 CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-863

Saving the Create weblog form did not check the site setting that
controls whether users may create weblogs, so a registered user could
create a weblog on a site that had turned weblog creation off.

Credit: William Blum, Microsoft MDASH
References:
https://github.com/apache/roller/pull/368

------------------------------------------------------------------------
21. CVE-2026-129489: Apache Roller: HTML attribute injection through the
entry search description

Severity: Low
CVSS 3.1: 4.1 CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:N/I:L/A:N
Affected: Apache Roller 5.1.0 through 6.1.7
Type: CWE-79

The weblog page template printed an entry's search description inside
the description meta tag without encoding it for an attribute, so a
weblog author who is not trusted with script
(weblogAdminsUntrusted=true, the default since 6.1.4) could add
attributes to that tag.

Credit: Matt Raible
References:
https://github.com/apache/roller/pull/273
https://github.com/apache/roller/pull/253

------------------------------------------------------------------------
22. CVE-2026-134745: Apache Roller: Weblog templates can read the email
address of a signed-in visitor

Severity: Low
CVSS 3.1: 2.6 CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:L/I:N/A:N
Affected: Apache Roller 5.1.2 through 6.1.7
Type: CWE-359

The user objects available to weblog templates, including the signed-in
visitor, exposed the user's email address, so on a site with custom
themes enabled a weblog administrator could write a template that
collected the email addresses of signed-in users who viewed the weblog.
Custom themes are disabled by default.

Credit: Matt Raible (analyst); ASF Security and Tooling ASVS scan (tool)
References:
https://github.com/apache/roller/pull/371

------------------------------------------------------------------------

Dave Johnson, on behalf of the Apache Roller PMC

