X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/7
Message-ID: <1ea55003-5518-fd0e-6920-a26f35cc4301@apache.org>
Date: Mon, 21 Dec 2026 20:32:59 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125427: Apache Mynewt: Stack buffer overflow in JSON string decoding 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Mynewt through 1.15.0

Description:

Stack-based Buffer Overflow vulnerability in Apache Mynewt JSON decoder (encoding/json).

The decoder checked the length of decoded string values only for regular characters and not for escape sequences. A specially crafted JSON document containing a string with many escape sequences could write attacker controlled data past a buffer on the stack, leading to memory corruption, code execution or denial of service. This issue affects applications that use the JSON decoder to process untrusted input.

This issue affects Apache Mynewt: through 1.15.0.

Users are recommended to upgrade to version 1.16.0, which fixes the issue.

Credit:

Pratik Shrestha (reporter)

References:

https://github.com/apache/mynewt-core/commit/d87a42d832fdd158a5ce337e69ffc18668c74baa
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125427

