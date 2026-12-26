X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/7
Message-ID: <57076a65-f68c-3bed-b3f7-225490df1f2e@apache.org>
Date: Sat, 26 Dec 2026 15:33:26 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-113878: Apache MINA SSHD: Missing critical step in gssapi-with-mic SSH authentication 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 3.1: 8.1 (high) CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N

Affected versions:

- Apache MINA SSHD 0.6.0 before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

Missing critical step in gssapi-with-mic SSH authentication in sshd-core in Apache MINA SSHD, versions 0.6.0 to 2.20.1 and 3.0.0-M1 to 3.0.0-M7.




Apache MINA SSHD is a Java library for client- and server-side SSH. In the server-side implementation of gssapi-with-mic authentication, checking the MIC can be bypassed.




Users are recommended to upgrade to version 2.21.0 or 3.0.0-M8, which fix this issue.

Credit:

MUTED CYBERSECURITY S.L. (finder)
Vontee of Asiainfo-sec (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-113878

