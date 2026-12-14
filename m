X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/8
Message-ID: <0aac755a-0b3c-6497-bfd2-3fca09df66e7@apache.org>
Date: Mon, 14 Dec 2026 04:28:48 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140279: Apache Airflow: Logout: revoked API token accepted again when revocation cleanup runs inside the expiry leeway 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow before 3.4.1

Description:

In Apache Airflow, when the periodic revoked-token cleanup ran within `[api_auth] jwt_leeway` (default 10 seconds) of a logged-out token's expiry, the API accepted that token again. Anyone holding a copy of a user's token after logout could use it to get a new token without signing in. Users are advised to upgrade to Apache Airflow 3.4.1 or later.

Credit:

Andrew Rukin (Arenadata) (finder)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/77793
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140279

