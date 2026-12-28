X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/18
Message-ID: <7f9c2876-e416-7c85-faf1-5e65a94a5ca9@apache.org>
Date: Mon, 28 Dec 2026 05:20:11 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149701: Apache Karaf: A viewer-only console user installs and starts arbitrary bundles with feature repo-add feature refresh (feature refresh has no command ACL) 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Karaf 4.2.0 before 4.4.14
- Apache Karaf 4.5.0 before 4.5.1

Description:

The default ACL for the feature console commands lets users with the viewer role run feature:repo-add, and doesn't restrict feature:refresh. A features repository can redefine a feature that is already installed, using the same name and version. An authenticated user with only the viewer and ssh roles can add such a repository and run feature:refresh. Karaf then reprovisions the installed features against the redefined feature, and installs and starts bundles chosen by that user. The same happens the next time an administrator installs or uninstalls a feature. The user gets code execution in the Karaf JVM, which the default ACLs reserve to the admin role (feature:install). This is a different issue from CVE-2026-130808 and CVE-2026-124615, which covered feature:requirement-add and feature:requirement-remove.


Users are recommended to upgrade to Karaf version 4.4.14 or 4.5.1, which fixes the issue. The fix changes the default etc/org.apache.karaf.command.acl.feature.cfg, so installations that keep their existing etc folder must also apply the workaround.




The workaround is to update etc/org.apache.karaf.command.acl.feature.cfg adding:




refresh = admin

repo-add = admin




and remove the repo-add[/.*[-][i].*/] = admin and repo-add = viewer lines. Only deployments that give console access to users without the admin role are exposed.

Credit:

F1Security Team HLML (@HLMLSAMDO) (reporter)

References:

https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149701

