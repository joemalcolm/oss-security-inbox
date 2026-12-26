X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/26/11
Message-ID: <b254a051-873b-f958-7c72-b61575544da7@apache.org>
Date: Sat, 26 Dec 2026 15:33:43 +0000
From: Thomas Wolf <twolf@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-145781: Apache MINA SSHD: Server accepts multiple service requests for the same service 
Content-Type: text/plain; charset=utf-8

Severity: important 
    CVSS 3.1: 8.1 (high) CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N

Affected versions:

- Apache MINA SSHD before 2.21.0
- Apache MINA SSHD 3.0.0-M1 before 3.0.0-M8

Description:

Improper workflow enforcement in component sshd-core in Apache MINA SSHD, versions <= 2.20.1 and 3.0.0-M1 to 3.0.0-M7 can lead to an SSH server accepting multiple SSH_MSG_SERVICE_REQUESTs for the same SSH service.




Apache MINA SSHD is a Java library for client- and server-side SSH. The server may accept multiple SSH_MSG_SERVICE_REQUESTs for an already running service. If that service is the authentication service "ssh_userauth" and authentication has not yet completed, counters for the number of failed log-in attempts and the like are reset. The client can in this way bypass restrictions on the number of failed log-in attempts. If the server additionally uses a org.apache.sshd.server.auth.pubkey.CachingPublicKeyAuthenticator, it is possible for a client to force a sequence of events that in the end allow it to successfully authenticate with its key but with the name of another user.




Users are recommended to upgrade to versions 2.21.0 or 3.0.0-M8, which fix this issue.

Credit:

Özgün Kültekin (wakefield.co) (finder)
F1Security Team HLML (@HLMLSAMDO) (finder)
Vontee of Asiainfo-sec (finder)

References:

https://mina.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-145781

