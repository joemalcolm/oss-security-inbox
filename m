X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/21
Message-ID: <cc2e5034-861d-7169-d70b-6e5f27d0a0d8@apache.org>
Date: Fri, 11 Dec 2026 13:30:36 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135912: Apache CXF: JMS StreamMessage deserialization bypasses the allowObjectMessages restriction 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

Apache CXF’s JMS transport refuses inbound ObjectMessages unless allowObjectMessages is enabled, but it always read inbound StreamMessages with StreamMessage.readObject(). With JMS providers whose StreamMessage implementation can decode serialized Java objects, such as the RabbitMQ JMS client in its default configuration, an attacker who can publish messages to a destination consumed by a CXF JMS endpoint or client can trigger Java deserialization, even when allowObjectMessages is disabled. This happens before CXF’s security interceptors run. It may lead to remote code execution if a suitable gadget chain is on the classpath. Providers that limit StreamMessage to the primitive types the JMS specification allows are not affected. Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue.

Credit:

This issue was reported by whwlsfb (finder)

References:

https://github.com/apache/cxf/commit/bfb81ca9f977f5ba8d63fdb94d3812730d257c4b
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135912

