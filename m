X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/5
Message-ID: <c6db3105-ee53-ad6e-da13-c9256afdbf5b@apache.org>
Date: Mon, 21 Dec 2026 20:32:15 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125413: Apache Mynewt: Out-of-bounds read and reachable assertion in lwIP socket receive 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Mynewt through 1.15.0

Description:

Out-of-bounds Read vulnerability in Apache Mynewt lwIP socket adaptation layer (lwip_mn).

The TCP and UDP receive handlers copied chained packet buffers using the length of the first buffer for every element of the chain, reading beyond shorter buffers and exposing heap memory in data delivered to the application. The TCP receive handler also asserted when no buffers were available for received data. A remote network peer could cause disclosure of device memory or a device reset (denial of service). This issue requires the lwIP network stack to be used.

This issue affects Apache Mynewt: through 1.15.0.

Users are recommended to upgrade to version 1.16.0, which fixes the issue.

References:

https://github.com/apache/mynewt-core/commit/309fa118a2c7e09b1dd3d27ca19f565980e51a7d
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125413

