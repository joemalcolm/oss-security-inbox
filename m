X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/21
Message-ID: <2309b761-5d27-a153-fd25-4a2ee20f2981@apache.org>
Date: Mon, 30 Nov 2026 19:11:24 +0000
From: "Gary D. Gregory" <ggregory@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-138277: Apache Commons BCEL: Class2HTML emits unescaped unknown method attribute names in code reports 
Content-Type: text/plain; charset=utf-8

Severity: low 
    CVSS 3.1: 4.7 (medium) CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:L/I:L/A:N
    CVSS 4.0: 2.3 (low) CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:P/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N

Affected versions:

- Apache Commons BCEL before 6.14.1
- Apache Commons BCEL before 6.14.1
- Apache Commons BCEL 96ac0670cf9944d4912ab25ec885a4bea651443d before 713989aa74ab97e3b82901e5b9e333d20c9da4f3

Description:

Improper neutralization of input during web page generation ('cross-site scripting') vulnerability in Apache Commons BCEL.



This only happens when you're using Class2HTML to generate webpages for possibly-attacker-controlled class files, where CodeHTML writes attacker-controlled unknown method attribute names into the generated HTML without escaping (stored XSS in reports). This issue is caused by an incomplete fix for  CVE-2026-105111 https://www.cve.org/CVERecord .



This issue affects Apache Commons BCEL: before 6.14.1.



Users are recommended to upgrade to version 6.14.1, which fixes the issue.

Credit:

hataehoon (reporter)
Gary D. Gregory (remediation developer)

References:

https://github.com/apache/commons-bcel/commit/713989aa74ab97e3b82901e5b9e333d20c9da4f3
https://www.cve.org/CVERecord?id=CVE-2026-105111
https://commons.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-138277

