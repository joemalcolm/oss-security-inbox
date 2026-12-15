X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/19
Message-ID: <17e0e57d-222f-4dbb-b40f-15e8d6687c6d@apache.org>
Date: Tue, 15 Dec 2026 08:27:48 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-113635: Apache Grails Data Mapping Core, Apache Grails Data Hibernate 5 Core, Apache Grails Data Hibernate 7 Core: GORM tenant isolation bypass via a tenant resolver that returns null 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Data Mapping Core through 7.0.17
- Apache Grails Data Mapping Core 7.1.0-RC1 through 7.1.7
- Apache Grails Data Mapping Core 7.2.0 through 7.2.4
- Apache Grails Data Mapping Core 8.0.0-M1 through 8.0.0
- Apache Grails Data Hibernate 5 Core through 7.0.17
- Apache Grails Data Hibernate 5 Core 7.1.0-RC1 through 7.1.7
- Apache Grails Data Hibernate 5 Core 7.2.0 through 7.2.4
- Apache Grails Data Hibernate 5 Core 8.0.0-M1 through 8.0.0
- Apache Grails Data Hibernate 7 Core 8.0.0-M2 through 8.0.0

Description:

Incorrect Authorization (tenant isolation bypass) in GORM DISCRIMINATOR multi-tenancy (grails-datamapping-core, grails-data-hibernate5-core and grails-data-hibernate7-core) in Apache Grails 7.0.0 through 7.0.17, 7.1.0-RC1 through 7.1.7, 7.2.0 through 7.2.4, and 8.0.0-M1 through 8.0.0 on all platforms allows an unauthenticated remote attacker to create records in any tenant where the application binds request data to a multi-tenant domain object and, in 8.0.0-M6 through 8.0.0 with GORM for MongoDB, GORM for Neo4j or the in-memory datastore, to read the data of every tenant via a request for which the application's TenantResolver returns null, as one that reads the tenant from the logged-in user does for an anonymous request, which GORM did not treat as a missing tenant.

Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue.

Earlier GORM releases distributed separately from Apache Grails, from GORM 6.0.4 (Grails 3.2.3) on, are end of life, also affected, and will not receive a fix; users should upgrade to a supported Grails line.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-113635

