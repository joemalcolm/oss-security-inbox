X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/4
Message-ID: <517c6c5d-2bd6-9769-96a3-ba75309c7a6c@apache.org>
Date: Thu, 17 Dec 2026 10:33:02 +0000
From: Haonan Hou <haonan@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-154815: Apache IoTDB MCP Server: IoTDB MCP Server strict read-only mode still lets SELECT ... INTO write data 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache IoTDB MCP Server 0.3.0 before 0.4.0

Description:

Incorrect Authorization vulnerability in Apache IoTDB MCP Server.



This issue affects Apache IoTDB MCP Server: from 0.3.0 before 0.4.0.



Users are recommended to upgrade to version 0.4.0, which fixes the issue.

Credit:

Sanghyun Park (finder)

References:

https://iotdb.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-154815

