X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/12/3
Message-ID: <bf86e900-e9c2-8203-65f9-7711ab57b746@apache.org>
Date: Sat, 12 Dec 2026 00:55:52 +0000
From: Claude Brisson <cbrisson@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-136121: Apache Velocity Engine: SecureUberspector lets templates read system properties 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Velocity Engine 1.5 before 2.5

Description:

Incomplete list of disallowed inputs in the SecureUberspector of Apache
Velocity Engine 1.5 through 2.4.1 allows a template author to read JVM
system properties via Integer.getInteger(), Long.getLong() and
Boolean.getBoolean().

Applications that let untrusted users write templates are exposed even with
the SecureUberspector enabled. Only values that these methods can parse are
disclosed, and no code execution is possible this way.

Users are recommended to upgrade to version 2.5, which fixes the issue.

Credit:

n0mi1k (finder)
MopMonk-AI (finder)

References:

https://velocity.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-136121

