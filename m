X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/7
Message-ID: <b1367ab9-342a-dad9-97b1-3bb088e8879f@apache.org>
Date: Fri, 11 Dec 2026 11:50:31 +0000
From: Tim Allison <tallison@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149049: Apache Tika: tika-server validates client certificates against the JVM default trust store when none is configured 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 6.3 (medium) CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Tika 4.0.0-alpha-1 before 4.0.0

Description:

Improper Certificate Validation in tika-server in Apache Tika 4.0.0-alpha-1 and 4.0.0-beta-1 on all platforms allows a client 
  holding a certificate issued by any public certificate authority to authenticate to the server via a configuration in which 
  clientAuthenticationRequired is true and the trust store is missing or incompletely configured. In that configuration the server 
  started and validated client certificates against the JVM's default trust store. Apache Tika 3.x is not affected.

  Users are recommended to upgrade to version 4.0.0, which fixes this issue.

References:

https://tika.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149049

