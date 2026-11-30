X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/16
Message-ID: <b37d8ff8-94a2-edbd-61a6-a30ae0fea771@apache.org>
Date: Mon, 30 Nov 2026 13:06:42 +0000
From: Andrea Cosentino <acosentino@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-103873: Apache Camel: camel-spring-ws does not apply the HeaderFilterStrategy to outbound SOAP responses, disclosing Camel-internal headers to clients 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 3.1: 5.3 (medium) CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N

Affected versions:

- Apache Camel (org.apache.camel:camel-spring-ws) 4.0.0 before 4.18.6
- Apache Camel (org.apache.camel:camel-spring-ws) 4.19.0 before 4.22.2

Description:

Exposure of Sensitive Information to an Unauthorized Actor vulnerability in Apache Camel Spring-Ws component.



This issue affects Apache Camel: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2.



In camel-spring-ws, the configured HeaderFilterStrategy was not applied to outbound SOAP responses, so Camel-internal headers (names beginning with Camel, camel or org.apache.camel.) that were set on the exchange during routing were copied into the SOAP response returned to the remote client. A remote client could therefore observe internal routing state that should not leave the application. The fixed releases apply the outbound header filter to SOAP responses so that Camel-internal headers are not disclosed.



Users are recommended to upgrade to 4.18.6 for the 4.18.x LTS releases stream, to 4.22.2 for the 4.22.x LTS releases stream, or to 4.23.0. As a workaround, a removeHeaders EIP can be used before the response is produced to strip the Camel-internal headers.

Solution:

Upgrade to a fixed Apache Camel release; see the fixed versions in the affected ranges and the linked issue.

Credit:

Andrea Cosentino (finder)
Andrea Cosentino (remediation developer)
Claude Security (tool)

References:

https://camel.apache.org/security/CVE-2026-103873.html
https://issues.apache.org/jira/browse/CAMEL-25340
https://github.com/apache/camel/pull/27377
https://github.com/apache/camel/pull/27423
https://github.com/apache/camel/pull/27424
https://camel.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-103873

