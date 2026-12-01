X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/19
Message-ID: <23a12332-0945-fc0f-8a69-5c670be97b8a@apache.org>
Date: Tue, 01 Dec 2026 14:54:52 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107165: Apache NiFi: Missing Authorization when Creating Parameter Contexts during Parameter Provider Application 
Content-Type: text/plain; charset=utf-8

Severity: Medium 
    CVSS 4.0: 5.1 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/S:P/AU:Y/R:U/V:C/RE:L/U:Green

Affected versions:

- Apache NiFi 1.18.0 through 2.12.0

Description:

Apache NiFi 1.18.0 through 2.12.0 can create a Parameter Context while applying parameters from a Parameter Provider. On a standalone deployment, the framework creates the context before completing the authorization checks for the application request, bypassing the write permission check required by the Parameter Context creation API. An authenticated user who is not authorized to create Parameter Contexts could create one by submitting a synchronized parameter group for a context name that does not already exist. Clustered deployments are not subject to this vulnerability because creation is replicated through the Parameter Context API, which enforces the write permission check. Apache NiFi installations that do not implement different levels of authorization for creating Parameter Contexts are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which authorizes write access for Parameter Context creation.

This issue is being tracked as NIFI-16419 

Credit:

ZeroVuln Labs (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107165
https://issues.apache.org/jira/browse/NIFI-16419

Timeline:

2026-09-11: reported

