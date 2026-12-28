X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/16
Message-ID: <6ef4ccba-7842-8739-e31e-14d6df747851@apache.org>
Date: Mon, 28 Dec 2026 05:19:25 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146959: Apache Karaf: Viewer can persist shell aliases that run with other users' roles 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Karaf before 4.4.14
- Apache Karaf 4.5.0 before 4.5.1

Description:

The shell:alias command has no entry in the default shell command ACL. Its --persist option appends the given text, unchecked, to etc/shell.init.script. Every new console session (SSH, client or local console) runs that script with the roles of the user who opens the session. An authenticated user with only the viewer and ssh roles can therefore add commands to the script, or redefine a default alias, so that they run with the roles of the next administrator who opens a console session. This gives the viewer the effect of commands reserved to the admin role, such as shell:exec, which runs operating system commands.


Users are recommended to upgrade to version 4.5.1 or 4.4.14, which fixes the issue. An upgrade keeps the existing etc files, so administrators of existing installations should also add the following rules to etc/org.apache.karaf.command.acl.shell.cfg:




alias[/.*(-p|--persist).*/] = admin
alias = viewer


Alternatively, they can set karaf.secured.command.compulsory.roles=admin in etc/system.properties.

Credit:

Mansoor Ahmad (wict0rious) (reporter)

References:

https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146959

