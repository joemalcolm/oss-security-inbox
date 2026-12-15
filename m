X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/26
Message-ID: <7e209d90-4092-f72f-7a45-08b07402fb4a@apache.org>
Date: Tue, 15 Dec 2026 08:40:39 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-138232: Apache Grails Databinding Core, Apache Grails Web Databinding, Apache Grails Controllers, Apache Grails Datamapping Validation, Grails Databinding: Denial of service via JSON numbers with a large exponent in data binding 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails Databinding Core 7.0.0-M4 before 7.0.18
- Apache Grails Databinding Core 7.1.0-RC1 before 7.1.8
- Apache Grails Databinding Core 7.2.0 before 7.2.5
- Apache Grails Databinding Core 8.0.0-M1 before 8.0.1
- Apache Grails Web Databinding 7.0.0-M4 before 7.0.18
- Apache Grails Web Databinding 7.1.0-RC1 before 7.1.8
- Apache Grails Web Databinding 7.2.0 before 7.2.5
- Apache Grails Web Databinding 8.0.0-M1 before 8.0.1
- Apache Grails Controllers 7.0.0-M4 before 7.0.18
- Apache Grails Controllers 7.1.0-RC1 before 7.1.8
- Apache Grails Controllers 7.2.0 before 7.2.5
- Apache Grails Controllers 8.0.0-M1 before 8.0.1
- Apache Grails Datamapping Validation 7.0.0-M4 before 7.0.18
- Apache Grails Datamapping Validation 7.1.0-RC1 before 7.1.8
- Apache Grails Datamapping Validation 7.2.0 before 7.2.5
- Apache Grails Datamapping Validation 8.0.0-M1 before 8.0.1
- Grails Databinding 2.3.0 through 7.0.0-M3

Description:

Inefficient Algorithmic Complexity vulnerability in the data binding and validation of Apache Grails (grails-databinding-core, grails-web-databinding, grails-controllers and grails-datamapping-validation) from 7.0.0-M4 through 7.0.17, from 7.1.0-RC1 through 7.1.7, from 7.2.0 through 7.2.4, and from 8.0.0-M1 through 8.0.0 allows a remote attacker to hold a request thread for minutes per request, and with a few requests at once to make the application unresponsive, via a JSON request body of about 20 bytes with a number that has a large exponent, such as 1e-99999999, which data binding converted for a property of type Integer, Long or BigInteger of a command object or domain class, or for the id by which an element of a collection of domain classes or a domain class action argument is looked up, or which a scale constraint on a BigDecimal property rounded in validation. Converting or rounding such a number took time that grows faster than its exponent.


This issue also affects org.grails:grails-databinding from 2.3.0 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.




Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue. A number whose BigDecimal scale is beyond 1,000 either way, such as 1e-1001 or 1e1001, is then not bound and gives a type mismatch error, and no domain class instance is looked up by it.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-138232

