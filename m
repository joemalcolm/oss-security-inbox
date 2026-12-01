X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/17
Message-ID: <ffe29bab-fa07-4e6c-513d-2e6c2ebc4b7f@apache.org>
Date: Tue, 01 Dec 2026 14:50:24 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107164: Apache NiFi: Missing Authorization when Attaching a Parameter Provider during Flow Replacement 
Content-Type: text/plain; charset=utf-8

Severity: Low 
    CVSS 4.0: 2.1 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N

Affected versions:

- Apache NiFi 1.18.0 through 2.12.0

Description:

Apache NiFi 1.18.0 through 2.12.0 allow a Process Group flow replacement to attach a Parameter Provider to an existing Parameter Context. The direct Parameter Context API requires write permission for this change, but the flow replacement path requires write permission only when a parameter is added or the inherited Parameter Context list changes. An authenticated user with write permission on a Process Group, but only read permission on a shared Parameter Context, could attach a Parameter Provider and mark the association as synchronized. The change does not fetch or apply parameter values. A subsequent authorized parameter application is required before components bound to the context are affected. Apache NiFi installations that do not implement different levels of authorization for reading and modifying Parameter Contexts are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which requires write permission on an existing Parameter Context when the proposed flow would attach a Parameter Provider.

This issue is being tracked as NIFI-16418 

Credit:

ZeroVuln Labs (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107164
https://issues.apache.org/jira/browse/NIFI-16418

Timeline:

2026-09-11: reported

