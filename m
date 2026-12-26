X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/10
Message-ID: <2cbfe8aa-7e40-0f3b-dfa5-45d8b56dc4fa@apache.org>
Date: Sat, 26 Dec 2026 15:33:39 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133125: Apache MINA SSHD: Pre-auth OOM 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 3.1: 7.5 (high) CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H

Affected versions:

- Apache MINA SSHD before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

An out-of-memory condition in component sshd-core of Apache MINA SSHD, versions < 2.21.0 and 3.0.0-M1 to 3.0.0-M7, may lead to pre-auth DoS in SSH servers implemented using the library.




Apache MINA SSHD is a library for client- and server-side SSH. A bug in component sshd-core can be triggered by a malicious client and may lead to pre-auth DoS via OOM.




Users are recommended to upgrade to versions 2.21.0 or 3.0.0-M8, which fix this issue.

Credit:

Dickson Wu (SEAL & CertiK) (finder)
Vontee of Asiainfo-sec (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133125

