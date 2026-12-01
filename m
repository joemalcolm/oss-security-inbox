X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/5
Message-ID: <84a39614-6a64-f8a9-d352-186d96490c24@apache.org>
Date: Tue, 01 Dec 2026 10:19:09 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-140880: Apache Karaf: Incorrect Authorization vulnerability in the config service 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Karaf before 4.4.13

Description:

The fix for CVE-2026-91012, released in Apache Karaf 4.4.12, restricts the file a new configuration is written to so that it stays inside ${karaf.etc}. This is not sufficient, because files reserved to the admin role, such as etc/users.properties and the JMX and command ACL files, are also located in ${karaf.etc}.


ConfigRepositoryImpl, which backs the config MBean and the config:* shell commands, still derives the target file from caller-supplied input such as the felix.fileinstall.filename property. The shipped ACLs select the required role from the configuration PID, not from the file that is written. An authenticated user with the manager role can therefore use a PID they are allowed to edit to overwrite a reserved file, and gain the admin role.




Users are recommended to upgrade to version 4.4.13 or 4.5.0, which fix the issue. A new configuration can now only be written to a file named after its own PID or factory PID, with a configuration file extension.

MitigationUsers who cannot upgrade should grant the manager role only to users trusted as much as admins. They can also require the admin role for edit, update and property-* in etc/org.apache.karaf.command.acl.config.cfg, and for create, update, setProperty, appendProperty and deleteProperty in etc/jmx.acl.org.apache.karaf.config.cfg.

Credit:

buiih <bqhuyit1710@...il.com> (reporter)

References:

https://karaf.apache.org/security/cve-2026-91012.txt
https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-140880

