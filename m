X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/27
Message-ID: <4331773b-48ad-024d-37d9-381888452147@apache.org>
Date: Wed, 09 Dec 2026 19:44:28 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141357: Apache Airflow FAB provider: FAB auth manager: the /pluginsv2 app uses signed-cookie sessions that password reset cannot revoke 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow FAB provider before 3.12.0

Description:

With the Apache Airflow FAB auth manager and an Airflow 2 style plugin mounted at /pluginsv2, sessions opened at /pluginsv2 were signed-cookie sessions not stored in the session table. A password reset, logout or the session's maximum lifetime did not end them, so someone already holding such a cookie kept obtaining API tokens for the user. Users are advised to upgrade apache-airflow-providers-fab to 3.12.0 or later.

Credit:

Claude Security Scans (tool)
Kevin Yang (remediation developer)

References:

https://github.com/apache/airflow/pull/77620
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141357

