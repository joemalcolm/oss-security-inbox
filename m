X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/23/4
Message-ID: <ed1fb273-21ff-8e1e-f172-7b5bc254a31c@apache.org>
Date: Wed, 23 Dec 2026 05:04:04 +0000
From: Abhishek Choudhary <shreemaanabhishek@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-156462: Apache APISIX Ingress Controller: Unauthenticated access to admission webhook validation 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 8.5 (high) CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:H/VI:L/VA:N/SC:H/SI:H/SA:H

Affected versions:

- Apache APISIX Ingress Controller 2.1.0 through 2.2.0

Description:

Missing Authentication for Critical Function vulnerability in Apache APISIX Ingress Controller.



Any workload that can reach the webhook over the cluster network can use this to run arbitrary code in the APISIX gateway and obtain Secrets from any namespace, without Kubernetes permissions or the Admin API key.



Only deployments with the admission webhook enabled, which is the Helm chart default, are affected. The gateway must be APISIX 3.15.0 or later in standalone mode, or 3.17.0 or later with etcd.

This issue affects Apache APISIX Ingress Controller: from 2.1.0 through 2.2.0.



Users are recommended to upgrade to version 2.3.0, which fixes the issue. Users who cannot upgrade immediately should disable the webhook or restrict network access to it with a NetworkPolicy.

Credit:

ozgun kultekin, wakefield (wakefield.co) (reporter)
shreemaan-abhishek (coordinator)
shreemaan-abhishek (remediation developer)

References:

https://apisix.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-156462

