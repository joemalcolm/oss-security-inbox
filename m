X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/23/5
Message-ID: <5a021df7-35de-ad15-2145-0e2abde049b6@apache.org>
Date: Wed, 23 Dec 2026 05:12:20 +0000
From: Abhishek Choudhary <shreemaanabhishek@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-156463: Apache APISIX Ingress Controller: Secret disclosure via Ingress and Gateway API resources 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 8.5 (high) CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:H/SI:H/SA:H

Affected versions:

- Apache APISIX Ingress Controller 2.0.0 through 2.2.0

Description:

Improper Neutralization of Special Elements in Output Used by a Downstream Component ('Injection') vulnerability in Apache APISIX Ingress Controller.



A user who can create Ingress or route resources in a watched namespace can obtain the gateway's secrets, including the Admin API key, leading to full control of the gateway.



This issue affects Apache APISIX Ingress Controller: from 2.0.0 through 2.2.0, when used with Apache APISIX 3.17.0 through 3.21.0.



Users are recommended to upgrade to version 2.3.0, which fixes the issue.

Credit:

ozgun kultekin, wakefield (wakefield.co) (reporter)
shreemaan-abhishek (coordinator)
shreemaan-abhishek (remediation developer)

References:

https://apisix.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-156463

