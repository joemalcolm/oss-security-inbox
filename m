X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/25
Message-ID: <236cae5f-397b-dee1-102b-7db71cac563f@apache.org>
Date: Fri, 11 Dec 2026 13:37:03 +0000
From: Colm O hEigeartaigh <coheigea@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146495: Apache CXF: Code injection in wsdl2java-generated source via unescaped WSDL values 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache CXF 4.2.0 before 4.2.5
- Apache CXF 4.0.0 before 4.1.10
- Apache CXF before 3.6.14

Description:

Apache CXF's wsdl2java tool (and the cxf-codegen-plugin Maven plugin) did not escape several values taken from the input WSDL before writing them into Java string literals and annotation values in the generated source. A WSDL author could include a double quote, a \u0022 unicode escape or a line break in the soap:address location, the definitions targetNamespace, a service or port name, a soapAction, or a WS-Addressing Action, and so add arbitrary Java code to the generated classes. That code runs with the privileges of the build when the generated sources are compiled and the classes are loaded, for example when the generated server stub is started, and in any application that uses the generated classes.

Exploitation requires generating code from an attacker-supplied or attacker-modified WSDL. A running CXF service is not affected.
Users are recommended to upgrade to versions 4.2.5 or 4.1.10 or 3.6.14, which fix this issue.

Credit:

This issue was reported by YongQin (finder)

References:

https://github.com/apache/cxf/commit/c6640ac31956f1b4c63b708a0a7067ba967ea966
https://cxf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146495

