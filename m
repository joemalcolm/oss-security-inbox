X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/18/8
Message-ID: <875wwq5gaf.fsf@gentoo.org>
Date: Fri, 18 Dec 2026 23:18:32 +0000
From: Sam James <sam@...too.org>
To: oss-security@...ts.openwall.com
Subject: Fwd: krb5-1.22.5 is released
Content-Type: text/plain; charset=utf-8


-------------------- Start of forwarded message --------------------
Date: Fri, 18 Dec 2026 12:43:31 -0500
To: kerberos-announce@....edu
From: "Greg Hudson" <ghudson@....edu>
Subject: krb5-1.22.5 is released

The MIT Kerberos Team announces the availability of MIT Kerberos 5
Release 1.22.5.  Realm operators who have upgraded to release 1.22.4 
since Monday should upgrade to 1.22.5 post-haste, as a kadmind denial of 
service fix in 1.22.4 inadvertently created a serious security regression.

Please see below for a list of some major changes
included, or consult the README file in the source tree for a more
detailed list of significant changes.

RETRIEVING KERBEROS 5 RELEASE 1.22.5
====================================

You may retrieve the Kerberos 5 Release 1.22.5 source from the
following URL:

             https://kerberos.org/dist/

The homepage for the krb5-1.22.5 release is:

             https://web.mit.edu/kerberos/krb5-1.25/

Further information about Kerberos 5 may be found at the following
URL:

             https://web.mit.edu/kerberos/

and at the MIT Kerberos Consortium web site:

             https://www.kerberos.org/

Major changes in 1.22.5 (2026-12-18)
====================================

This is a bug fix release.  It follows closely after release 1.22.4 due 
to a regression in kadmind.

* Fix a kadmind regression in the 1.22.4 release that allows a
   password change request to trigger a free of an invalid pointer
   [CVE-2026-155441].

* Change ksu to follow the normal configuration rules for principal
   authorization to accounts if no .k5login or .k5users file exists in
   the account home directory.
_______________________________________________
kerberos-announce mailing list
kerberos-announce@....edu
https://mailman.mit.edu/mailman/listinfo/kerberos-announce
-------------------- End of forwarded message --------------------

Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
