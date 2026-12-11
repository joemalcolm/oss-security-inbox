X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/8
Message-ID: <463fd950-f59c-7a9c-52cc-ac72809ed67d@apache.org>
Date: Fri, 11 Dec 2026 11:50:48 +0000
From: Tim Allison <tallison@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149050: Apache Tika: Package-depth and expansion-ratio limits not enforced in RecursiveParserWrapper 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 6.9 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Tika 3.0.0-BETA2 before 3.4.0
- Apache Tika 4.0.0-alpha-1 before 4.2.0

Description:

Allocation of Resources Without Limits or Throttling in RecursiveParserWrapper in Apache Tika 3.0.0-BETA2 through 3.3.3 and 
  4.0.0-alpha-1 through 4.1.0 on all platforms allows an attacker who can supply a file to exceed the documented limits on 
  nested-package depth and output expansion ratio via a crafted file parsed through the /rmeta endpoint of tika-server or tika-app 
  -J. The limits were applied on other parse paths but not on this one.

  Apache Tika does not treat resource exhaustion inside a single parse as a vulnerability in general; this issue is accepted because 
  a documented limit was not applied.

  Users are recommended to upgrade to version 3.4.0 or 4.2.0, which fixes this issue.

Credit:

Girish Konda (finder)

References:

https://tika.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149050

