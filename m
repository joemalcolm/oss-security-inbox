X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/9
Message-ID: <5f620860-f8a7-0795-2a23-caff2acaee9e@apache.org>
Date: Mon, 21 Dec 2026 20:33:42 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107760: Apache NimBLE: Out-of-bounds read in extended advertising PDU handling in NimBLE controller 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Out-of-bounds Read vulnerability in Apache NimBLE controller when processing received extended advertising PDUs.

The controller did not check that the extended header length of a received extended advertising PDU covers all header fields indicated as present. A specially crafted PDU sent by a nearby unauthenticated device could cause the controller to read beyond the received data. When active scanning is used, some of those bytes could be transmitted over the air in a scan request. This issue requires extended advertising support to be enabled and the device to be scanning.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Tristan Madani (reporter)
K-ANOY (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/c01acb720986ebc71b7336e40d6b96768d742fad
https://github.com/apache/mynewt-nimble/issues/2353
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107760

