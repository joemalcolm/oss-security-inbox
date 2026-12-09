X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/28
Message-ID: <e2a2c44b-8a7b-7f64-e8c6-8a1f225f01c4@apache.org>
Date: Wed, 09 Dec 2026 19:45:28 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141403: Apache Airflow FAB provider: FAB auth manager: get_authorized_assets returns all assets to users without Assets read 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Airflow FAB provider 3.9.0 before 3.12.0

Description:

In the Apache Airflow FAB provider (apache-airflow-providers-fab), the FAB auth manager returned every asset as readable to any authenticated user, including users whose role does not grant read access to Assets. A user whose role allows reading Dags but not Assets could therefore see the names and URIs of the assets those Dags are scheduled on, through the Dag details API and the Dag dependencies view, even though the assets endpoints correctly refused them. Only deployments that use the FAB auth manager with custom roles granting Dag read without Assets read are affected. Users are recommended to upgrade to apache-airflow-providers-fab 3.12.0 or later.

Credit:

Benny Hsiao (ChickenBenny) (finder)
Kevin Yang (remediation developer)

References:

https://github.com/apache/airflow/pull/77922
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141403

