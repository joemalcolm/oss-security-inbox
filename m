X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/20
Message-ID: <256e5270-198d-1959-a644-46ff630bbe55@apache.org>
Date: Tue, 01 Dec 2026 14:59:27 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-111725: Apache NiFi: Information Disclosure of Process Environment through Jolt Transform JSON Advanced UI 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 5.3 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/S:P/AU:Y/R:U/V:C/RE:L/U:Green

Affected versions:

- Apache NiFi 1.10.0 through 2.12.0

Description:

Apache NiFi 1.10.0 through 2.12.0 include an advanced user interface 
for the JoltTransformJSON Processor that evaluates a caller-supplied 
specification, with optional Expression Language, and returns the transformed result.
 Names not present in the attributes supplied with the request are 
resolved from the process environment and JVM system properties. The 
interface requires an authenticated user and does not require a 
component access policy, so an authenticated user with no granted 
policies can retrieve those values. Upgrading to Apache NiFi 2.13.0 is 
the recommended mitigation, which limits specification preview 
evaluation to the attributes supplied with the request.

This issue is being tracked as NIFI-16466 

Credit:

Adam Korczynski (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-111725
https://issues.apache.org/jira/browse/NIFI-16466

Timeline:

2026-09-23: reported

