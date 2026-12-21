X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/16
Message-ID: <d5c76372-926a-174b-a874-cf19ef67e879@apache.org>
Date: Mon, 21 Dec 2026 20:36:22 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125428: Apache NimBLE: Out-of-bounds access in NimBLE LE Audio broadcast sink and BASS 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Improper Input Validation vulnerability in Apache NimBLE LE Audio broadcast sink and Broadcast Audio Scan Service (BASS).

The broadcast sink used the number of subgroups received in the Broadcast Audio Source Endpoint (BASE) without checking it against the size of the subgroups array. BASS looked up the handler for an opcode written to the Control Point characteristic using the size of the handler table in bytes instead of the number of entries, and stored the full length of Add Source and Modify Source metadata that was truncated to the metadata buffer. A nearby unauthenticated device broadcasting a specially crafted BASE could make a synchronizing sink write past the subgroups array, and a connected peer could make the host read beyond the BASS handler table and call a function pointer from out-of-bounds memory, or make the Receive State characteristic disclose memory beyond the metadata buffer, leading to memory corruption, information disclosure or denial of service. This issue requires the LE Audio broadcast sink (BLE_AUDIO_BROADCAST_SINK) or BASS (BLE_SVC_AUDIO_BASS, with a paired peer, which is possible with Just Works pairing) to be enabled.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

서영재 (0JAE) (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/94b12fa4b93af0d583f78ae993f2b299c3ae0945
https://github.com/apache/mynewt-nimble/commit/93a6bcbbdd27a5fe74d7a6405eb1ea804a6ab528
https://github.com/apache/mynewt-nimble/commit/af136a9db21a45be7e453a0841314d431c0fcc28
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125428

