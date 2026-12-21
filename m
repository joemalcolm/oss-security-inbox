X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/12
Message-ID: <747e25b3-dd99-3bec-6e4f-1da02c3be2b0@apache.org>
Date: Mon, 21 Dec 2026 20:34:51 +0000
From: Szymon Janc <janc@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-125420: Apache NimBLE: Out-of-bounds read in advertising data parsing in NimBLE host 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache NimBLE through 1.10.0

Description:

Out-of-bounds Read vulnerability in Apache NimBLE host advertising data parser.

An advertising data field with zero length caused an integer underflow of the field value length. A nearby unauthenticated advertiser could make host advertising data consumers read up to 255 bytes beyond the received data, exposing memory contents to the application. This issue requires the device to be scanning.

This issue affects Apache NimBLE: through 1.10.0.

Users are recommended to upgrade to version 1.11.0, which fixes the issue.

References:

https://github.com/apache/mynewt-nimble/commit/263e22a4210fad203cf90aef947078bf793ae118
https://mynewt.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125420

