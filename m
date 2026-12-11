X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/35
Message-ID: <6891bade-febf-57cb-4aaa-52f65c133741@apache.org>
Date: Fri, 11 Dec 2026 15:19:00 +0000
From: Dominik Riemer <riemer@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-105940: Apache StreamPipes: Deserialization of untrusted data in the OAuth login cookie 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache StreamPipes 0.97.0 before 0.99.0

Description:

Deserialization of untrusted data vulnerability in Apache StreamPipes.



With OAuth login enabled, unauthenticated attackers can trigger Java deserialization of a crafted cookie, leading to denial of service and server-side request forgery.



This issue affects Apache StreamPipes: from 0.97.0 before 0.99.0.



Users are recommended to upgrade to version 0.99.0, which fixes the issue.

Credit:

Aleksandar Djordjevic (reporter)
Han, JunGyu (reporter)

References:

https://streampipes.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-105940

