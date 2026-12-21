X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/3
Message-ID: <a2153e40-ffdd-b3a1-d2c0-0b7fea9c8d80@apache.org>
Date: Mon, 21 Dec 2026 20:31:25 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107234: Apache Mynewt: Improper input validation in OIC (CoAP) message processing 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Mynewt through 1.15.0

Description:

Improper Input Validation vulnerability in Apache Mynewt OIC (CoAP) implementation.

The CoAP option parser did not validate extended option lengths against the remaining message length, the CoAP engine kept a pointer to a freed transaction after sending a non-confirmable message, and the OIC representation parser truncated array element counts, did not check array element types and sizes, ignored CBOR decoding errors and allocation failures, and did not validate the type of discovery response values. A specially crafted CoAP message sent by an unauthenticated network peer, or a response sent by a malicious OIC server, could make the device loop forever, free memory twice, or corrupt heap memory, leading to denial of service or memory corruption. This issue requires OIC support (net/oic) to be enabled; some of these issues require OIC server (OC_SERVER) or client (OC_CLIENT) support.

This issue affects Apache Mynewt: through 1.15.0.

Users are recommended to upgrade to version 1.16.0, which fixes the issue.

Credit:

Ho1aAs <xxy010605@...il.com> (reporter)

References:

https://github.com/apache/mynewt-core/commit/2643f8954e987c1bcca813f523770adef1585738
https://github.com/apache/mynewt-core/commit/3f51b5c7f6b0ca7f92f3976acb00c0e55c4f9d6f
https://github.com/apache/mynewt-core/commit/436f5ba541d462fa287b6ece586b5f88bdc6baa7
https://github.com/apache/mynewt-core/commit/756a88782c73ab2443a3cb5b57fb3cf223a93d20
https://github.com/apache/mynewt-core/commit/bd93db70d5a5710a8864dcef4b78f6b196011496
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107234

