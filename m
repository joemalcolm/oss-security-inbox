X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/10
Message-ID: <09b727f9-656d-7254-7550-fa60219cbf1a@apache.org>
Date: Mon, 14 Dec 2026 04:23:57 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146861: Apache Airflow: DagWarnings API leaks code from co-located Dags the user cannot read 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow 3.2.0 before 3.4.1

Description:

When several Dags are defined in one Dag file, the "runtime varying value" Dag warning quotes the source of every flagged call in that file and is stored on every Dag the file produces. GET /api/v2/dagWarnings returned that text to any user who could read one Dag in the file and read Dag warnings, disclosing code (such as commands, SQL, bucket or host names) of other Dags in the same file that the user had no permission to read. This requires a flagged DAG(...), operator or task-decorator call with a runtime-varying argument (for example datetime.now()) and the default [dag_processor] dag_version_inflation_check_level = warning. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Claude Security Scans (tool)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/76457
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146861

