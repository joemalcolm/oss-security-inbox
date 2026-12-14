X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/3
Message-ID: <f3a9ccb2-66d5-24d8-46a7-4be14c470555@apache.org>
Date: Mon, 14 Dec 2026 04:22:40 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-101030: Apache Airflow: Incomplete redaction allowlist exposes provider-declared Connection extras via the connections API 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Airflow before 3.4.1

Description:

The Apache Airflow connections API masked secrets in Connection `extra` fields by matching field names against a fixed list, which did not cover several credential fields that providers declare as secrets (for example `kube_config`, `keytab`, `certificate`, `oauth`, `routing_key` and `write_key`). A user with permission to read connections could retrieve these credentials in cleartext through the connections API, although Airflow 3 treats connection credentials as write-only. This is a further incomplete fix for CVE-2026-25219 and CVE-2026-45192; users who upgraded for those must upgrade again. Users are advised to upgrade to apache-airflow 3.4.1 or later.

Credit:

JelyFishhhhhh (finder)
Aditay Kumar (Aditya Sunny) (finder)
JelyFishhhhhh (remediation developer)

References:

https://github.com/apache/airflow/pull/73797
https://github.com/apache/airflow/pull/76815
https://www.cve.org/CVERecord?id=CVE-2026-25219
https://www.cve.org/CVERecord?id=CVE-2026-45192
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-101030

