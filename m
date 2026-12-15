X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/20
Message-ID: <39d19544-1dce-cb95-e06d-91e35dc2648f@apache.org>
Date: Tue, 15 Dec 2026 08:25:48 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-113634: Apache Grails Data Hibernate 5 Core, Apache Grails Data Hibernate 7 Core: GORM for Hibernate tenant isolation bypass via collections, load and proxy 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Grails Data Hibernate 5 Core through 7.0.17
- Apache Grails Data Hibernate 5 Core 7.1.0-RC1 through 7.1.7
- Apache Grails Data Hibernate 5 Core 7.2.0 through 7.2.4
- Apache Grails Data Hibernate 5 Core 8.0.0-M1 through 8.0.0
- Apache Grails Data Hibernate 7 Core 8.0.0-M2 through 8.0.0

Description:

Incorrect Authorization (tenant isolation bypass) in GORM for Hibernate DISCRIMINATOR multi-tenancy (grails-data-hibernate5-core and grails-data-hibernate7-core) in Apache Grails 7.0.0 through 7.0.17, 7.1.0-RC1 through 7.1.7, 7.2.0 through 7.2.4, and 8.0.0-M1 through 8.0.0 on all platforms allows a remote attacker who is a user of one tenant to read the instances of other tenants via an id that the application passes to load or proxy, or via a collection of a multi-tenant entity that the tenant filter did not restrict: one that Hibernate loaded lazily in a session where no query had restricted the tenant or after Tenants.withoutId, fetched by join with an instance loaded by id, fetched by join through another association or, on Hibernate 5, by a criteria query on an entity that isn't multi-tenant, or a many-to-many collection.

Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue.

Earlier GORM for Hibernate releases distributed separately from Apache Grails, from GORM 6.0.0 (Grails 3.2.0) on, are end of life, also affected, and will not receive a fix; users should upgrade to a supported Grails line.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-113634

