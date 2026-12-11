X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/32
Message-ID: <9858b4ed-e7d4-3345-e982-92c460969cd1@apache.org>
Date: Fri, 11 Dec 2026 15:24:42 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-103240: Apache StreamPipes: Missing pipeline privilege check in compact adapter creation 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Missing Authorization vulnerability in the compact adapter API of Apache StreamPipes.

An authenticated user with the privilege to create adapters, but without the privilege to manage pipelines, can create and start a pipeline by requesting that the adapter's data be persisted.

This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.

Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Mohamed Reguigui (https://github.com/ReguiguiMohamed) (reporter)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-103240

