X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/01/8
Message-ID: <f370dd4e-31c6-2983-54ee-2ff42fd264f0@apache.org>
Date: Tue, 01 Dec 2026 16:32:29 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141271: Apache Karaf: config property-set can redirect configuration writes to reserved files (etc users.properties command JMX ACLs) via felix.fileinstall.filename manager-role user can gain admin 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Karaf 4.2.7 before 4.4.13

Description:

When updating a configuration that has no backing file yet, the Karaf config service used the felix.fileinstall.filename property supplied by the caller to choose the file to write. The fix for CVE-2026-91012 restricted that file to the ${karaf.etc} directory, but files reserved to administrators, such as etc/users.properties and the JMX and shell command ACLs, are located in that directory too. The configuration storage type could also be used to target such a file.


An authenticated user with the manager role, with access to the config shell commands or the config MBean, could overwrite these files and obtain the admin role.




This issue affects Apache Karaf from 4.2.7 before 4.4.13. Users who upgraded to 4.4.12 to address CVE-2026-91012 are still affected.




Users are recommended to upgrade to version 4.4.13 or 4.5.0, which fix the issue: a configuration can only be written to a configuration file named after its own PID or, for a factory configuration, its factory PID. An existing backing file must be a configuration file.

MitigationUsers who can't upgrade should only grant the manager role to users trusted as administrators, or require the admin role for:

  *  edit, property-set, property-append, property-delete and update in etc/org.apache.karaf.command.acl.config.cfg
  *  create, setProperty, appendProperty, deleteProperty and update in etc/jmx.acl.org.apache.karaf.config.cfg


Network access to SSH and JMX should also be restricted.

Credit:

Wanxin Yin (reporter)

References:

https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-141271

