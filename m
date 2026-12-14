X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/7
Message-ID: <033c3d43-1acf-4a2e-1567-b70919a33843@apache.org>
Date: Mon, 14 Dec 2026 04:25:04 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140277: Apache Airflow: HITL detail API returns task instances without Task Instance read 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow 3.1.0 before 3.4.1

Description:

In Apache Airflow, the Human-in-the-loop (HITL) detail API endpoints checked only the HITL detail permission and not Task Instance read, so an authenticated user allowed to read HITL details for a Dag could obtain details of task instances they were not permitted to read. This is an incomplete fix of CVE-2026-38743: users who applied the fix for CVE-2026-38743 should also apply this one. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Claude Security Scans (tool)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/77794
https://www.cve.org/CVERecord?id=CVE-2026-38743
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140277

