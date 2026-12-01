X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/21
Message-ID: <edd7e3b6-d025-1dc3-6090-0a79fc7f668f@apache.org>
Date: Tue, 01 Dec 2026 15:01:20 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-116607: Apache NiFi: Improper Control of Dynamically-Managed Code in Jolt Transform Preview 
Content-Type: text/plain; charset=utf-8

Severity: Medium 
    CVSS 4.0: 5.3 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/S:P/AU:Y/R:U/V:C/RE:L/U:Green

Affected versions:

- Apache NiFi 1.0.0 through 2.12.0

Description:

Apache NiFi 1.0.0 through 2.12.0 include the JoltTransformJSON Processor, which provides an advanced configuration user interface with a service for previewing Jolt specifications. The preview service did not restrict chained operations to standard Jolt transforms, and did not check the type of named classes before construction. This lack of restriction allowed an authenticated user to select Java classes for instantiation within the application process. Apache NiFi installations that do not include the nifi-jolt-nar are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, restricting preview operations to standard Jolt transforms and checking the class type before construction.

This issue is being tracked as NIFI-16565 

Credit:

Sahar Avitan of FAZE Security (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-116607
https://issues.apache.org/jira/browse/NIFI-16565

Timeline:

2026-10-25: reported

