X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/14
Message-ID: <83723610-6a2e-f5dd-aa0d-c3c5d9bb8322@apache.org>
Date: Mon, 28 Dec 2026 05:18:08 +0000
From: Jean-Baptiste Onofré <jbonofre@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-135274: Apache Karaf: viewer-role console user bypasses shell ACL via Gogo reflection redirection (RCE arbitrary file write) 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Karaf through 4.4.13
- Apache Karaf 4.5.0

Description:

An authorization bypass in the Apache Karaf shell allows an authenticated console user holding only the viewer (and ssh) role to execute arbitrary operating system commands as the Karaf process user, write arbitrary files, and escalate privileges to "admin" (for example by modifying etc/users.properties).


This is an incomplete fix for CVE-2018-11786. SecuredSessionFactoryImpl checks the shell:.invoke (reflection) and shell:.redirect (IO redirection) ACL rules, but those entries were omitted from the shipped etc/org.apache.karaf.command.acl.shell.cfg configuration and child instance templates. Because Karaf command ACLs fail open on Specificity.NO_MATCH by default, any authenticated console user could use Gogo reflection and redirection. Additionally, shell:addCommand, shell:removeCommand, and shell:alias -p/--persist lacked ACL restrictions in the shipped shell ACL.

MitigationUpgrade to Apache Karaf 4.4.14 or 4.5.1.




As a workaround on existing deployments, add the following entries to etc/org.apache.karaf.command.acl.shell.cfg (and any child instances):




    

  addCommand = admin
  

  removeCommand = admin
  

  alias[/.*(-p|--persist).*/] = admin
  

  alias = viewer
  

  .invoke = admin
 

  .redirect = admin


  
    




and comment out the unused max_colors / right-prompt reflection block in etc/shell.init.script.

Credit:

JunXie <xiejunyl@...oud.com> (reporter)

References:

https://karaf.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-135274

