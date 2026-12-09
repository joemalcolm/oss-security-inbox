X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/25
Message-ID: <1f2d18b8-c63b-89c5-9d0f-566c2a6d449c@apache.org>
Date: Wed, 09 Dec 2026 19:43:21 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146866: Apache Airflow FAB provider: FAB auth manager: logout leaves the server-side session alive, so a copied cookie keeps minting JWTs 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow FAB provider 3.0.2 before 3.12.0

Description:

In the Apache Airflow FAB auth manager, logout did not end the server-side session. Anyone holding a copy of a user's session cookie could keep using it after logout to obtain new API tokens for that user. Users are advised to upgrade apache-airflow-providers-fab to 3.12.0 or later.

Credit:

Claude Security Scans (tool)
Kevin Yang (remediation developer)

References:

https://github.com/apache/airflow/pull/77619
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146866

