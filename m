X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/2
Message-ID: <b4124553-049e-2c58-d30a-ee57373ff637@apache.org>
Date: Mon, 21 Dec 2026 20:30:49 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107233: Apache Mynewt: Improper input validation in mcumgr device management request handling 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Mynewt through 1.15.0

Description:

Improper Input Validation vulnerability in Apache Mynewt mcumgr device management subsystem.

The CBOR attribute decoder (cborattr) used by mcumgr did not limit the nesting depth of skipped values, did not check that string arrays fit in the destination buffer, could leave decoded strings unterminated or uninitialized, and accepted negative values for unsigned attributes. In addition, the shell command execution handler used uninitialized arguments for requests without arguments, and the serial (UART) transport asserted on back-to-back request lines and could overflow a stack buffer when sending some responses. Specially crafted management requests could lead to memory corruption, stack exhaustion, disclosure of device memory through the echo, statistics, file system and image upload commands, or a device reset (denial of service). Some of these issues require shell command execution over the management protocol (SHELL_BRIDGE) or the serial transport (SMP_UART) to be enabled.

This issue affects Apache Mynewt: through 1.15.0.

Users are recommended to upgrade to version 1.16.0, which fixes the issue.

References:

https://github.com/apache/mynewt-core/commit/5a318392aacad77bf43906946db403538adcaa62
https://github.com/apache/mynewt-core/commit/579e3af0ebfe57248d0936583b2a9acd3df6b980
https://github.com/apache/mynewt-core/commit/3d34c6085c51702762a61487ec5c478dea715e91
https://github.com/apache/mynewt-core/commit/c544f4562a3087fc9b596eb70afd3e9f1724c72a
https://github.com/apache/mynewt-core/commit/531a6145cfbbc474db38aa7697921d493bc671af
https://github.com/apache/mynewt-core/commit/f86369b509beafce6aeb00f6470ea67a6cbddfba
https://github.com/apache/mynewt-core/commit/371617e6a4858675b70a32b18da11328f0f4d584
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107233

