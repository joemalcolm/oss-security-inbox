X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/20
Message-ID: <aypIVFRFfcvNY3Wm@doggett>
Date: Tue, 22 Dec 2026 10:52:20 +0100
From: Peter Bex <peter@...e-magic.net>
To: Open Source Security <oss-security@...ts.openwall.com>
Subject: CVE request for request smuggling vulnerability in Spiffy (HTTP server for CHICKEN)
Content-Type: text/plain; charset=utf-8

Hello all,

I would like to request a CVE for a request smuggling vulnerability in
Spiffy, the HTTP server for CHICKEN Scheme.

This is potentially an issue when using Spiffy behind a reverse proxy.
When using Spiffy directly, requests are parsed incorrectly, but one
cannot smuggle requests to different users.

When Spiffy handles a request with a body (such as a POST), the handler
procedure supplied by the user (or the built-in default handler) is
supposed to consume the request body.  If a response is sent *without*
reading the body, *and* the request is kept alive, the start of the body
is then incorrectly parsed as the next request's HTTP line.

Even the default handlers do this wrong when an unexpected body is sent
along with a request type that does not typically include a body.
So, for instance, when a handler uses send-static-file, send-response or
send-status, or when using one of the default handlers such as
handle-directory, handle-file or handle-not-found (explicitly or
implicitly), the request body will not be consumed.

This is exacerbated by the fact that when responding to HTTP/1.0
requests, the response is crafted as a HTTP/1.1 response, which means
the request is more likely to be incorrectly kept alive, even if it does
not respond with a Connection: keep-alive header.

This bug is fixed in Spiffy 6.6 (for both CHICKEN 5 and CHICKEN 6).
All earlier versions are affected.

This bug was reported by Indra Setiawan.

For the official announcement, see
https://lists.nongnu.org/archive/html/chicken-users/2026-12/msg00041.html

Cheers,
Peter Bex
