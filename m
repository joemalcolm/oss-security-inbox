X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/9
Message-ID: <2db3feac-d93e-2d1d-536a-a3d26ea72417@apache.org>
Date: Sat, 26 Dec 2026 15:33:35 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-124322: Apache MINA SSHD: Possible memory exhaustion in server-side SCP with WinSCP clients 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 3.1: 6.5 (medium) CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H

Affected versions:

- Apache MINA SSHD 2.5.0 before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

Possible memory exhaustion in sshd-scp in Apache MINA SSHD, versions 2.5.0 to 2.20.1 and 3.0.0-M1 to 3.0.0-M7 with WinSCP clients.




Apache MINA SSHD is a library for client- and server-side SSH. When its SCP implementation detects a WinSCP client, it provides a limited shell to support some commands commonly sent by WinSCP. When reading commands, this shell would read and buffer characters until a newline was encountered without limit. A malicious client never sending a newline could exhaust server-side memory of the Java process.




Users are recommended to upgrade to version 2.21.0 or 3.0.0-M8, which fix this issue. There is a new maximum command length setting that server implementors can set; by default command lines are now capped at 32k characters.

Credit:

Alex Palinkash (finder)
Vontee of Asiainfo-sec (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-124322

