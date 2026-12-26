X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/8
Message-ID: <0b4fdaeb-e692-0f95-559c-77ac3d966dbd@apache.org>
Date: Sat, 26 Dec 2026 15:33:31 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-120321: Apache MINA SSHD: File handle leak on error path in SFTP 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 3.1: 6.5 (medium) CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H

Affected versions:

- Apache MINA SSHD 1.0.0 before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

File handle leak on an error path in component sshd-sftp in Apache MINA SSHD versions 1.0.0 to 2.20.1 and 3.0.0-M1 to 3.0.0-M7 can lead to a OS file handle exhaustion.




Apache MINA SSHD is a Java library for client- and server-side SSH. The server-side SFTP support has a file handle leak in an error path that may lead to OS file handle exhaustion for the Java process of the server.




Users are recommended to upgrade to versions 2.21.0 or 3.0.0-M8, which fix this issue.

Credit:

Wanxin Yin (MegaVector / yaklang.io) (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-120321

