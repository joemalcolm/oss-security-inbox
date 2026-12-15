X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/25
Message-ID: <d376d0bd-d92b-7190-d7f9-6734733cd90f@apache.org>
Date: Tue, 15 Dec 2026 08:39:30 +0000
From: Mattias Reichel <matrei@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-138230: Apache Grails Web Common, Grails Web Common: Denial of service via long numbers in JSON parsed by request.JSON or JSON.parse 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Grails Web Common 7.0.0-M4 before 7.0.18
- Apache Grails Web Common 7.1.0-RC1 before 7.1.8
- Apache Grails Web Common 7.2.0 before 7.2.5
- Apache Grails Web Common 8.0.0-M1 before 8.0.1
- Grails Web Common 3.3.11 through 3.3.18
- Grails Web Common 4.0.0 through 7.0.0-M3

Description:

Inefficient Algorithmic Complexity vulnerability in the JSON parsing of Apache Grails Web Common, which request.JSON and JSON.parse use, from 7.0.0-M4 through 7.0.17, from 7.1.0-RC1 through 7.1.7, from 7.2.0 through 7.2.4, and from 8.0.0-M1 through 8.0.0 allows a remote attacker to hold a request thread for seconds per request, and with a few requests at once to make the application unresponsive, via a JSON body with a long number, such as one of 400,000 digits, to an action that reads request.JSON, or via untrusted text passed to JSON.parse. Converting such a number took time that grows with the square of its length.


This issue also affects org.grails:grails-web-common from 3.3.11 through 3.3.18 and from 4.0.0 through 7.0.0-M3, released before Grails joined the ASF, for which no fix will be released.




Users are recommended to upgrade to version 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue. An unquoted JSON value of more than 1,000 characters is then kept as a string.

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-138230

