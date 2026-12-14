X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/9
Message-ID: <70b383a2-6a60-06ac-470f-86cb8447e147@apache.org>
Date: Mon, 14 Dec 2026 04:30:08 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146860: Apache Airflow: Connections test endpoint reuses stored credentials with a caller-supplied extra or schema 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow 3.1.7 before 3.4.1

Description:

When connection testing is enabled ([core] test_connection, disabled by default), a user allowed to test Connections but not to read their stored secrets could call POST /api/v2/connections/test for an existing Connection with a modified extra, or with a schema containing a URL authority. Airflow reused the stored password and extra secrets for the test, disclosing them to the caller or sending them to a host the caller chose. This is an incomplete fix of the earlier host/port check, which did not cover the schema, connection type, login or extra fields. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Evan Ricafort (@evanricafort) of Invalid Web Security (finder)
Zachariah Mithani (@zachariah-mithani, AploSec) (finder)
Asaf Shamir (GitHub: TheCyberMessi) (finder)
Ravi Gohel (@ravigohel142996) (finder)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/76453
https://github.com/apache/airflow/pull/76458
https://github.com/apache/airflow/pull/78046
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146860

