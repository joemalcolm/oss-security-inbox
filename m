X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/4
Message-ID: <CAJmbs8gR=aWK3uHrpBo6EYJbXkKOikc4BrdZ=4dNe3uZDUv_Vg@mail.gmail.com>
Date: Mon, 30 Nov 2026 10:16:34 +0700
From: Maxim Solodovnik <solomax@...che.org>
To: oss-security@...ts.openwall.com
Cc: security <security@...nmeetings.apache.org>
Subject: Apache OpenMeetings: 18 CVEs fixed in 9.2.0
Content-Type: text/plain; charset=utf-8

On 29 November the Apache OpenMeetings PMC published 18 security
advisories. All of
the issues are fixed in Apache OpenMeetings 9.2.0, and we recommend upgrading.

---------

Apache OpenMeetings: Missing Event description sanitizing during CalDAV import
CVE-2026-79096 (low):
https://openmeetings.apache.org/security.html#cve-2026-79096-apache-openmeetings-apache-openmeet

The attacker can create an appointment with XSS in description and it
will be imported to OM as-is via CalDAV import. XSS may bypass the
same-origin policy and can steal sensitive browser data like cookies
or session tokens, redirect users, or let attackers rewrite page
content. Severity is low due this functionality seems to be (almost)
unused (no feedback/issues since it was introduced).
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 3.3.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Room private files are accessible to any authenticated user
CVE-2026-80232 (critical)
https://openmeetings.apache.org/security.html#cve-2026-80232-apache-openmeetings-apache-openmeet

A regular authenticated user can list private-room root file metadata
for a room they are not authorized to enter by requesting the room
file listing endpoint with parentId=-2. File contents can be retrieved
by calling room file web service with manually changed uid field.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 3.3.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: User impersonation via "Generate URL" functionality
CVE-2026-80257 (critical)
https://openmeetings.apache.org/security.html#cve-2026-80257-apache-openmeetings-apache-openmeet

Attacker can use "Generate URL" UI dialog to capture valid request and
resend it with modified parameters to get invitation URL and be
authorized as any other OM user.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 2.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Authenticated user can export/delete any other
user's entire private-chat history
CVE-2026-80334 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-80334-apache-openmeetings-apache-openmeet

Any authenticated user can export and delete any other user's entire
private-chat history.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: User with extended rights in one room can perform
admin actions in other rooms
CVE-2026-81037 (important)
https://openmeetings.apache.org/security.html#cve-2026-81037-apache-openmeetings-apache-openmeet

Any user is moderator in their private room. As moderator they can
grant/deny rights (and kick/mute) participants in any other room.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: SIP Dialer AMI Command Injection
CVE-2026-86459 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-86459-apache-openmeetings-apache-openmeet

If server has active Asterisk integration. An attacker can inject
custom command via extension number with CRLF delimited payload.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: OAuth2 Login Flow Does Not Validate the state Parameter
CVE-2026-86549 (important)
https://openmeetings.apache.org/security.html#cve-2026-86549-apache-openmeetings-apache-openmeet

When OAuth2 login is enabled, state value for the authorization
request is not used. An attacker can force a victim browser to
complete login into an attacker-controlled OAuth-linked account. This
is login CSRF and can support phishing, data confusion, or actions
performed under the wrong account context.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Appointment ownership can be taken by any
authenticated user
CVE-2026-87728 (important)
https://openmeetings.apache.org/security.html#cve-2026-87728-apache-openmeetings-apache-openmeet

Any OM user can take ownership of any calendar appointment via crafted
webservice call.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Any authenticated user can read private appointment details
CVE-2026-88468 (important)
https://openmeetings.apache.org/security.html#cve-2026-88468-apache-openmeetings-apache-openmeet

Any authenticated user can read private appointment details for
arbitrary appointments by id, bypassing the calendar visibility model.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: WebSession for password protected invitation is
created without password check
CVE-2026-89194 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-89194-apache-openmeetings-apache-openmeet

An attacker can get authenticated WebSession by following
password-protected invitation link without entering password. As a
result room files and/or recordings can be accessed by "guessing"
their ID.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Room file upload places files into arbitrary storage
CVE-2026-92089 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-92089-apache-openmeetings-apache-openmeet

Authenticated attacker with PRESENTER right in any room can upload
file to the private room files of any user, room private files of any
room, or group specific files of any group.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 5.0.1 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Whiteboard File References Allow Cross-User File Reads
CVE-2026-92840 (important)
https://openmeetings.apache.org/security.html#cve-2026-92840-apache-openmeetings-apache-openmeet

A room participant with WHITEBOARD or PRESENTER rights can plant a
whiteboard object that references another user's file id. The download
endpoint fetches the file by unscoped id and only checks that the
attacker's own whiteboard contains a matching reference, allowing the
attacker to download private files.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Group admin can manage other groups
CVE-2026-107933 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-107933-apache-openmeetings-apache-openmee

User with GROUP_ADMIN rights can edit any user in managed group
including: remove ADMIN rights, remove user from any group (included
unmanaged), change personal data.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: LDAP authentication bypass via empty password
CVE-2026-112162 (important)
https://openmeetings.apache.org/security.html#cve-2026-112162-apache-openmeetings-apache-openmee

Precondition: this works only against a directory that accepts an
unauthenticated bind (RFC 4513 5.1.2 - simple bind, non-empty DN,
zero-length password). An unauthenticated remote attacker can log in
as any existing LDAP-backed user by submitting that user's login with
an EMPTY password.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Profile Image pictureUri Path Traversal Allows
Arbitrary File Read
CVE-2026-115625 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-115625-apache-openmeetings-apache-openmee

Prerequisite: Attacker got SOAP level access and set pictureUri of any
user to be relative path to desired resource. A logged-in user can
read arbitrary files readable by the JVM once a traversal pictureUri
is present, including configuration files, database files, keystores,
and other secrets.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Stored XSS via unvalidated profilePictureUri
CVE-2026-115626 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-115626-apache-openmeetings-apache-openmee

Prerequisite: Attacker got SOAP level access and set pictureUri of any
user to have javascript in it. As a result injected javascript will be
executed in browser of any logged-in OM user.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Any room can be modified by any authenticated user
CVE-2026-134747 (critical)
https://openmeetings.apache.org/security.html#cve-2026-134747-apache-openmeetings-apache-openmee

Any OM user can modify any Room in a system via crafted webservice call.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 4.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 5.1.0 before 9.2.0.

---------

Apache OpenMeetings: Unauthorized access to private audio/video streams
CVE-2026-135119 (moderate)
https://openmeetings.apache.org/security.html#cve-2026-135119-apache-openmeetings-apache-openmee

Knowledge of a valid stream UID is sufficient to access the media
stream. Because UIDs are unguessable, this affects anyone with prior
room access - a current participant, a user who left the room, or one
who was kicked.
Fixed In: 9.2.0
Affected: Apache OpenMeetings: from 6.0.0 before 9.2.0. Apache
OpenMeetings Docker: from 6.0.0 before 9.2.0.


Thanks,
Maxim Solodovnik
on behalf of the Apache OpenMeetings PMC
