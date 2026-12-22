X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/19
Message-ID: <aypEsmH5UdDhGjUQ@doggett>
Date: Tue, 22 Dec 2026 10:36:50 +0100
From: Peter Bex <peter@...e-magic.net>
To: Open Source Security <oss-security@...ts.openwall.com>, cve-assign@...re.org
Subject: CVE request for denial of service in intarweb (HTTP library for CHICKEN)
Content-Type: text/plain; charset=utf-8

Hello all,

I would like to request a CVE for a denial of service vulnerability in
intarweb, the HTTP library for CHICKEN Scheme.

When parsing a HTTP header, the "http-line-limit" parameter is meant to
avoid parsing overlong lines into memory.  However, when parsing a
quoted value, this limit would be applied only after fully consuming the
quoted part of the header.

This means that an attacker would be able to intentionally bypass the
http-line-limit parameter setting by simply quoting the header.  The
line would be rejected, but the memory would already have been consumed
at that point.

This bug has been fixed in intarweb 2.2.0 for CHICKEN 5 and intarweb
3.1.0 for CHICKEN 6.  Earlier 2.x and 3.x versions are vulnerable.
We suggest anyone using intarweb to upgrade to the new version as soon
as possible.

This bug was reported by Indra Setiawan.

For the official announcement, see
https://lists.nongnu.org/archive/html/chicken-users/2026-12/msg00040.html

Cheers,
Peter Bex
