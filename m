X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/17
Message-ID: <5edadc03-8d66-16bd-ec60-f1defbfd2c69@apache.org>
Date: Mon, 28 Dec 2026 05:19:47 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146961: Apache Karaf: Viewer can write feature bundles into the Karaf installation 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Karaf before 4.4.14
- Apache Karaf 4.5.0 before 4.5.1

Description:

The feature:export-bundles command has no entry in the default feature command ACL. It copies the bundles of a feature into a directory chosen by the caller, with the file system permissions of the Karaf process. An authenticated user with only the viewer and ssh roles can therefore write bundles into the Karaf installation, for instance the hot deployment deploy folder. This has the same effect as feature:install, which is reserved to the admin role: the viewer can install and run code in Karaf.


Users are recommended to upgrade to version 4.5.1 or 4.4.14, which fixes the issue. An upgrade keeps the existing etc files, so administrators of existing installations should also add export-bundles = admin to etc/org.apache.karaf.command.acl.feature.cfg. Alternatively, they can set karaf.secured.command.compulsory.roles=admin in etc/system.properties.

Credit:

Mansoor Ahmad (wict0rious) (reporter)

References:

https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146961

