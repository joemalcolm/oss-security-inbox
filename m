X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/4
Message-ID: <eb160319-6d2f-1749-6b74-dbf4012f07a9@apache.org>
Date: Fri, 01 Jan 2027 18:09:14 +0000
From: Akira Ajisaka <aajisaka@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-86266: Apache Kyuubi: LDAP authentication access-restriction bypass 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Kyuubi 1.7.0 through 1.12.0

Description:

Kyuubi does not properly escape LDAP special characters in usernames. 
A user with valid credentials can bypass the configured LDAP access 
restriction and obtain a session that should have been denied. The issue 
applies to deployments that use LDAP authentication in bind-user mode 
together with an access restriction configured via 
kyuubi.authentication.ldap.customLDAPQuery or kyuubi.authentication.ldap.groupFilter.

This issue affects Apache Kyuubi: from 1.7.0 through 1.12.0.

Users are recommended to upgrade to version 1.12.1 or upper, which fixes the issue.

Credit:

MopMonk AI (reporter)
Andrew Rukin (Arenadata) (reporter)
CyberLeo (reporter)

References:

https://github.com/apache/kyuubi/pull/7761
https://kyuubi.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-86266

