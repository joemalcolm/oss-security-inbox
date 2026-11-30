X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/17
Message-ID: <e5372365-899b-07ca-104c-baaad703dd4b@apache.org>
Date: Mon, 30 Nov 2026 13:07:14 +0000
From: Andrea Cosentino <acosentino@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-105966: Apache Camel: camel-undertow does not enforce the security provider and allowed roles on WebSocket endpoints 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 3.1: 7.5 (high) CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N

Affected versions:

- Apache Camel (org.apache.camel:camel-undertow) 4.0.0 before 4.18.6
- Apache Camel (org.apache.camel:camel-undertow) 4.19.0 before 4.22.2

Description:

Missing Authorization vulnerability in Apache Camel Undertow component.



This issue affects Apache Camel: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2.



In camel-undertow, the configured securityProvider and allowedRoles were not enforced on WebSocket endpoints, so a client could open a WebSocket consumer without passing the authentication and role checks that apply to the HTTP endpoints. A route that the application intended to protect could therefore be reached without the required authorization. The fixed releases run the security-constraint checks for WebSocket consumers as well, so the same authentication and allowed roles are enforced.



Users are recommended to upgrade to 4.18.6 for the 4.18.x LTS releases stream, to 4.22.2 for the 4.22.x LTS releases stream, or to 4.23.0.

Solution:

Upgrade to a fixed Apache Camel release; see the fixed versions in the affected ranges and the linked issue.

Credit:

Andrea Cosentino (finder)
Andrea Cosentino (remediation developer)
Claude Security (tool)

References:

https://camel.apache.org/security/CVE-2026-105966.html
https://issues.apache.org/jira/browse/CAMEL-25375
https://github.com/apache/camel/pull/27435
https://github.com/apache/camel/pull/27489
https://github.com/apache/camel/pull/27492
https://camel.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-105966

