X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/8
Message-ID: <a39b6927-c350-58aa-db42-4430fd12321b@apache.org>
Date: Mon, 21 Dec 2026 20:33:22 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107749: Apache NimBLE: Reachable assertion in periodic advertising synchronization in NimBLE controller 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Reachable Assertion vulnerability in Apache NimBLE controller when synchronizing to periodic advertising.

The controller did not validate the channel map received in SyncInfo, either in an extended advertising PDU or in a Periodic Advertising Sync Transfer from a connected device, and stored the channel map received in a Channel Map Update Indication in periodic advertising data before validating it. It also left a chained PDU scheduled when the additional controller data of a periodic advertising PDU was invalid. A specially crafted PDU could trigger an assertion, resulting in a device reset (denial of service). If assertions are disabled, the controller may instead listen on an incorrect channel or corrupt its scheduler state. This issue requires periodic advertising support to be enabled and the device to be synchronizing or synchronized to a periodic advertising train, or accepting periodic advertising sync transfer.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Nevio Albaceli (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/51c6a967fb5aec2a87a41a6f6d86b464286b981a
https://github.com/apache/mynewt-nimble/commit/23c8766fea1295961b71796329fafc5f477a148f
https://github.com/apache/mynewt-nimble/commit/dc80c7a01c936043ee9fc8255354ad289d92263c
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107749

