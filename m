X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/20/2
Message-ID: <ayetIp8_-iNwo5VU@donburi.himad.notcom.org>
Date: Sun, 20 Dec 2026 12:41:23 +0200
From: Valtteri Vuorikoski <vuori@...com.org>
To: oss-security@...ts.openwall.com
Subject: Samba 4.25.4, 4.24.11 and 4.23.15 Security Releases
Content-Type: text/plain; charset=utf-8

A Samba security release fixing a long list of issues was released on Dec
17. This includes several fixes to issues that allow domain takeover when using
the AD DC component. Note that this is a new release that follows the one from
Dec 10 (4.25.3 etc.), not a repost.

Copied from <https://www.samba.org/samba/history/samba-4.25.4.html>:

                   ==============================
                   Release Notes for Samba 4.25.4
                         December 17, 2026
                   ==============================


This is a security release in order to address the following defects:

o CVE-2026-151236: talloc array functions truncate large element counts to
                   32 bits

                   Code that passes a count above 4G to the talloc array
                   functions gets a much smaller array than requested, which
                   can lead to heap overflows in the calling code.

                   https://www.samba.org/samba/security/CVE-2026-151236.html


o CVE-2026-135115: Local privilege escalation via ncalrpc_as_system

                   A local unprivileged user can get a DCE/RPC session as NT
                   AUTHORITY\SYSTEM over Samba's local RPC sockets. On an AD
                   DC this allows taking over the domain.

                   https://www.samba.org/samba/security/CVE-2026-135115.html


o CVE-2026-125632: Unauthenticated heap disclosure in the svcctl RPC service

                   An anonymous client can read up to 8 KiB of server memory
                   per request through the svcctl QueryServiceStatusEx call.
                   Reporters used this to steal password hashes, the domain
                   controller's machine password and other users' SMB
                   session keys.

                   https://www.samba.org/samba/security/CVE-2026-125632.html


o CVE-2026-125636: Samba AD DC checks userAccountControl as a decimal value
                   but stores it as octal or hexadecimal, allowing a domain
                   takeover

                   A userAccountControl value with a leading zero passes the
                   permission checks of the Samba AD DC as a decimal number,
                   but is stored as an octal number with different bits. A
                   user who can create a computer object, e.g. any computer
                   account, can create a domain controller account and take
                   over the domain.

                   https://www.samba.org/samba/security/CVE-2026-125636.html


o CVE-2026-135112: Samba AD DC checks only the first of several
                   primaryGroupID values in a modify request, allowing a
                   domain takeover

                   An LDAP modify request with several replace operations on
                   primaryGroupID is checked with the first value, but the
                   last value is stored. A user who can write primaryGroupID
                   of an account can make it a member of Domain Admins.

                   https://www.samba.org/samba/security/CVE-2026-135112.html


o CVE-2026-142144: Samba AD DC numeric attribute OIDs allow duplicate
                   objectClass elements in an LDAP add request, allowing a
                   domain takeover

                   An LDAP add request that names an attribute both by its
                   name and by its numeric OID reaches the Samba AD DC
                   modules with two elements of the same attribute. Any
                   authenticated user can use this to bypass checks on
                   objectClass, forge a security principal and take over the
                   domain.

                   https://www.samba.org/samba/security/CVE-2026-142144.html


o CVE-2026-142146: Samba AD DC paged LDAP searches with numeric attribute
                   OIDs use freed memory

                   A paged LDAP search whose filter names an attribute by
                   its numeric OID keeps a filter that refers to memory of
                   the first request. The following pages compare directory
                   data against freed memory, which allows any authenticated
                   user to disclose memory of the LDAP server process.

                   https://www.samba.org/samba/security/CVE-2026-142146.html


o CVE-2026-142145: Samba AD DC frees a running search while it replaces
                   extended DNs in a modify request

                   An LDAP modify request that deletes a DN value given as
                   <SID=...> matching more than two objects, including
                   deleted ones, makes the Samba AD DC free the state of a
                   search that is still running. If such objects exist, any
                   authenticated user can trigger this use-after-free in the
                   LDAP server.

                   https://www.samba.org/samba/security/CVE-2026-142145.html


o CVE-2026-142149: Anonymous LDAP search request causes a double free in the
                   AD DC LDAP server

                   An unauthenticated client can make the LDAP server of an
                   Active Directory Domain Controller free memory twice with
                   a single search request against the RootDSE. This crashes
                   the LDAP server process and may allow the execution of
                   code as root.

                   https://www.samba.org/samba/security/CVE-2026-142149.html


o CVE-2026-120375: Unauthenticated clients can make AD DC services allocate
                   up to 256 MB per connection

                   The length of an incoming message on the TCP ports of the
                   KDC, kpasswd and other services of an Active Directory
                   Domain Controller was not limited. An unauthenticated
                   client can make the server allocate up to 256 MB per
                   connection, which can exhaust the memory of the server
                   (denial of service).

                   https://www.samba.org/samba/security/CVE-2026-120375.html


o CVE-2026-135113: Pre-authentication heap overflow in the AD DC LDAP server

                   An unauthenticated client can write data of its choice
                   behind the end of a heap buffer in the LDAP server of an
                   Active Directory Domain Controller, which may allow the
                   execution of code as root.

                   https://www.samba.org/samba/security/CVE-2026-135113.html


o CVE-2026-142147: Heap overflow in the Heimdal KDC while decoding the
                   transited field of a ticket

                   A crafted transited field in a ticket makes the embedded
                   Heimdal KDC of a Samba AD DC copy a huge amount of memory
                   into a zero-sized heap buffer. Any account that knows its
                   own key, e.g. a computer account, can trigger this with
                   an S4U2Proxy request.

                   https://www.samba.org/samba/security/CVE-2026-142147.html


o CVE-2026-154253: Heap overflow in the Heimdal Unicode string preparation,
                   reachable through PKINIT

                   An unauthenticated attacker can make the embedded Heimdal
                   KDC of a Samba AD DC with PKINIT enabled write behind the
                   end of a heap buffer, with a crafted certificate in a
                   PKINIT request.

                   https://www.samba.org/samba/security/CVE-2026-154253.html


o CVE-2026-154254: Heimdal interprets Kerberos addresses from the network as
                   internal structures with pointers

                   An authenticated user can crash the embedded Heimdal KDC
                   of a Samba AD DC and use it as a memory oracle, with
                   crafted addresses in a Kerberos request.

                   https://www.samba.org/samba/security/CVE-2026-154254.html


o CVE-2026-154252: Legacy PKINIT requests of the Heimdal KDC can be
                   redirected to another service

                   A man in the middle can change the service of a Windows
                   2000 style PKINIT request to the embedded Heimdal KDC of
                   a Samba AD DC with PKINIT enabled, and get a ticket of
                   the user for a service whose key it holds.

                   https://www.samba.org/samba/security/CVE-2026-154252.html
