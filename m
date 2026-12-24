X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/8
Message-ID: <96195b75-7541-4db8-904e-c0e42badf449@cpansec.org>
Date: Thu, 24 Dec 2026 00:55:10 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: cve-announce@...urity.metacpan.org, oss-security@...ts.openwall.com
Subject: CVE-2026-130487: JSON::YY versions before 0.07 for Perl allow stack exhaustion via unbounded recursion when decoding deeply nested JSON
Content-Type: text/plain; charset=utf-8

========================================================================
CVE-2026-130487                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-130487

   Distribution:  JSON-YY
       Versions:  before 0.07
       MetaCPAN:  https://metacpan.org/dist/JSON-YY
       VCS Repo:  https://github.com/vividsnow/perl5-json-yy


JSON::YY versions before 0.07 for Perl allow stack exhaustion via
unbounded recursion when decoding deeply nested JSON

Description
-----------
JSON::YY versions before 0.07 for Perl allow stack exhaustion via
unbounded recursion when decoding deeply nested JSON.

JSON::YY is a JSON encoder and decoder with a document manipulation
API, backed by yyjson.

decode_json, decode_json_ro, the decode method and jgetp convert parsed
JSON to Perl data by recursing once per level of array or object
nesting, and nothing limits the depth. max_depth applies only to
encoding.

Deeply nested JSON from an attacker exhausts the C stack and triggers
an uncatchable segmentation fault.

Problem types
-------------
- CWE-674 Uncontrolled Recursion

Solutions
---------
Upgrade to JSON-YY 0.07 or later.

References
----------
https://metacpan.org/release/EGOR/JSON-YY-0.07/changes

