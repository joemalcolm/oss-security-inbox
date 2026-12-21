X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/6
Message-ID: <b533a210-dc98-c36f-fdef-9117398c4865@apache.org>
Date: Mon, 21 Dec 2026 20:32:37 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125426: Apache Mynewt: Improper input validation in USB mass storage drivers 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Mynewt through 1.15.0

Description:

Improper Input Validation vulnerability in Apache Mynewt TinyUSB mass storage drivers (msc_flash and msc_fat_view).

The mass storage flash driver did not check the logical block address of READ10 and WRITE10 commands against the exported flash area, computed flash addresses with 32-bit arithmetic, and erased whole flash sectors, including flash outside of the exported area, when writing a single block. The FAT view driver parsed long file name entries, FAT chains and root directory entries written by the host without checking the size of fixed size buffers, and did not handle transfers that were not a multiple of the sector size. A USB host could read, erase and overwrite any part of the flash, including the bootloader and firmware images, write past buffers on the stack and in static memory, or make the device hang or reset. This issue requires one of the USB mass storage drivers to be enabled and the attacker to have access to the device USB port.

This issue affects Apache Mynewt: through 1.15.0.

Users are recommended to upgrade to version 1.16.0, which fixes the issue.

References:

https://github.com/apache/mynewt-core/commit/d5746e99b239619bf734edc3ed063e200a207fff
https://github.com/apache/mynewt-core/commit/c82d3ba3e2a56f88e44cf7a128ec878b539fe88d
https://github.com/apache/mynewt-core/commit/49a4e49ab774bc135a26bdd8993afc181f14d89b
https://github.com/apache/mynewt-core/commit/97f2bcf723de765476a480c1501e445c026d7090
https://github.com/apache/mynewt-core/commit/baae56f502ed6b61fadd9618c8f1142080737eec
https://github.com/apache/mynewt-core/commit/2fbd99fe27a102789e371de81fdc86a5491bfd61
https://github.com/apache/mynewt-core/commit/0b38b1cda2441f190073213d28ab9d9dfa066c6a
https://github.com/apache/mynewt-core/commit/fcd955de9872cc6dd580de8fd856208692182023
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125426

