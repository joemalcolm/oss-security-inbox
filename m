X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/24
Message-ID: <15a701f4-6c09-036b-6747-4bad628ab9bd@apache.org>
Date: Wed, 09 Dec 2026 19:41:52 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-120352: Apache Airflow FAB provider: FAB auth manager issues API tokens without a valid password for accounts that have no local password 
Content-Type: text/plain; charset=utf-8

Severity: critical 

Affected versions:

- Apache Airflow FAB provider 2.0.0 before 3.12.0

Description:

In the Apache Airflow FAB provider (apache-airflow-providers-fab), the FAB auth manager's API token endpoint (POST /auth/token) fell back to checking the local password database for every configured authentication type, and its password check could be passed with a password made only of NUL characters. An unauthenticated network client who knows a user name or e-mail address could use this to obtain a valid API token for any account that has no local password, including Admin accounts. This affects deployments that use the FAB auth manager with OAuth, LDAP or REMOTE_USER login, where accounts are registered at first login without a local password (this bypasses single sign-on and any second factor in front of it), and deployments using the default database authentication whose users were loaded with "airflow users import". Accounts created with a real local password, and deployments using the default Simple auth manager, are not affected. Users are recommended to upgrade to apache-airflow-providers-fab 3.12.0 or later, which uses only the configured authentication type when creating tokens and rejects empty and NUL-only passwords.

Credit:

Claude Security Scans (tool)
KietNA (NCS Group) (finder)
LuanPV (NCS Group) (finder)
Jarek Potiuk (remediation developer)
Kevin Yang (remediation developer)

References:

https://github.com/apache/airflow/pull/76231
https://github.com/apache/airflow/pull/77660
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-120352

