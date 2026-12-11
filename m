X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/36
Message-ID: <38bcc02c-9b0c-429a-b9a7-390e9771c676@oracle.com>
Date: Fri, 11 Dec 2026 11:45:31 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: CPython: [CVE-2026-147483] http.client accepts responses with conflicting Content-Lengths, enabling response splitting
Content-Type: text/plain; charset=utf-8




-------- Forwarded Message --------
Subject: 	[Security-announce][CVE-2026-147483] http.client accepts responses 
with conflicting Content-Lengths, enabling response splitting
Date: 	Fri, 11 Dec 2026 09:51:15 -0500
From: 	Brett Smith <brett.smith@...hon.org>
Reply-To: 	security-sig@...hon.org
To: 	security-announce@...hon.org

There is a MEDIUM severity vulnerability affecting CPython.

When http.client parsed a server response with multiple Content-Length
headers, it arbitrarily chose one to accept. This could enable response
splitting attacks if the client is behind a proxy or similarly deployed.

Please see the linked CVE ID for the latest information on affected
versions:

* <https://www.cve.org/CVERecord?id=CVE-2026-147483>
* <https://github.com/python/cpython/issues/163335>
* <https://github.com/python/cpython/pull/163346>

_______________________________________________
Security-announce mailing list -- security-announce@...hon.org
https://mail.python.org/mailman3//lists/security-announce.python.org


