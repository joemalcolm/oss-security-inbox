X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/13
Message-ID: <f23b01db-e247-b090-ee51-ff4837e26370@apache.org>
Date: Mon, 21 Dec 2026 20:35:12 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125421: Apache NimBLE: Memory leak in Multiple Handle Value Notification handling in NimBLE host 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Missing Release of Memory after Effective Lifetime vulnerability in Apache NimBLE host ATT server.

The host leaked a buffer for every malformed ATT Multiple Handle Value Notification. A connected, unauthenticated peer could exhaust the shared buffer pool, stopping communication on all connections (denial of service). This issue requires support for Multiple Handle Value Notifications (BLE_ATT_SVR_NOTIFY_MULTI, enabled by default with BLE_VERSION 52 or newer).

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

References:

https://github.com/apache/mynewt-nimble/commit/d44c8018aee8d4c8e345cbc269eaec459953367f
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125421

