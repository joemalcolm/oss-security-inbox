X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/3
Message-ID: <a5e79cc4-c322-1f50-c4b3-82de4898a33e@apache.org>
Date: Mon, 30 Nov 2026 23:52:08 +0000
From: Jarek Potiuk <potiuk@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-120351: Apache Airflow: Asset events API discloses Dag runs of Dags the user is not allowed to read 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow 2.4.0 before 3.0.0
- Apache Airflow 3.0.0 before 3.4.0

Description:

In Apache Airflow 2.4.0 through 3.3.x, an authenticated user who may read only some Dags could see Dag runs of other Dags through the asset events API. The asset events returned by `GET /api/v2/assets/events` (`GET /api/v1/datasets/events` in Airflow 2) and by the upstream asset events endpoint of a Dag run listed every Dag run an event had triggered, including run IDs, dates and states of Dags the user is not allowed to read. Only deployments that restrict users to a subset of Dags are affected. Users are advised to upgrade to Apache Airflow 3.4.0 or later; Airflow 2 has reached end of life and will not receive a fix.

Credit:

Antonio Alonso-Stepanov (finder)
Jarek Potiuk (remediation developer)

References:

https://github.com/apache/airflow/pull/76234
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-120351

