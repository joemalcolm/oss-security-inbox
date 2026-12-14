X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/4
Message-ID: <47590862-fb78-c87a-0183-8f4dcfba79f9@apache.org>
Date: Mon, 14 Dec 2026 04:23:27 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-129508: Apache Airflow: API: GET /backfills authorizes on the body dag_id but lists backfills for the query dag_id 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow 3.0.0 before 3.4.1

Description:

In Apache Airflow, the list backfills API endpoint checked permissions against the Dag named in the request body but returned the backfills of the Dag named in the query string. An authenticated user who could read the runs of any one Dag could read other Dags' backfills, including their run configuration. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Antonio Alonso-Stepanov (finder)
Royce Lu (finder)
Jay Chen (finder)
Bo Qu (finder)
Alex Palinkash (finder)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/77795
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-129508

