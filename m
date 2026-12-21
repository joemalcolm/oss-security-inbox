X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/14
Message-ID: <37cba151-5e00-4631-c867-2d804b0d4452@apache.org>
Date: Mon, 21 Dec 2026 20:35:38 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125422: Apache NimBLE: Use after free and NULL pointer dereference in EATT in NimBLE host 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Use After Free vulnerability in Apache NimBLE host Enhanced ATT (EATT).

The host freed the EATT bearer context while events referencing it were still queued, and when selecting an EATT bearer for sending ATT PDUs it did not check that the bearer was already connected, so a bearer whose L2CAP channel was still being established had no channel assigned. A connected peer disconnecting an EATT channel while such an event was pending, or not responding to the L2CAP Credit Based Connection Request, could cause a use after free and a double free of buffers, or a NULL pointer dereference when a GATT procedure or notification is sent, leading to memory corruption or a device crash (denial of service). This issue requires EATT (BLE_EATT_CHAN_NUM) to be enabled, which is disabled by default.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Nick Simpson (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/5ce1ce740673213971bd2d8eecd2f594dba00023
https://github.com/apache/mynewt-nimble/commit/98bae95a23f7cd415ad3e4525482968012817fe6
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125422

