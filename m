X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/17
Message-ID: <d9654756-74d0-4350-b9d9-72b865bb0b98@apache.org>
Date: Mon, 21 Dec 2026 20:36:48 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-151692: Apache NimBLE: Improper input validation in link layer control procedures in NimBLE controller 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Improper Input Validation vulnerability in Apache NimBLE controller in the central role.

The controller answered an LL_PAUSE_ENC_RSP PDU that it did not request and, during key refresh, accepted other PDUs after LL_PAUSE_ENC_RSP was received, which could schedule an encryption restart while no encryption procedure was in progress. It also stored the parameters of a received LL_CONNECTION_PARAM_REQ before validating them, so a request rejected later could change a connection update that was already queued, including setting the connection interval to 0. A connected peer could trigger an assertion or make the link layer stop progressing, resulting in a device reset or hang (denial of service). No pairing is required. This issue requires the controller to be used in the central role.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

Credit:

Nevio Albaceli (reporter)

References:

https://github.com/apache/mynewt-nimble/commit/fa378fb9616a772fc86919ff7f6c7d49e42e319b
https://github.com/apache/mynewt-nimble/commit/607a6763e152e07e8997aef3ae40c78320c359ed
https://github.com/apache/mynewt-nimble/commit/007bd2d18117000c476c6f18406d1164d134c596
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-151692

