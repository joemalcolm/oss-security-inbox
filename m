X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/3
Message-ID: <251b223a-88c9-4daa-b4ff-f5d7a6a1f613@oracle.com>
Date: Thu, 10 Dec 2026 08:58:44 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: Samba 4.25.3, 4.24.10 and 4.23.14 Security Releases are available for Download
Content-Type: text/plain; charset=utf-8




-------- Forwarded Message --------
Subject: [Announce] Samba 4.25.3, 4.24.10 and 4.23.14 Security Releases are available for Download
Date: Thu, 10 Dec 2026 15:58:33 +0100
From: Björn JACKE via samba-announce <samba-announce@...ts.samba.org>
Reply-To: Björn JACKE <bjacke@...ba.org>
To: samba@...ts.samba.org, samba-technical@...ts.samba.org, samba-announce@...ts.samba.org

Release Announcements
---------------------

These are security releases in order to address the following defects:

o CVE-2026-110538: Samba AD authenticated LDAP access permits domain takeover

                    Samba AD low-privilege authenticated LDAP access allows
                    modification to internal LDB special DNs, which permits
                    a domain takeover.

                    https://www.samba.org/samba/security/CVE-2026-110538.html


o CVE-2026-120972: SMB session reauthentication allows the user of a session
                    to change

                    A client can reauthenticate an existing SMB session as a
                    different user while keeping the signing and encryption
                    keys of the original authentication. Together with a
                    captured or relayed authentication of another user this
                    allows to act as that user. An anonymous session is
                    enough, so no credentials are needed.

                    https://www.samba.org/samba/security/CVE-2026-120972.html


o CVE-2026-126983: AES-128-GMAC signing reuses nonces on SMB3 session binds
                    (multichannel) and in signed SESSION_SETUP error responses

                    This allows an attacker in a man-in-the-middle position
                    to forge signed SMB requests and responses of a session.
                    AES-128-GMAC signing was removed, see below.

                    https://www.samba.org/samba/security/CVE-2026-126983.html


o CVE-2026-120378: A domain controller can crash winbindd with an invalid
                    domain index in a name lookup

                    A name lookup reply of a domain controller with a user or
                    computer without a domain makes winbindd read far behind
                    the end of an array, which crashes the main winbindd
                    process.

                    https://www.samba.org/samba/security/CVE-2026-120378.html


This release also fixes the following issues, which were already public:

o CVE-2026-125627: AD DC: by-value VLV search with a missing sort attribute
                    crashes the LDAP worker

o CVE-2026-125628: Pre-auth crash of the AD DC LDAP server via an
                    ExtendedResponse type confusion

o CVE-2026-125635: LDAP bitwise matching rules disclose protected attribute
                    values

Samba 4.23.14 also fixes the following issues, which were already fixed
in Samba 4.25.2 and 4.24.9:

o CVE-2026-135111: The smbd parent counts a failed fork() as a child, so the
                    "max smbd processes" limit gets exhausted

o CVE-2026-120377: pdb_ldap user deletion LDAP filter injection via an
                    unescaped username, this only affects deprecated NT4 DC
                    or standalone setups with the pdb_ldap backend


REMOVED FEATURES
================

AES-128-GMAC signing removed
----------------------------

The SMB 3.1.1 signing algorithm AES-128-GMAC, which was
preferred by default since Samba 4.15, reuses nonces when
a session is bound to an additional connection
(multichannel), see CVE-2026-126983. As this can't be
fixed without a protocol change, it was removed from the
Samba client and server.

The default of "client smb3 signing algorithms" and
"server smb3 signing algorithms" is now
"AES-128-CMAC, HMAC-SHA256". If AES-128-GMAC is still listed
in an existing configuration, it is ignored with a warning,
testparm and samba-tool testparm also warn about it.


smb.conf changes
================

   Parameter Name                          Description     Default
   --------------                          -----------     -------
   client smb3 signing algorithms          Changed default AES-128-CMAC, HMAC-SHA256
   server smb3 signing algorithms          Changed default AES-128-CMAC, HMAC-SHA256


Samba 4.25.3
============

Changes since 4.25.2
--------------------

o  Zackary Loevseth <zloevseth@...il.com>
    * BUG 16214: CVE-2026-125635
    * BUG 16296: CVE-2026-125627

o  Stefan Metzmacher <metze@...ba.org>
    * BUG 16245: CVE-2026-110538
    * BUG 16295: CVE-2026-120972
    * BUG 16314: CVE-2026-126983
    * BUG 16344: CVE-2026-126983

o  Denis Rastyogin <gerben@...linux.org>
    * BUG 16306: CVE-2026-125628

o  Andreas Schneider <asn@...ba.org>
    * BUG 16173: CVE-2026-120378

o  Jennifer Sutton <jennifersutton@...alyst.net.nz>
    * BUG 16245: CVE-2026-110538


Samba 4.24.10
=============

Changes since 4.24.9
--------------------

o  Zackary Loevseth <zloevseth@...il.com>
    * BUG 16214: CVE-2026-125635
    * BUG 16296: CVE-2026-125627

o  Stefan Metzmacher <metze@...ba.org>
    * BUG 16245: CVE-2026-110538
    * BUG 16295: CVE-2026-120972
    * BUG 16314: CVE-2026-126983
    * BUG 16344: CVE-2026-126983

o  Denis Rastyogin <gerben@...linux.org>
    * BUG 16306: CVE-2026-125628

o  Andreas Schneider <asn@...ba.org>
    * BUG 16173: CVE-2026-120378

o  Jennifer Sutton <jennifersutton@...alyst.net.nz>
    * BUG 16245: CVE-2026-110538


Samba 4.23.14
=============

Changes since 4.23.13
---------------------

o  Muhammad Daffa <muhammaddaffa.info@...il.com>
    * BUG 16328: CVE-2026-135111

o  Zackary Loevseth <zloevseth@...il.com>
    * BUG 16214: CVE-2026-125635
    * BUG 16296: CVE-2026-125627

o  Weiqiang Meng <sunpeng_yewu1@...s.chinamobile.com>
    * BUG 16243: smbd: hosts allow/deny changes not enforced on existing
      sessions after reload-config

o  Stefan Metzmacher <metze@...ba.org>
    * BUG 16245: CVE-2026-110538
    * BUG 16295: CVE-2026-120972
    * BUG 16314: CVE-2026-126983
    * BUG 16344: CVE-2026-126983

o  Denis Rastyogin <gerben@...linux.org>
    * BUG 16306: CVE-2026-125628

o  Andreas Schneider <asn@...ba.org>
    * BUG 16173: CVE-2026-120378

o  Jennifer Sutton <jennifersutton@...alyst.net.nz>
    * BUG 16169: CVE-2026-120377
    * BUG 16245: CVE-2026-110538


#######################################
Reporting bugs & Development Discussion
#######################################

Please discuss this release on the samba-technical mailing list or by
joining the #samba-technical:matrix.org matrix room, or
#samba-technical IRC channel on irc.libera.chat.

If you do report problems then please try to send high quality
feedback. If you don't provide vital information to help us track down
the problem then you will probably be ignored.  All bug reports should
be filed under the Samba 4.1 and newer product in the project's Bugzilla
database (https://bugzilla.samba.org/).


======================================================================
== Our Code, Our Bugs, Our Responsibility.
== The Samba Team
======================================================================


================
Download Details
================

The uncompressed tarballs and patch files have been signed
using GnuPG (ID AA99442FB680B620).  The source code can be downloaded
from:

         https://download.samba.org/pub/samba/stable/

The release notes are available online at:

         https://www.samba.org/samba/history/samba-4.25.3.html
         https://www.samba.org/samba/history/samba-4.24.10.html
         https://www.samba.org/samba/history/samba-4.23.14.html

The security advisories are available at:

         https://www.samba.org/samba/security/CVE-2026-110538.html
         https://www.samba.org/samba/security/CVE-2026-120972.html
         https://www.samba.org/samba/security/CVE-2026-126983.html
         https://www.samba.org/samba/security/CVE-2026-120378.html

Our Code, Our Bugs, Our Responsibility.
(https://bugzilla.samba.org/)

                         --Enjoy
                         The Samba Team

