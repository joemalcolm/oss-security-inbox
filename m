X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/19
Message-ID: <3fc3a81e-a88e-4549-471f-277a5e931278@apache.org>
Date: Fri, 11 Dec 2026 13:28:12 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-130013: Apache CXF: Denial of service via oversized SOAP-encoded array in the Aegis databinding 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

In Apache CXF, the Aegis databinding created SOAP-encoded arrays at the size declared in the message’s arrayType attribute, regardless of how many elements the message actually contained. An unauthenticated attacker could send a small request declaring a very large array, causing the server to allocate large amounts of memory. A few such requests could exhaust the heap and make the service unavailable, and on JVMs configured to exit on OutOfMemoryError a single request could terminate the process. Only services using the Aegis databinding with the SOAP 1.1 encoded type mapping (RPC/encoded) are affected.

Users are recommended to upgrade to versions 4.2.5 or 4.1.0 or 3.6.14, which limits the declared size of each array and the total declared size of all arrays in a message to 1,000,000 elements by default. The limits can be changed with the org.apache.cxf.aegis.encoded.maxArrayElements and org.apache.cxf.aegis.encoded.maxTotalArrayElements properties.

Credit:

This issue was found using Claude agents to study the security of open-source projects (finder)

References:

https://github.com/apache/cxf/commit/1f94c64f7a4417bfd8679ca7695d50a8f66121e0
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-130013

