X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/17
Message-ID: <b105e38a-30d6-df1d-2b06-f0c60a6d9546@apache.org>
Date: Tue, 15 Dec 2026 08:17:06 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-93663: Apache Grails Data MongoDB BSON, Apache Grails Data MongoDB Core: GORM for MongoDB query operator injection via Map criterion values 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Data MongoDB BSON through 7.0.16
- Apache Grails Data MongoDB BSON 7.1.0-RC1 through 7.1.6
- Apache Grails Data MongoDB BSON 7.2.0 through 7.2.3
- Apache Grails Data MongoDB BSON 8.0.0-M1 through 8.0.0-M6
- Apache Grails Data MongoDB Core through 7.0.16
- Apache Grails Data MongoDB Core 7.1.0-RC1 through 7.1.6
- Apache Grails Data MongoDB Core 7.2.0 through 7.2.3
- Apache Grails Data MongoDB Core 8.0.0-M1 through 8.0.0-M6

Description:

Improper Neutralization of Special Elements in Data Query Logic (NoSQL operator injection) in GORM for MongoDB query handling (grails-data-mongodb-bson and grails-data-mongodb-core) in Apache Grails 7.0.0 through 7.0.16, 7.1.0-RC1 through 7.1.6, 7.2.0 through 7.2.3, and 8.0.0-M1 through 8.0.0-M6 on all platforms allows an unauthenticated remote attacker to change the meaning of GORM queries, including bypassing equality lookups that applications use for authentication or authorization decisions and inferring stored values through operators such as $regex via a nested request parameter that supplies a Map containing MongoDB operator keys (for example ?token.$ne=x) as a criterion value to findWhere, findAllWhere, a criteria query, the where DSL or a dynamic finder.

Users are recommended to upgrade to version 7.0.17, 7.1.7, 7.2.4 or 8.0.0, which fix this issue.

Earlier GORM for MongoDB releases distributed separately from Apache Grails are end of life, also affected, and will not receive a fix; users should upgrade to a supported Grails line.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-93663

