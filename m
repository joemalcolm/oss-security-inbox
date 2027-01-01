X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/5
Message-ID: <2b28d75c-0950-9e3d-717a-6fe3388dafd8@apache.org>
Date: Fri, 01 Jan 2027 18:29:55 +0000
From: Akira Ajisaka <aajisaka@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-102617: Apache Kyuubi: Remote code execution in the Hive JDBC driver 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Kyuubi 1.6.0 through 1.12.0

Description:

When establishing a connection, the Apache Kyuubi Hive JDBC driver reconstructs server-reported exceptions from class names supplied by the remote server, loading and initializing those classes without first verifying their expected type. Successful exploitation could result in arbitrary code execution in the client JVM.

This issue affects Apache Kyuubi: from 1.6.0 through 1.12.0.

Users are recommended to upgrade to version 1.12.1 or higher, which fixes the issue.

Credit:

Fushuling (finder)
RacerZ (finder)
Fushuling (reporter)

References:

https://github.com/apache/kyuubi/pull/7769
https://kyuubi.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-102617

