X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/27
Message-ID: <0edbf5ba-c2c2-673c-8883-09cfecfe6731@apache.org>
Date: Tue, 15 Dec 2026 08:43:42 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-138316: Apache Grails Databinding Core, Grails Databinding: Denial of service via long number texts in data binding 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Grails Databinding Core 7.0.0-M4 before 7.0.18
- Apache Grails Databinding Core 7.1.0-RC1 before 7.1.8
- Apache Grails Databinding Core 7.2.0 before 7.2.5
- Apache Grails Databinding Core 8.0.0-M1 before 8.0.1
- Grails Databinding 2.3.0 through 7.0.0-M3

Description:

Inefficient Algorithmic Complexity vulnerability in the data binding of Apache Grails Databinding Core from 7.0.0-M4 through 7.0.17, from 7.1.0-RC1 through 7.1.7, from 7.2.0 through 7.2.4, and from 8.0.0-M1 through 8.0.0 allows a remote attacker to hold a request thread for seconds per request, and with a few requests at once to make the application unresponsive, via a request with a long number text, such as a form field, a repeated form field or a quoted JSON value, alone or in a JSON array, of 400,000 digits, that data binding converted for a property of type BigDecimal, BigInteger or Number, or an array or a list of one of them, of a command object or domain class. Converting such a text took time that grows with the square of its length.


This issue also affects org.grails:grails-databinding from 2.3.0 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.




Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue. A text of more than 1,000 characters is then not converted to a BigDecimal, BigInteger or Number, also not as an element of an array or a list, and gives a type mismatch error.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-138316

