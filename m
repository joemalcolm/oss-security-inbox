X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/21
Message-ID: <d5c68bc4-bd8e-2e5a-9de3-6185418c6c3e@apache.org>
Date: Tue, 15 Dec 2026 08:29:49 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-113636: Apache Grails Data Mapping Core: GORM tenant isolation bypass via lookups by id on MongoDB, the in-memory datastore and Neo4j 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Data Mapping Core through 7.0.17
- Apache Grails Data Mapping Core 7.1.0-RC1 through 7.1.7
- Apache Grails Data Mapping Core 7.2.0 through 7.2.4
- Apache Grails Data Mapping Core 8.0.0-M1 through 8.0.0

Description:

Authorization Bypass Through User-Controlled Key (tenant isolation bypass) in GORM DISCRIMINATOR multi-tenancy lookups by id (grails-datamapping-core) in Apache Grails 7.0.0 through 7.0.17, 7.1.0-RC1 through 7.1.7, 7.2.0 through 7.2.4, and 8.0.0-M1 through 8.0.0 on all platforms allows a remote attacker who is a user of one tenant to read the instances of other tenants and, where the application updates or deletes the instance it looked up, to change or delete them via an id passed to get, read, exists, load or proxy on GORM for MongoDB and the in-memory datastore, or to getAll on the in-memory datastore and, in 8.0.0-M6 through 8.0.0, GORM for Neo4j, which looked the instance up by its key without restricting it to the current tenant. GORM for Hibernate is not affected.

Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue.

Earlier GORM releases distributed separately from Apache Grails, from GORM for MongoDB 6.0.0 (Grails 3.2.0) on, are end of life, also affected, and will not receive a fix; users should upgrade to a supported Grails line.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-113636

