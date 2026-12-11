X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/20
Message-ID: <554b5ab3-35d5-38a6-43f2-1e53bf51cb29@apache.org>
Date: Fri, 11 Dec 2026 13:30:04 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-130642: Apache CXF: Denial of service via oversized sequence length in the CORBA binding 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

The CORBA binding read the length of a CORBA sequence from the incoming message and allocated memory for it before reading any of the data, without checking it against the sequence’s declared bound. An unauthenticated attacker could send a small request declaring a very large sequence, causing the server to allocate large amounts of memory and potentially exhausting the heap and making the service unavailable. A malicious server could do the same to a CXF CORBA client. Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue.

Credit:

This issue was found using Claude agents to study the security of open-source projects (finder)

References:

https://github.com/apache/cxf/commit/667bbbb325043a29914ec27a5bbaf7fb9487f874
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-130642

