X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/23
Message-ID: <ed6067d1-31ba-a065-0dd1-98c89bbed4b3@apache.org>
Date: Wed, 09 Dec 2026 19:38:38 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140280: Apache Airflow FAB provider: FAB auth manager: password change does not revoke outstanding API JWTs 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow FAB provider before 3.12.0

Description:

In the Apache Airflow FAB auth manager (apache-airflow-providers-fab), changing or resetting a user's password did not end the access that user already held: the API/UI JWTs already issued to them stayed valid, and once the session table grew past its size cap, their existing UI sessions were not invalidated either. An attacker who had already obtained a user's token or session cookie could keep using it, and renew the token through the token endpoint, with that user's permissions after the password was changed or reset. Users are advised to upgrade apache-airflow-providers-fab to 3.12.0 or later.

Credit:

Shivang Tiwari (GitHub: shivang1209-dot) (finder)
Aman Rawat (GitHub: theamanrawat) (finder)
Neo by ProjectDiscovery (finder)
Binbin Xu (Tencent CodeBuddy Security) (finder)
Kevin Yang (remediation developer)

References:

https://github.com/apache/airflow/pull/77138
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140280

