X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/6
Message-ID: <87cxrlp0mt.fsf@gentoo.org>
Date: Tue, 01 Dec 2026 13:54:18 +0000
From: Sam James <sam@...too.org>
To: oss-security@...ts.openwall.com
Subject: Fwd: [exim-announce] Exim Security Release - 4.100.3
Content-Type: text/plain; charset=utf-8


-------------------- Start of forwarded message --------------------
Date: Tue, 1 Dec 2026 12:13:01 +0000
To: Exim Announcements <exim-announce@...ts.exim.org>
Subject: [exim-announce] Exim Security Release - 4.100.3
From: Bernard Quatermass via Exim-announce <exim-announce@...ts.exim.org>
Cc: Bernard Quatermass <bernardq@...m.org>


Dear Exim users,

The Exim maintainers are releasing an additional security fix for one security issue.


  * GCVE-25-2026-11-82-1 - Fix an OOB write resulting from header decode

Identifier: EXIM-Security-2026-11-82.1 (GCVE-25-2026-11-82-1)
Area: SMTP reception
Severity: High

Extended version of fix in 4.100.2

A remote attacker can cause a write outside an allocated area,
followed by an expansion operation done with root privilege.


Downloads
---------

The new version is available from the usual locations:

- https://ftp.exim.org/pub/exim/exim4/
- https://code.exim.org/exim/exim (branch master, tag exim-4.100.3)

The release tag exim-4.100.3, signed by

*  key ID 0xBCE58C8CE41F32DF
     Email: jgh@...m.org



SIZE(00-sha256sums.txt) = 1833
SIZE(00-sha512sums.txt) = 2985
SIZE(00-sizes.txt) = 762
SIZE(exim-4.100.3.tar.bz2) = 2185573
SIZE(exim-4.100.3.tar.gz) = 2752035
SIZE(exim-4.100.3.tar.xz) = 2008360
SIZE(exim-html-4.100.3.tar.bz2) = 651297
SIZE(exim-html-4.100.3.tar.gz) = 900690
SIZE(exim-html-4.100.3.tar.xz) = 640120
SIZE(exim-info-4.100.3.tar.bz2) = 485346
SIZE(exim-info-4.100.3.tar.gz) = 653777
SIZE(exim-info-4.100.3.tar.xz) = 487072
SIZE(exim-pdf-4.100.3.tar.bz2) = 2219485
SIZE(exim-pdf-4.100.3.tar.gz) = 2250789
SIZE(exim-pdf-4.100.3.tar.xz) = 2183016
SIZE(exim-postscript-4.100.3.tar.bz2) = 1172433
SIZE(exim-postscript-4.100.3.tar.gz) = 1572703
SIZE(exim-postscript-4.100.3.tar.xz) = 1161016
SIZE(exim-texinfo-4.100.3.tar.bz2) = 458998
SIZE(exim-texinfo-4.100.3.tar.gz) = 614517
SIZE(exim-texinfo-4.100.3.tar.xz) = 462132

SHA2-256(00-sha256sums.txt) = 1724d3145759f5faec1e7e99da4254b536e8c2141067b50ff1db92323ad09ed9
SHA2-256(00-sha512sums.txt) = f23166418ddd9c143e6de680a2aee6410c297682b124134357f7483b5026535a
SHA2-256(00-sizes.txt) = f6668d071529926800b778d35768ef7c35bba3f24d210a5f706ab47e4b839c9c
SHA2-256(exim-4.100.3.tar.bz2) = 989c9b836f691b4a02821bf701d064828baf315944284f81c52a081946dc28cf
SHA2-256(exim-4.100.3.tar.gz) = 3b19383da79560a3c35939da1dd28bb59f9c89875622b69ef2e1d1e019ed4a69
SHA2-256(exim-4.100.3.tar.xz) = 7eb66eb6b66bbf521e4bc3e30df6e4d8d7773447853916c0e0b4f290ad2a8086
SHA2-256(exim-html-4.100.3.tar.bz2) = 2bc12c805be71b239f1e5a667a0ad1e3d4947f141d0a68bab72e844c13dcc873
SHA2-256(exim-html-4.100.3.tar.gz) = 131783ef46d0930132f60a445863c7cf1ccd8af6144bd1dabb56e0a6f8d710a0
SHA2-256(exim-html-4.100.3.tar.xz) = 96e0e59dde18908bbd0836b78231779830f064e06d444489d1aca38cd9055ecd
SHA2-256(exim-info-4.100.3.tar.bz2) = 78aac2962e054f4a0094506d1e968cad7fd385cb4ecafec6cad1734dccaf7ab2
SHA2-256(exim-info-4.100.3.tar.gz) = 213fcc3b341c57e506b75125fe25d80466265f555cc6427fd4be3c13e64e3fbb
SHA2-256(exim-info-4.100.3.tar.xz) = d952c4792ab8e4f3f94080e9a4a37743ba537d8bafe6792bdb1605efc982139c
SHA2-256(exim-pdf-4.100.3.tar.bz2) = 6924d6d4f9629abf1b06b7f101b729fffd47b4ee4806672fc384628040e0582d
SHA2-256(exim-pdf-4.100.3.tar.gz) = ecc28f9f99a82efe3c4affed3a5604908602d2802bb675157e6624bc2ae14752
SHA2-256(exim-pdf-4.100.3.tar.xz) = 220eceaa9728ab31da752255a68071f909b6039a8a5f44da5c4ed9c4ebe3a345
SHA2-256(exim-postscript-4.100.3.tar.bz2) = e488ddc74cb436fa7c45d6d370956a2e4543431ce1b9ddedb3b527a771799e06
SHA2-256(exim-postscript-4.100.3.tar.gz) = af4ff6fc0323f819b6a4fb98055b531e29c7f8fb9ccb149f445dc2445e2e821e
SHA2-256(exim-postscript-4.100.3.tar.xz) = b14d4d9c6d5ab8ac29fb01bcce4eecc66fe012c3fa2af906fd77ef88b1bb1184
SHA2-256(exim-texinfo-4.100.3.tar.bz2) = dc7e6efe51ab5bd484961010d55732bb6861dd24c2d0d3d5ffcd4f169bbb1ea5
SHA2-256(exim-texinfo-4.100.3.tar.gz) = cd4f43daf6059249c3808b9040253f7fe6c48307a21d5fbdcf67147880c5f390
SHA2-256(exim-texinfo-4.100.3.tar.xz) = 135c10052b09fd70f91f078b1ebfc9837d60d4917a47b42f1fb6bea438e076f4



-- 
Bernard Quatermass



Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (665 bytes)


-- 
## subscription configuration (requires account):
##   https://lists.exim.org/mailman3/postorius/lists/exim-announce.lists.exim.org/
## unsubscribe (doesn't require an account):
##   exim-announce-unsubscribe@...ts.exim.org
## Exim details at https://www.exim.org/
## Please use the Wiki with this list - https://code.exim.org/exim/wiki/wiki


-------------------- End of forwarded message --------------------


Download attachment "signature.asc" of type "application/pgp-signature" (419 bytes)
