X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/4
Message-ID: <50f02b94-caee-c49f-0aa4-57d21e0a47a2@iki.fi>
Date: Fri, 11 Dec 2026 12:37:51 +0200 (EET)
From: Harry Sintonen <sintonen@....fi>
To: oss-security@...ts.openwall.com
Subject: Dropbear 2026.95 release with fix to CVE-2026-146431 and more
Content-Type: text/plain; charset=utf-8

Since this hasn't been mentioned here already: Dropbear 2026.95 has been 
released with several security fixes. The release changes are listed in 
https://github.com/mkj/dropbear/releases/tag/DROPBEAR_2026.95 but here are 
the security related changes:

- Security: Fix network-visible timing variation in ecdsa signing
that could expose private keys. Number of signatures required:
P-256 64-bit ~1.3M-2.0M
P-256 32-bit ~1300-2000
P-384 64-bit ~335M-420M
P-384 32-bit ~26M-31M
P-521 64-bit ~3e13
P-521 32-bit ~5M-6M
(varies with 32/64 bit platforms)

The majority of the fix is in libtomcrypt. Builds with non-bundled
libtomcrypt require a patched/updated libtomcrypt system library.

Thanks to Lukas Gerlach for the report and advice.
Tracked as CVE-2026-146431


- dropbearkey: default to ecdsa p384 rather than ed25519.
dropbear -R will also use p384 as the default ecdsa curve.
>From Matt Johnston and Youfu Zhang


- dbclient: prefer ecdh p384 and p521 key exchange ahead of
ecdh p256 or curve25519. Recent advice seems to be that 256 bit
elliptic curves are insecure to some extent. For key derivation
Dropbear will already use hybrid PQC algorithms when peers
support that.


- Security: Fix out of bounds read with trailing comma in -m or -c.
There might be circumstances where untrusted arguments are passed
to -m or -c, the behaviour is unknown.
Patch from vantablack-core


- Fix checking permissions of authorized_keys file.
A regression in 2025.87 meant Dropbear would only check parent
directories, not the file itself. This is only an additional
safety check - writable authorized_keys would usually indicate
a wider problem already.
Reported by Kanishka De Silva and Sami Mirov


- Security: Disable unix stream forwards with authorized_keys "permitopen",
"restrict", or "no-port-forwarding" restrictions. Those are usually
intended for TCP forwards. OpenSSH's authorized_keys handling
disables those for streams, Dropbear should match it.
Reported by Rizwan Bedekar


- Security: scp: The fix in 2026.94 to clear setuid/setgid bits
on received files was incomplete.


- Security: Fix escaping terminal control codes in scp


- Security: Fix error messages sent by a scp peer
Patch from vantablack-core


- Fix heap overflow in getusershell(). This would occur parsing /etc/shells
which is root owned.
Patch from vantablack-core


-- 
l=2001;main(i){float o,O,_,I,D;for(;O=I=l/571.-1.75,l;)for(putchar(--l%80?
i:10),o=D=l%80*.05-2,i=31;_=O*O,O=2*o*O+I,o=o*o-_+D,o+_+_<4+D&i++<87;);puts
("  Harry 'Piru' Sintonen <sintonen@....fi> https://www.iki.fi/sintonen");}
