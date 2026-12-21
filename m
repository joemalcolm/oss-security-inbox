X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/15
Message-ID: <ca9697e8-aa47-ef79-2e0b-d88e90aa650b@apache.org>
Date: Mon, 21 Dec 2026 20:36:00 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125425: Apache NimBLE: Out-of-bounds access and memory leak in Bluetooth Mesh provisioning in NimBLE 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Improper Input Validation vulnerability in Apache NimBLE Bluetooth Mesh provisioning.

The Total Length field of a received PB-ADV Transaction Start PDU was not validated against the receive buffer size, the received segment and the number of segments, a PB-ADV Transaction Continuation PDU with segment index 0 was accepted before Transaction Start was received, and buffers allocated for sending provisioning PDUs were never freed. A nearby unauthenticated device could make an unprovisioned device read beyond the PB-ADV receive buffer or write before it, use the provisioning acknowledgement as an oracle to disclose adjacent memory contents, or exhaust the shared buffer pool by repeatedly opening a provisioning link and sending malformed PDUs, resulting in memory corruption or denial of service. This issue requires Bluetooth Mesh provisioning to be enabled and the device to be unprovisioned.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Seyed Behnam Andarzian (reporter)
Dickson Wu (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/839b66a2466347372e79dd7ee932823003f48be3
https://github.com/apache/mynewt-nimble/commit/34a74689dacced3c928484fb66ef79acefa4102d
https://github.com/apache/mynewt-nimble/commit/702b8d66b9a692e6274e5fab2145e7aa22b7033c
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125425

