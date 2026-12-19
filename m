X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/19/1
Message-ID: <f4047a8b-672e-1f30-0ce4-3025b7134c5e@apache.org>
Date: Sat, 19 Dec 2026 00:18:33 +0000
From: Xiang Fu <xiangfu@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140125: Apache Pinot: Row-level security bypass in single-stage GAPFILL on offline and real-time physical tables 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Pinot 1.4.0 through 1.5.1

Description:

Apache Pinot 1.4.0 through 1.5.1 does not enforce configured row-level filters for single-stage GAPFILL queries against offline and real-time physical tables. When broker row-level security is enabled and a row filter applies to the caller and table, an authenticated user with query access to that table can read data from rows the filter should exclude.

Upgrade to Apache Pinot 1.6.0, which applies the row filter to the query executed by the servers.

Credit:

Javier García Herrera (finder)

References:

https://github.com/apache/pinot/pull/18529
https://pinot.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-140125

