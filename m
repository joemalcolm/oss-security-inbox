X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/30
Message-ID: <4fd744aa-3062-7145-877f-49b1affd60e6@apache.org>
Date: Wed, 09 Dec 2026 19:47:09 +0000
From: Shahar Epstein <shahar@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141125: Apache Airflow Huggingface provider: Hugging Face StreamDatasetOperator: push_to_hub publishes worker files named in an outside dataset 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Airflow Huggingface provider 0.1.0 before 0.1.1

Description:

In the Apache Airflow Hugging Face provider (apache-airflow-providers-huggingface), when a Dag uses StreamDatasetOperator to copy a dataset from the Hugging Face Hub, anyone who can commit to that source dataset could name local files or URLs in a media column (such as an Image or Audio column). The Airflow worker then read those files or URLs and published their contents into the target repository, which could expose worker secrets such as a service account token or credential files. The attacker needs no Airflow account. Users are recommended to upgrade to apache-airflow-providers-huggingface 0.1.1 or later, which no longer embeds such external files unless the Dag author explicitly opts in.

Credit:

Claude Security Scans (tool)
Kaxil Naik (remediation developer)

References:

https://github.com/apache/airflow/pull/77646
https://airflow.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141125

