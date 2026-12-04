X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/12
Message-ID: <95276b60-cb15-48fc-660c-6067954f0531@apache.org>
Date: Fri, 04 Dec 2026 23:08:58 +0000
From: Jan Høydahl <janhoy@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-48963: Apache Solr: Rule-Based Authorization 'READ' permission gives unexpected access 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Solr 6.0.0 through 9.10.1
- Apache Solr 10.0.0

Description:

Solr's RuleBasedAuthorizationPlugin associates the wrong permission with several endpoints in versions 6.0.0 through 9.10.1 (as well as 10.0.0). Because of this mis-association, in two specific cases "read"-permissioned users were able to access endpoints that performed write operations and should've been governed by other "higher" permissions.

Deployments may be impacted by this vulnerability if and only if:


  *  They use Solr's RuleBasedAuthorizationPlugin.
  *  The configured permission list relies on the "read" predefined permission.
  *  Roles exist with the "read" permission but without other higher permissions like "update" or "collection-admin-edit"

Administrators can resolve this issue by upgrading to a Solr version outside of the affected range.  Though it may not be feasible in many setups, mitigation is also possible without requiring an upgrade by reworking the permission-list to guard "read" access more selectively - giving it to a more selective fully-trusted set of users.

This issue is being tracked as SOLR-18225 SOLR-18228 

Credit:

Wuhh (finder)
udolemi (S2W) (finder)
Andrew Rukin (Arenadata) (finder)
Fabian Fleischer (finder)
MopMonk-AI (finder)
n0mi1k Security (finder)
unayaha (finder)
Oluwaseun Esther Folorunsho (finder)
Charles Vosburgh (finder)
George Chen (finder)

References:

https://solr.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-48963
https://issues.apache.org/jira/browse/SOLR-18225
https://issues.apache.org/jira/browse/SOLR-18228

