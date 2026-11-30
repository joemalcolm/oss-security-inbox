X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/11/30/15
Message-ID: <20261130134545.GA15344@openwall.com>
Date: Mon, 30 Nov 2026 14:45:45 +0100
From: Solar Designer <solar@...nwall.com>
To: oss-security@...ts.openwall.com
Cc: Alex O'Ree <alexoree@...che.org>, Apache Security Team <security@...che.org>
Subject: Apache JSPWiki: 22 CVEs
Content-Type: text/plain; charset=utf-8

Hi,

Alex O'Ree sent us 22 CVE disclosures in Apache JSPWiki on November 25.
I felt this was too many to accept as-is, so I asked for them to be
combined into one posting.  Unfortunately, Alex was unwilling to do so.
I ended up taking care of it myself today, see below.

Alexander


Subject: CVE-2026-71501: Apache JSPWiki: XSS vulnerability on Edit.jsp 
Date: Wed, 25 Nov 2026 01:41:37 +0000

Severity: moderate 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) through 2.12.4

Description:

Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') vulnerability in Apache JSPWiki.



This issue affects Apache JSPWiki: through 2.12.4.



Users are recommended to upgrade to version 2.12.5, which fixes the issue.

This issue is being tracked as JSPWIKI-1274 

Credit:

Keith Lee from Foregenix (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-71501
https://issues.apache.org/jira/browse/JSPWIKI-1274

---

Subject: CVE-2026-71902: Apache JSPWiki: XSS vulnerability (Group.jsp) 
Date: Wed, 25 Nov 2026 01:43:41 +0000

Severity: moderate 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) through 2.12.4

Description:

Cross Site Scripting (XSS) in Group.jsp in Apache JSPWIKI on versions older than 2.12.5 allows attacker to execute javascript via a specially crafted url
Users are recommended to upgrade to version 2.12.5, which fixes this issue.

Credit:

Keith Lee from Foregenix (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-71902

---

Subject: CVE-2026-71903: Apache JSPWiki: Stored XSS via Image Plugin 
Date: Wed, 25 Nov 2026 01:45:18 +0000

Severity: moderate 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) through 2.12.4

Description:

Cross Site Scripting (XSS) in JSPWIKI in versions 2.12.4 and older. allows attacker to execute javascript via injection using the image plugin.
Users are recommended to upgrade to version 2.12.5, which fixes this issue.

This issue is being tracked as JSPWIKI-1276 

Credit:

Geo <cve@...eby.com> (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-71903
https://issues.apache.org/jira/browse/JSPWIKI-1276

---

Subject: CVE-2026-78089: Apache JSPWiki: XSS in SvnStyleDiffProvider 
Date: Wed, 25 Nov 2026 01:46:56 +0000

Severity: important 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) 3.0.0

Description:

Injection/Cross Site Scripting potential in SvnStyleDiffProvider in Apache JSPWIKI 3.0.0 on all platforms allows improperly formatted content to render within the browser, potentially exposing javascript based exploits. 
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1277 

Credit:

CyanM0un (GitHub: CyanM0un) (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78089
https://issues.apache.org/jira/browse/JSPWIKI-1277

---

Subject: CVE-2026-78090: Apache JSPWiki: XSS InsertPage 
Date: Wed, 25 Nov 2026 01:49:11 +0000

Severity: important 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) 2.1.37 through 3.0.0

Description:

Cross Site Scripting/Injection in Apache JSPWIKI versions 2.X to 3.0.0 inclusive on all platforms allows an attacker to potentially render unescaped inputs to the browser when creating a new page.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1278 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78090
https://issues.apache.org/jira/browse/JSPWIKI-1278

---

Subject: CVE-2026-78091: Apache JSPWIKI: XSS in
Date: Wed, 25 Nov 2026 01:51:28 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.10 through 3.0.0

Description:

Cross Site scripting/injection in ReferringUndefinedPagesPlugin in Apache JSPWIKI on all platforms allows specific fields in the plugin to render unescaped content to the browser.
Users are recommended to upgrade to version 3.0.1 which fixes this issue.

This issue is being tracked as JSPWIKI-1279 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78091
https://issues.apache.org/jira/browse/JSPWIKI-1279

---

Subject: CVE-2026-78092: Apache JSPWIKI: XSS in AttachmentServlet 
Date: Wed, 25 Nov 2026 01:53:01 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 1.0.0 through 3.0.0

Description:

Stored XSS/Cross Site Scripting/Injection in the attachment servlet in Apache JSPWIKI on all platforms, all previous versions allows an attacker to upload a malicious HTML file and then potentially have it rendered in browser due to lax rules of rendering inline vs a file download.




Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1280 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78092
https://issues.apache.org/jira/browse/JSPWIKI-1280

---

Subject: CVE-2026-78093: Apache JSPWIKI: XSS in WeblogPlugin 
Date: Wed, 25 Nov 2026 01:54:06 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 1.0.0 through 3.0.0

Description:

Cross Site Scripting/injection in WeblogPlugin in Apache JSPWIKI on all versions previous to 3.0.1 on all platforms allows an attack to bypass content encodingf mechanisms to render raw html or javascript onto the page.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1281 

Credit:

mhsn.iranmanesh@...il.com (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78093
https://issues.apache.org/jira/browse/JSPWIKI-1281

---

Subject: CVE-2026-78094: Apache JSPWIKI: XSS in SampleAjaxPlugin 
Date: Wed, 25 Nov 2026 01:55:08 +0000

Severity: low 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.10.0 through 3.0.0

Description:

Cross Site scripting/injection in SampleAjaxPlugin in Apache JSPWIKI on all versions prior to 3.0.1 on all platforms allows attacker to bypass page encoding, potentially rendering raw html or javascript on the page

Users are recommended to upgrade to version 3.0.1, which fixes this issue.

Credit:

Ivan "Steph" Iushkevich (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78094

---

Subject: CVE-2026-78095: Apache JSPWIKI: XSS in Markdown PluginContent 
Date: Wed, 25 Nov 2026 01:56:24 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.4.0 through 3.0.0

Description:

Cross Site Scripting in Markdown renderer in Apache JSPWIKI 2.4 through 3.0.0 on all platforms allows attacker to bypass html encoding techniques to potentially render raw html or javascript in the browser.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1283 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78095
https://issues.apache.org/jira/browse/JSPWIKI-1283

---

Subject: CVE-2026-78096: Apache JSPWIKI: Cross Site Scripting in PageTab 
Date: Wed, 25 Nov 2026 01:57:26 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.10.0 through 3.0.0

Description:

Cross Site Scripting/Injection in PageTab.jsp in Apache JSPWIKI versions 2.10 through 3.0.0 on all platforms allows an attacker to make a specially crafted wiki page and share a custom URL that bypasses html and javascript encoding techniques, enabling render and execution in the browser.




Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1284 

Credit:

CyanM0un (GitHub: CyanM0un) (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78096
https://issues.apache.org/jira/browse/JSPWIKI-1284

---

Subject: CVE-2026-78114: Apache JSPWiki: Session fixation in the login flow
Date: Wed, 25 Nov 2026 01:58:53 +0000

Severity: 
    CVSS 4.0: 10.0 (critical) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:H/SI:H/SA:H

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) 2.10.0 through 3.0.0

Description:

Session Fixation in the login flow of Apache JSPWiki versions 2.10 through 3.0.0 on all platforms. The session identifier was not replaced when a user authenticated, so an attacker who could set a known session identifier in the browser of a victim could use the same identifier after the victim logged in.



Users are recommended to upgrade to version 3.0.1 (3.x) or 2.12.6 (2.x), which fix this issue.

This issue is being tracked as JSPWIKI-1301 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78114
https://issues.apache.org/jira/browse/JSPWIKI-1301

---

Subject: CVE-2026-78098: Apache JSPWIKI: Page level ACL bypass 
Date: Wed, 25 Nov 2026 02:00:52 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.5.54 through 3.0.0

Description:

Wiki page level access control list bypass in Apache JSPWIKI versions prior to 3.0.1 on all platforms allows an attacker to bypass page level access controls through a specifically crafted wiki page.
Users are recommended to upgrade to version 3.0.1 which fixes this issue.

This issue is being tracked as JSPWIKI-1286 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78098
https://issues.apache.org/jira/browse/JSPWIKI-1286

---

Subject: CVE-2026-78099: Apache JSPWIKI: CsrfProtectionFilter improperly
Date: Wed, 25 Nov 2026 02:01:54 +0000

Severity: important 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.11.0 through 3.0.0

Description:

Cross Site Request Forgery in multiple components in Apache JSPWIKI on the specified versions on all platforms allows an attacker to bypass CSRF protections under specific conditions and http methods.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1287 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78099
https://issues.apache.org/jira/browse/JSPWIKI-1287

---

Subject: CVE-2026-78102: Apache JSPWiki: Unsafe reflection causes Denial of
Date: Wed, 25 Nov 2026 02:05:12 +0000

Severity: important 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-war) 1.6.1 through 3.0.0

Description:

Denial of Service in DefaultPluginManager in Apache JSPWIKI versions prior to the fixed version on all platforms allows an attacker to spawn multiple threads until resource exhaustion or to class load any class on the classpath and creating an instance of it.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1290 

Credit:

MopMonk-AI (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78102
https://issues.apache.org/jira/browse/JSPWIKI-1290

---

Subject: CVE-2026-78111: Apache JSPWIKI: Token exposure 
Date: Wed, 25 Nov 2026 02:10:10 +0000

Severity: moderate 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.10.0 through 3.0.0

Description:

Token Exposure in AttachmentTab.jsp in Apache JSPWIKI in the effected version on all platforms exposes the Cross Site Request Forgery protected token via the address bar.




Users are recommended to upgrade to version 3.0.1 which fixes this issue.

This issue is being tracked as JSPWIKI-1298 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78111
https://issues.apache.org/jira/browse/JSPWIKI-1298

---

Subject: CVE-2026-82359: Apache JSPWIKI: CsrfProtectionFilter not applied
Date: Wed, 25 Nov 2026 02:08:25 +0000

Severity: critical 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 3.0.0

Description:

Cross Site Request Forgery protections are improperly configured in jspwiki.war in Apache JSPWIKI 3.0.0 on all platforms allows attacker to bypass protections for CSRF. A work around exists for existing deployments.
Users are recommended to upgrade to version 3.0.1 which fixes this issue.

This issue is being tracked as JSPWIKI-1303 

Credit:

n0mi1k (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-82359
https://issues.apache.org/jira/browse/JSPWIKI-1303

---

Subject: CVE-2026-122121: Apache JSPWIKI: Reflected XSS in Group.jsp via
Date: Wed, 25 Nov 2026 02:14:42 +0000

Severity: moderate 

Affected versions:

- Apache JSPWIKI 2.10.0 before 3.0.0

Description:

Cross Site Scripting (XSS) in 2.10 Legacy Theming in Apache JSPWIKI version 2.10.0 through 3.0.0 on all platforms allows specially crafted filenames of uploaded attachments to potentially render unescaped html or javascript to the browser.




Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1351 

Credit:

Eshan Singh (R0X4R) https://github.com/R0X4R (finder)

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-122121
https://issues.apache.org/jira/browse/JSPWIKI-1351

---

Subject: CVE-2026-78110: Apache JSPWIKI: Stored CSS injection ImagePlugin 
Date: Wed, 25 Nov 2026 02:18:30 +0000

Severity: moderate 

Affected versions:

- Apache JSPWIKI 2.1.4 before 3.0.0

Description:

Cascading Style Sheet injection in Image plugin in Apache JSPWIKI versions 2.1.4 through 3.0.0 on all platforms allows an authenticated attacker to edit an page and fool users into clickjacking/phishing attacks.




Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1297 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78110
https://issues.apache.org/jira/browse/JSPWIKI-1297

---

Subject: CVE-2026-78108: Apache JSPWIKI: Tika indexing causing resource
Date: Wed, 25 Nov 2026 02:19:56 +0000

Severity: moderate 

Affected versions:

- Apache JSPWIKI 2.11.0.M7 before 3.0.0

Description:

Resource Exhaustion in Tika Search provider in Apache JSPWIKI versions 2.11.0.M7 through 3.0.0 on all platforms allows attackers to upload specifically crafted attachments that expiolt a known issue with Tika that leads to resource (system memory) exhaustion, causing denial of service.
Users are recommended to either stop using the Tika provider in favor of another available provider or ti upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1295 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78108
https://issues.apache.org/jira/browse/JSPWIKI-1295

---

Subject: CVE-2026-125949: Apache JSPWiki: XSS in Markdown inline image
Date: Wed, 25 Nov 2026 02:21:44 +0000

Severity: moderate 

Affected versions:

- Apache JSPWiki (org.apache.jspwiki:jspwiki-markdown) 2.11.0 through 3.0.0

Description:

Cross Site Scripting (XSS) in the Markdown renderer of Apache JSPWiki 2.11.0 through 3.0.0 on all platforms, when the Markdown syntax is enabled, allows an attacker who can edit a page to execute javascript in the browser of a visitor of that page. The text and the url of an inline image were written into the attributes of the img element without encoding.
Users are recommended to upgrade to version 3.0.1, which fixes this issue. A fix was also backported to 2.12.6

This issue is being tracked as JSPWIKI-1296 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-125949
https://issues.apache.org/jira/browse/JSPWIKI-1296

---

Subject: CVE-2026-78105: Apache JSPWIKI: WYSIWYG editors XSS 
Date: Wed, 25 Nov 2026 02:24:08 +0000

Severity: moderate 

Affected versions:

- Apache JSPWIKI (org.apache.jspwiki:jspwiki-war) 2.10.0 through 3.0.0

Description:

Cross Site Scripting/injection in WYSIWYG editor in Apache JSPWIKI from 2.10 through 3.0.0 on all platforms allows attacker to inject html or javascript outside of the textarea bounds used for rendering.
Users are recommended to upgrade to version 3.0.1, which fixes this issue.

This issue is being tracked as JSPWIKI-1292 

References:

https://jspwiki.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-78105
https://issues.apache.org/jira/browse/JSPWIKI-1292

