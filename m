X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/3
Message-ID: <68d17457-dbd5-45e5-823a-b594ba511d75@oracle.com>
Date: Fri, 1 Jan 2027 11:46:51 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: CPython [CVE-2026-159501] asyncio.StreamWriter.start_tls() reads plaintext buffered before a client-side TLS upgrade as TLS-protected data
Content-Type: text/plain; charset=utf-8




-------- Forwarded Message --------
Subject: 	[Security-announce][CVE-2026-159501] asyncio.StreamWriter.start_tls() reads plaintext buffered before a client-side TLS upgrade as TLS-protected data
Date: 	Mon, 28 Dec 2026 18:37:22 +0000
From: 	Stan Ulbrych via Security-announce <security-announce@...hon.org>
Reply-To: 	security-sig@...hon.org
To: 	security-announce@...hon.org
CC: 	Stan Ulbrych <stanulbrych@...il.com>

There is a MEDIUM severity vulnerability affecting CPython.

When a client upgraded a connection to TLS with asyncio.StreamWriter.start_tls(), data that was received before the upgrade but not yet read stayed in the asyncio.StreamReader buffer. Later reads returned that data as if it had been received over TLS. An attacker able to modify the plaintext part of the connection could append data to the server's reply before the handshake, and the application would read it after the handshake as coming from the authenticated server.

With the fix, any leftover plaintext now makes the handshake fail. Only the client side of the asyncio streams API is affected.

Please see the linked CVE ID for the latest information on affected versions:

* https://www.cve.org/CVERecord?id=CVE-2026-159501
* https://github.com/python/cpython/pull/164496

-- 
Stan Ulbrych  (<https://stan.ulbrych.org>)

_______________________________________________
Security-announce mailing list -- security-announce@...hon.org
https://mail.python.org/mailman3//lists/security-announce.python.org
