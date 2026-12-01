X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/22
Message-ID: <1335b332-6e76-f406-22f6-1e8ba8e82549@apache.org>
Date: Tue, 01 Dec 2026 15:02:32 +0000
From: David Handermann <exceptionfactory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-116636: Apache NiFi: Missing Cross-Site Request Forgery Protection for Client Certificate Authentication 
Content-Type: text/plain; charset=utf-8

Severity: Medium 
    CVSS 4.0: 6.0 (medium) CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:L/VI:H/VA:H/SC:N/SI:N/SA:N/S:P/AU:N/R:U/V:C/RE:L/U:Green

Affected versions:

- Apache NiFi 1.14.0 through 2.12.0

Description:

Apache NiFi 1.14.0 through 2.12.0 apply Cross-Site Request Forgery protection to REST API requests only when the request carries the Authorization Bearer cookie, conditioning Request Token enforcement on the presence of that cookie. Installations that authenticate users with X.509 client certificates do not use that cookie, so state-changing requests authenticated by a client certificate are processed without Cross-Site Request Forgery evaluation. A page on an unrelated origin can cause a browser that holds a selected client certificate to submit authenticated state-changing requests, within the scope of the certificate user's authorizations and without reading the response. Installations that authenticate interactive users with other strategies are not subject to this vulnerability. Upgrading to Apache NiFi 2.13.0 is the recommended mitigation, which evaluates the Sec-Fetch-Site header as sent from supported web browsers.

This issue is being tracked as NIFI-16510 

Credit:

Adam Korczynski (finder)

References:

https://nifi.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-116636
https://issues.apache.org/jira/browse/NIFI-16510

Timeline:

2026-09-23: reported

