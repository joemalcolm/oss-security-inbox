X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/32
Message-ID: <d8d52cfb-f018-9fbb-5784-514b553c1941@apache.org>
Date: Wed, 09 Dec 2026 19:49:17 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149052: Apache Airflow Google provider: BigQueryToMySqlOperator renders dataset_id and table_id twice, evaluating Jinja 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow Google provider 10.14.0 before 23.1.0

Description:

The Google provider's BigQueryToMySqlOperator rendered its dataset_id and table_id template fields twice. When a Dag passes a value a user controls (a Dag param, the Dag run conf, or an upstream task's output) into one of these fields, a user who can trigger that Dag can run code on the worker and read the credentials of any connection. Users are advised to upgrade apache-airflow-providers-google to 23.1.0 or later.

Credit:

Claude Security Scans (tool)
Niko Oliveira (remediation developer)

References:

https://github.com/apache/airflow/pull/77972
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149052

