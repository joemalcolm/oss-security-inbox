X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/12
Message-ID: <690470c7-2b45-5aef-31ab-c52712f96d26@apache.org>
Date: Sat, 26 Dec 2026 15:34:48 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-147699: Apache MINA SSHD: Improper client-side authentication 
Content-Type: text/plain; charset=utf-8

Severity: moderate 
    CVSS 3.1: 5.9 (medium) CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N

Affected versions:

- Apache MINA SSHD before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

A bug in the client-side implementation in sshd-core in Apache MINA SSHD, versions < 2.21.0 and 3.0.0-M1 to 3.0.0-M7, can enable a man-in-the-middle attacker to trick the client into accepting data from the attacker before the initial key exchange is done.




Apache MINA SSHD is a Java library for client- and server-side SSH.




This vulnerability affects only the client side of Apache MINA SSHD. The client session will not be able to write any data (and the attacker thus not be able to see any data from the client) because the initial key exchange is stalled. But in some circumstances an attacker would be able to send channel data to the client, which the client would process not as part of the key exchange but as channel data.




Users are recommended to upgrade to versions 2.21.0 or 3.0.0-M8, which fix this issue.

Credit:

Fabian Bäumer, Ruhr University Bochum (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-147699

