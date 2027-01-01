X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/10
Message-ID: <87qzevvjk6.fsf@gentoo.org>
Date: Fri, 01 Jan 2027 22:44:09 +0000
From: Sam James <sam@...too.org>
To: oss-security@...ts.openwall.com
Subject: Re: Qt 5.9 to 6.12.1: TLS certificate check can be bypassed for IPv6 addresses
Content-Type: text/plain; charset=utf-8

Mohammed al-Ramadany <me@...jective.work> writes:

> Hello,
>
> when a Qt program connects to an IPv6 address, somebody on the network
> path can pose as the server. Qt 5.9 to 6.12.1 are affected. There is no
> fix yet, but a patch is attached.
>
> All they need is a certificate for an IPv6 address of their own, with
> that address in the CN. GlobalSign, DigiCert and SSL.com issue such
> certificates, one of each is attached. Let's Encrypt does not, it leaves
> the CN empty.
>
> The name check of Qt 6.12.1 accepts all three for ::1 and every other
> IPv6 address I tried. QUrl::toAce() turns any IPv6 address into an empty
> string, so isMatchingHostname() in qsslsocket.cpp finds the two equal.
>
> In a test with my own CA, Nextcloud's nextcloudcmd sent its user name and
> password to such a server.
>
> Qt has known since 24 December (INC-12875). There is no CVE number yet.

I think it's fair to note that Thiago did respond the other day, and
said they acknowledge your report, they think it's a real issue (though
with low severity), and that the relevant people were not in the office
yet to handle it.

>
> Found and tested by AI agents working for me.
>
> Regards,
> Mohammed

qt_ipv6_certificate_fix.diff:
--- a/src/network/ssl/qsslsocket.cpp
+++ b/src/network/ssl/qsslsocket.cpp
@@ -3032,6 +3032,12 @@
     }
 
     const QString lowerPeerName = QString::fromLatin1(QUrl::toAce(peerName));
+    // toAce() returns an empty string for anything that is not a valid host
+    // name, for example an IPv6 address. It would also do so for a common name
+    // like "Some Company", and the two empty strings would match.
+    if (lowerPeerName.isEmpty())
+        return false;
+
     const QStringList commonNames = cert.subjectInfo(QSslCertificate::CommonName);
 
     for (const QString &commonName : commonNames) {

Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
