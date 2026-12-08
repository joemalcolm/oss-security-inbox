X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/2
Message-ID: <cL8bvZjM6KS7Mh4AU8902ns1FS03UEIkcqdJ4Ptin5VdMIhHT6dFlYqC8EsQ2kez7lHp448RaE1qTJumxYfy5mbc0irJghyczvQ3ZPFgrMo=@secints.com>
Date: Tue, 08 Dec 2026 00:31:16 +0000
From: SECINTS <office@...ints.com>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Subject: @shelf/aws-lambda-libreoffice (npm) <= 8.0.5: OS command injection
Content-Type: text/plain; charset=utf-8

Subject:

Hello,

SECINTS has published an advisory for an OS command injection vulnerability (CWE-78) in the npm
package @shelf/aws-lambda-libreoffice, all versions up to and including 8.0.5. The exported
convertTo(filename, format) passes both arguments into a shell command string executed via
child_process.exec without escaping, so an application that lets untrusted input reach either
argument allows arbitrary command execution. No fixed version exists.

The vendor was notified on 2026-11-08 with a disclosure date of 2026-12-08 and did not respond.
A CVE ID has been requested from MITRE.

Advisory:
https://github.com/SECINTS/security-research/blob/main/advisories/SECINTS-2026-001-shelf-aws-lambda-libreoffice.md

Regards,SECINTS

SECINTS e.U.

Salzgries 19/6

1010 Vienna, Austria

office@...ints.com

+43 690 10 44 0002

Gesendet mit [Proton Mail](https://proton.me/mail/home): Ein sicherer E-Mail-Dienst.
