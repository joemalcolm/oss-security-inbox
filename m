X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/31
Message-ID: <938cc985-6204-4a7c-2bc5-384d6e27d1c2@apache.org>
Date: Wed, 09 Dec 2026 19:48:13 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149051: Apache Airflow Amazon provider: AwsToAwsBaseOperator renders dest_aws_conn_id twice, evaluating Dag run conf as Jinja 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow Amazon provider 9.34.0 before 9.42.0

Description:

The Amazon provider's AwsToAwsBaseOperator rendered its source connection id a second time as the unset dest_aws_conn_id. When a Dag passes a value a user controls (for example a Dag param) into source_aws_conn_id and leaves dest_aws_conn_id unset, a user who can trigger that Dag can run code on the worker and read the credentials of any connection. Users are advised to upgrade apache-airflow-providers-amazon to 9.42.0 or later.

Credit:

Claude Security Scans (tool)
Niko Oliveira (remediation developer)

References:

https://github.com/apache/airflow/pull/77911
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149051

