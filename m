X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/11
Message-ID: <d3b6bcd3-85bc-b96f-8169-22611868a5f0@apache.org>
Date: Mon, 21 Dec 2026 20:34:26 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125417: Apache NimBLE: Authentication bypass and bond overwrite in NimBLE host security manager 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Improper Authentication vulnerability in Apache NimBLE host security manager.

When initiating LE legacy pairing with passkey or OOB authentication, the host accepted a pairing confirm value from the peer before sending its own. During key distribution the host also accepted keys that were not negotiated and did not validate the identity address distributed by the peer. In addition, the host reported a received Pairing Failed PDU with the reserved reason 0 to the application as a successful encryption change. A malicious pairing peer could complete pairing without knowledge of the passkey or OOB data, resulting in a bond flagged as authenticated (MITM protected) with keys known to the attacker, or, even using Just Works pairing, overwrite the stored bond of another, trusted device or replace the keys of a Secure Connections bond while the bond kept its security properties. A peer could also make the application treat a link as encrypted while it was not. Legacy pairing is enabled by default; overwriting bonds requires bonding to be enabled.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Nick Simpson (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/196b960f5ddf803906a408cf1a1135ae5e0a08fa
https://github.com/apache/mynewt-nimble/commit/5917004e89cdff115d488a7116af48389e95c9c3
https://github.com/apache/mynewt-nimble/commit/f1a7820a276827852f1f0059855a6ef6ce392485
https://github.com/apache/mynewt-nimble/commit/2882363a8bc104e2a26115e130fe5dfa7c6d87b1
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125417

