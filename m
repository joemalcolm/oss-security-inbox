X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/6
Message-ID: <84d49cbb-d7cc-374a-84e0-2924d3d630a7@apache.org>
Date: Mon, 14 Dec 2026 04:25:45 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140278: Apache Airflow: Logout revokes only one of several same-named _token cookies 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow before 3.4.1

Description:

In Apache Airflow, logout revoked only one of several same-named `_token` cookies set at different paths (for example after a deployment moved from / to a subpath). An attacker who already held the other token kept API access after the user logged out, until that token expired. This is an incomplete fix of CVE-2026-86473: users who applied the fix for CVE-2026-86473 should also apply this one. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Andrew Rukin (Arenadata) (finder)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/77796
https://www.cve.org/CVERecord?id=CVE-2026-86473
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140278

