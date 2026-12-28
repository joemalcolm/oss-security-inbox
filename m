X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/13
Message-ID: <CA+v+6sH8h0VNV_1CkCiGXb-D-hDGLwqQjZu3gy4XxjMSDSzayQ@mail.gmail.com>
Date: Mon, 28 Dec 2026 13:48:07 +0100
From: Arturo Bernal <abernal@...che.org>
To: httpclient-users@...apache.org, announce@...che.org, dev@...apache.org,  security@...che.org, oss-security@...ts.openwall.com
Subject: CVE-2026-137904: Apache HttpComponents Core: HTTP/2 rapid-reset protection bypassed via server-triggered stream resets
Content-Type: text/plain; charset=utf-8

Severity: moderate

Affected versions:

- Apache HttpComponents Core 5.5

Description:

HttpCore 5.5 added a per-connection limit on rapid HTTP/2 stream
resets (commit 930711091) to defend against the rapid-reset class of
denial-of-service attack (CVE-2023-44487). The limit was only
consulted when the peer sent RST_STREAM. A remote, unauthenticated
client could get the same effect without ever sending RST_STREAM: open
a stream, then send a frame that makes the server reset the stream
itself, for example WINDOW_UPDATE with a zero increment. That path,
and other server-triggered reset paths attributable to the peer (such
as WINDOW_UPDATE overflow, DATA or HEADERS received after END_STREAM,
a content-length mismatch, malformed headers, undecodable content, a
self-dependent PRIORITY frame), called stream reset directly without
charging the limiter. SETTINGS_MAX_CONCURRENT_STREAMS did not help,
since each stream was freed as soon as it was reset. On one
connection, 300,000 request/reset cycles were completed in 1.8 seconds
with no GOAWAY, against 136 before the connection was closed when
using the counted, client-sent RST_STREAM path.

Mitigation:

Upgrade to Apache HttpComponents Core 5.5.1, which charges local
stream resets provoked by the peer against the same rapid-reset limit
as client-sent RST_STREAM.

Credit:

Aleksandar Djordjevic, who reported this issue.

References:

https://github.com/apache/httpcomponents-core/commit/1dd31aad5398ec41fcfc888780216c22e8e28c94
https://hc.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-137904
