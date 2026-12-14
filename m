X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/5
Message-ID: <666a36d2-6704-a296-5421-4c3da6090f8a@apache.org>
Date: Mon, 14 Dec 2026 04:24:37 +0000
From: Rahul Vats <rahulvats@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-137659: Apache Airflow: is_safe_url open redirect bypass via scheme-prefixed triple-slash and double-encoded backslash 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow 3.0.0 before 3.4.1

Description:

The fix for CVE-2026-40961 in Apache Airflow was incomplete. is_safe_url, which checks the post-login redirect target, still accepted scheme-prefixed triple-slash targets (http:///host) and double-encoded backslash targets, and the login endpoints then redirected to the original, unvalidated value. An unauthenticated attacker could send a crafted Airflow login link that redirects a user to an attacker-controlled site right after they log in. Users who already upgraded for CVE-2026-40961 must also apply this fix: upgrade to apache-airflow-core 3.4.1 or later.

Credit:

20hyo (finder)
Pierre Jeambrun (remediation developer)

References:

https://github.com/apache/airflow/pull/77797
https://www.cve.org/CVERecord?id=CVE-2026-40961
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-137659

