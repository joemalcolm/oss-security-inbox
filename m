X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/18
Message-ID: <89380307-9d8d-5ab0-434b-d847a8cda343@apache.org>
Date: Tue, 01 Dec 2026 14:45:56 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-107163: Apache NiFi: Incorrect Handling of Proxied Entity Identity during Cluster Request Replication 
Content-Type: text/plain; charset=utf-8

Severity: High 
    CVSS 4.0: 7.6 (high) CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:L/SC:N/SI:N/SA:N/S:P/AU:Y/R:U/V:C/RE:L/U:Amber

Affected versions:

- Apache NiFi 2.0.0 through 2.12.0

Description:

Apache NiFi 2.0.0 through 2.12.0 replicate authenticated user requests between cluster nodes and identify the user through the X-ProxiedEntitiesChain header. The framework builds that header from the authenticated user, but it does not remove a differently cased copy supplied by the client. Later header normalization can allow the client-supplied value to replace the authenticated user's identity. An authenticated user can therefore cause replicated requests to run as another identity. Apache NiFi installations that are not configured as a cluster are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which removes case-variant proxied-entity headers before setting the framework-generated value.

This issue is being tracked as NIFI-16417 

Credit:

ZeroVuln Labs (finder)
wirsbf (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-107163
https://issues.apache.org/jira/browse/NIFI-16417

Timeline:

2026-09-11: reported

