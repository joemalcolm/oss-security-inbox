X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/9
Message-ID: <e72868f9-3cae-46b2-bb5c-02f318473f07@cpansec.org>
Date: Tue, 8 Dec 2026 17:28:49 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-123771: EV::ClickHouse versions before 0.09 for Perl allow a ClickHouse server to block the event loop via the timezone of a DateTime column type
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-123771                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-123771

   Distribution:  EV-ClickHouse
       Versions:  before 0.09
       MetaCPAN:  https://metacpan.org/dist/EV-ClickHouse
       VCS Repo:  https://github.com/vividsnow/perl5-ev-clickhouse


EV::ClickHouse versions before 0.09 for Perl allow a ClickHouse server
to block the event loop via the timezone of a DateTime column type

Description
-----------
EV::ClickHouse versions before 0.09 for Perl allow a ClickHouse server
to block the event loop via the timezone of a DateTime column type.

EV::ClickHouse is an asynchronous ClickHouse client for the EV event
loop.

Over the native protocol, the client copies the timezone named in a
server-sent DateTime or DateTime64 column type into the TZ environment
variable without validation and calls tzset. glibc treats a TZ value
starting with / or : as a file path and opens it, so a value naming a
FIFO or a device that never returns data hangs the process inside
tzset. SELECT results reach this when decode_datetime is enabled. From
0.07, a native INSERT also reaches it, as the encoders take column
types from the server.

A malicious server, or an attacker on the path of a connection without
TLS, can stop every connection and timer in the process.

Problem types
-------------
- CWE-73 External Control of File Name or Path

Solutions
---------
Upgrade to EV-ClickHouse 0.09 or later.

References
----------
https://github.com/vividsnow/perl5-ev-clickhouse/commit/7cee9e690ec6ef15ec5857941fa642ead7079440.patch
https://man7.org/linux/man-pages/man3/tzset.3.html

