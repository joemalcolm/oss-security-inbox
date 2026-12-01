X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/16
Message-ID: <0f644ed1-0df8-fe6c-5bfa-9e958a127298@apache.org>
Date: Tue, 01 Dec 2026 14:39:15 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-97734: Apache NiFi: Authorization Bypass for Parameter Context Update and Validation Requests 
Content-Type: text/plain; charset=utf-8

Severity: Low 
    CVSS 4.0: 2.3 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/S:N/AU:Y/R:U/V:C/RE:L/U:Clear

Affected versions:

- Apache NiFi 1.10.0 through 2.12.0

Description:

Apache NiFi 1.10.0 through 2.12.0 provide Parameter Context update and validation REST API methods that accept a Parameter Context Identifier in both the request path and request body. The framework authorized requests using the Identifier from the request path while some processing used the Identifier from the request body. As a result, an authenticated user with read and write access to one Parameter Context could submit a crafted update targeting another Parameter Context for which the user did not have write access. Existing authorization checks on affected components limited direct modifications to Parameter Context metadata and unreferenced Parameters. The validation request method could also process a different readable Parameter Context than the one authorized in the request path. Apache NiFi installations that do not implement different levels of authorization across Parameter Contexts are not subject to this vulnerability because the framework enforces write permissions as the security boundary. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which requires Parameter Context Identifiers in request bodies to match the Identifier in the request path before processing update and validation requests.

This issue is being tracked as NIFI-16368 

Credit:

Mike Read from JP Morgan (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-97734
https://issues.apache.org/jira/browse/NIFI-16368

Timeline:

2026-09-15: reported

