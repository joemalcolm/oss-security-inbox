X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/19
Message-ID: <3b0f63a5-3f00-416a-e7e7-de4f26f4e0a6@apache.org>
Date: Thu, 03 Dec 2026 20:39:42 +0000
From: "Christopher L. Shannon" <cshannon@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-144427: Apache ActiveMQ Client, Apache ActiveMQ Broker, Apache ActiveMQ All, Apache ActiveMQ: CVE-2026-39304: Correction to affected versions 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache ActiveMQ Client before 5.19.5
- Apache ActiveMQ Client 6.0.0 before 6.2.4
- Apache ActiveMQ Broker before 5.19.5
- Apache ActiveMQ Broker 6.0.0 before 6.2.4
- Apache ActiveMQ All before 5.19.5
- Apache ActiveMQ All 6.0.0 before 6.2.4
- Apache ActiveMQ before 5.19.5
- Apache ActiveMQ 6.0.0 before 6.2.4

Description:

Note: CVE-2026-144427 corrects the affected versions in the original advisory for CVE-2026-39304. That advisory incorrectly listed the affected Apache ActiveMQ Classic 5.x versions as "before 5.19.4". Version 5.19.4 is affected. The fix was released in 5.19.5, so the correct range is "before 5.19.5". The affected 6.x range is unchanged.



Description from CVE-2026-39304  (with updated version info):



Denial of Service via Out of Memory vulnerability in Apache ActiveMQ Client, Apache ActiveMQ Broker, Apache ActiveMQ.



ActiveMQ NIO SSL transports do not correctly handle TLSv1.3 handshake KeyUpdates triggered by clients. This makes it possible for a client to rapidly trigger updates which causes the broker to exhaust all its memory in the SSL engine leading to DoS.

Note: TLS versions before TLSv1.3 (such as TLSv1.2) are broken but are not vulnerable to OOM. Previous TLS versions require a full handshake renegotiation which causes a connection to hang but not OOM. This is fixed as well.




This issue affects Apache ActiveMQ Client: before 5.19.5, from 6.0.0 before 6.2.4; Apache ActiveMQ Broker: before 5.19.5, from 6.0.0 before 6.2.4; Apache ActiveMQ All: before 5.19.5, from 6.0.0 before 6.2.4; Apache ActiveMQ: before 5.19.5, from 6.0.0 before 6.2.4.



Users are recommended to upgrade to version 6.2.4 or 5.19.5, which fixes the issue.

References:

https://activemq.apache.org/security-advisories.data/CVE-2026-39304-announcement.txt
https://activemq.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-144427

