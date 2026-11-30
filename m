X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/12
Message-ID: <4cd9c313-d603-d427-c3ff-929469161da1@apache.org>
Date: Mon, 30 Nov 2026 10:31:08 +0000
From: Lukasz Lenart <lukaszlenart@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-133643: Apache Struts: doubleselect tag writes a value into the page script without script escaping 
Content-Type: text/plain; charset=utf-8

Severity: low 

Affected versions:

- Apache Struts 2.1.8 through 2.3.37
- Apache Struts 2.5.0 through 2.5.33
- Apache Struts 6.0.0 through 6.12.0
- Apache Struts 7.0.0 through 7.4.0

Description:

Improper neutralization of input during web page generation ('Cross-site Scripting') vulnerability in Apache Struts. If the application uses the doubleselect tag with the doubleMultiple attribute set, the value the tag preselects in its second list, for example a value submitted with the request and shown again on the form, is written into the script the tag generates without the escaping a script context requires. A crafted value can execute script in the page, and a Content Security Policy that relies on nonces does not prevent it. Applications that do not use the doubleselect tag, or use it without the doubleMultiple attribute, are not affected.

This issue affects Apache Struts: from 2.1.8 through 2.3.37, from 2.5.0 through 2.5.33, from 6.0.0 through 6.12.0, from 7.0.0 through 7.4.0.

Users are recommended to upgrade to version 6.13.0 or 7.5.0, which fixes the issue.

Credit:

Aaron Elijah Mars (Aeon) (finder)
Yu Deshui (于得水), (@qiushui_sky) (reporter)

References:

https://cwiki.apache.org/confluence/display/WW/S2-087
https://struts.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-133643

