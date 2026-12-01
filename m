X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/15
Message-ID: <4bd8982d-387b-de8f-966d-fe694b1e0521@apache.org>
Date: Tue, 01 Dec 2026 14:37:06 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-97733: Apache NiFi: Missing Authorization for Controller Service Referencing Component Updates 
Content-Type: text/plain; charset=utf-8

Severity: Medium 
    CVSS 4.0: 6.1 (medium) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N

Affected versions:

- Apache NiFi 1.0.0 through 2.12.0

Description:

Apache NiFi 1.0.0 through 2.12.0 provide a Controller Service references REST API method that authorizes component state changes using referencing component revisions supplied in the request. An authenticated user can submit an empty or incomplete set of revisions, bypassing authorization checks while the framework resolves and updates the complete transitive set of referencing components, allowing the user to enable or disable referencing Controller Services and start or stop referencing Processors, Reporting Tasks, and Flow Analysis Rules without authorization for those components. Apache NiFi installations where every authenticated user is trusted to operate all flow components are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which validates matching Controller Service identifiers and authorizes the complete server-resolved set of referencing components before applying state changes.

This issue is being tracked as NIFI-16366 

Credit:

Mike Read from JP Morgan (finder)
Narasimha Tiruveedula (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-97733
https://issues.apache.org/jira/browse/NIFI-16366

Timeline:

2026-09-15: reported

