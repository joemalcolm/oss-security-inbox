X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/8
Message-ID: <d4b6f234-a008-4df0-4a53-b00fd583258b@apache.org>
Date: Mon, 30 Nov 2026 10:30:29 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133639: Apache Struts: Javatemplates plugin writes additional tag attributes without HTML escaping 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Struts 2.2.1 through 2.3.37
- Apache Struts 2.5.0 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Improper neutralization of input during web page generation ('Cross-site Scripting') vulnerability in Apache Struts. If the application uses the Javatemplates plugin, an additional attribute passed to a UI tag, that is an attribute which is not part of the tag's own attribute set and is written through to the rendered element, is placed into the page without HTML escaping. Where such an attribute carries a value derived from the request, a crafted request could inject markup or script into the rendered page. Applications rendering the UI tags with the default FreeMarker templates are not affected.

This issue affects Apache Struts: from 2.2.1 through 2.3.37, from 2.5.0 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Claude and Ada Logics (finder)

References:

https://cwiki.apache.org/confluence/display/WW/S2-083
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133639

