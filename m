X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/6
Message-ID: <dd9b44d4-9531-10bc-2b41-d1a07234979b@apache.org>
Date: Mon, 28 Dec 2026 11:46:48 +0000
From: Ruben Q L <rubenql@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141098: Apache Calcite Avatica: Missing authorization check allows users to access other users' statements and connections 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Calcite Avatica 1.2.0 through 1.29.0

Description:

In Apache Calcite Avatica, the server-side JdbcMeta resolved statements by their statement id alone and did not verify that the statement belonged to the connection named in the request, nor that the connection belonged to the authenticated user making the request. Statement ids are small sequential integers shared across all connections.

An authenticated user of an Avatica server that serves multiple users could therefore, by sending crafted requests naming another user's statement id, read the remaining rows of another user's open result set, execute SQL statements on another user's open statement (and thus on that user's backend JDBC connection, under that user's backend identity), or close another user's statements and connections. When a client uses predictable connection ids, the same applies to the connection itself.

This issue affects deployments that serve more than one identity, for example with HTTP authentication (BASIC, DIGEST, SPNEGO, Bearer or custom), with impersonation (doAs), or with per-connection backend credentials.

Users are recommended to upgrade to version 1.30.0, which fixes the issue.

This issue is being tracked as CALCITE-7989 

Credit:

Aleksandar Djordjevic (finder)

References:

https://calcite.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141098
https://issues.apache.org/jira/browse/CALCITE-7989

