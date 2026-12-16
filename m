X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/14
Message-ID: <7634e157-2b26-0a4c-1d9f-1f8b141fd6e8@apache.org>
Date: Wed, 16 Dec 2026 22:09:41 +0000
From: Scott Murphy Heiberg <scottheiberg@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-154630: Apache Grails GSP Core, Apache Grails Layout, Apache Grails SiteMesh 3, Apache Grails Views Core, Grails GSP, Grails Web SiteMesh, Grails Views Core: Path traversal and resource scheme resolution in layout, view and template names 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Grails GSP Core 7.0.0-M4 before 7.0.18
- Apache Grails GSP Core 7.1.0-RC1 before 7.1.8
- Apache Grails GSP Core 7.2.0 before 7.2.5
- Apache Grails GSP Core 8.0.0-M1 before 8.0.1
- Apache Grails Layout 7.0.0-RC1 before 7.0.18
- Apache Grails Layout 7.1.0-RC1 before 7.1.8
- Apache Grails Layout 7.2.0 before 7.2.5
- Apache Grails Layout 8.0.0-M1 before 8.0.1
- Apache Grails SiteMesh 3 7.2.0 before 7.2.5
- Apache Grails SiteMesh 3 8.0.0-M2 before 8.0.1
- Apache Grails Views Core 7.0.0-M4 before 7.0.18
- Apache Grails Views Core 7.1.0-RC1 before 7.1.8
- Apache Grails Views Core 7.2.0 before 7.2.5
- Apache Grails Views Core 8.0.0-M1 before 8.0.1
- Grails GSP 3.0.0.RC2 through 7.0.0-M3
- Grails Web SiteMesh 2.4.0.M2 through 6.2.4
- Grails Views Core 2.1.0.RC1 through 4.0.0-M3

Description:

Improper Limitation of a Pathname to a Restricted Directory ('Path Traversal') vulnerability in Apache Grails layout, view and template resolution (grails-gsp-core, grails-layout, grails-views-core from 7.0.0-M4 through 7.0.17, from 7.1.0-RC1 through 7.1.7, from 7.2.0 through 7.2.4, and from 8.0.0-M1 through 8.0.0, with grails-layout starting at 7.0.0-RC1; and grails-sitemesh3 from 7.2.0 through 7.2.4 and from 8.0.0-M2 through 8.0.0).

Where an application takes a layout name (<meta name="layout">, render(layout: ...), <g:applyLayout> or a controller layout) or a view or template name (render or <g:render>) from a request, an attacker could resolve and render templates outside the intended directory. Where GSPs are loaded from the file system (in development, when grails.gsp.view.dir is set, or in a WAR with GSP reloading enabled), '..' segments or percent-encoded sequences ('%2e%2e', '%2f') could reach above grails-app/views and render and execute any readable '.gsp' file on disk. A view, template or layout name starting with '/WEB-INF' or '/grails-app/views/' followed by a resource location such as 'file:' or 'classpath:' was resolved by the ApplicationContext resource loader regardless of how GSPs were packaged, including in packaged applications. With JSON or markup views installed, a view or template name containing '..' segments could reach above grails-app/views in development and render and execute '.gson' or '.gml' files elsewhere on disk (JSON views also incorporate the request Accept-Version header into the path they look up).

This issue also affects org.grails:grails-gsp (3.0.0.RC2 through 7.0.0-M3), org.grails:grails-web-sitemesh (2.4.0.M2 through 6.2.4) and org.grails:views-core (2.1.0.RC1 through 4.0.0-M3), released before Grails joined the ASF, for which no fix will be released.

Users are recommended to upgrade to Apache Grails 7.0.18, 7.1.8, 7.2.5 or 8.0.1, which fix this issue by keeping layout, view and template resolution within their intended directory and rejecting '%' and resource-scheme locations. Applications should also never pass untrusted request values directly as a layout, view or template name, and should instead map request values to a fixed set of allowed names.

Credit:

Scott Murphy Heiberg (finder)

References:

https://grails.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-154630

