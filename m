X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/2
Message-ID: <0db2a7eb-246a-470f-a425-f522e66c7888@oracle.com>
Date: Thu, 10 Dec 2026 17:54:44 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-28920 found in apple-zlib with LLM-assisted fuzzing
Content-Type: text/plain; charset=utf-8

https://projectzero.google/2026/12/ubiquitous-binary-zlib.html
describes how they found CVE-2026-28920, an uninitialized memory disclosure in
the inflate implementation in Apple's fork of zlib, that works on Apple devices,
including those with Memory Integrity Enforcement (MIE), using an LLM to
generate test cases that are "syntactically valid but semantically invalid".

Apple fixed this in the source of their fork at:
https://github.com/apple-oss-distributions/zlib/commit/3dbd11404a18ac1d6ed3ca9c1d6a01d049bf8674

The tool created for this has been open sourced at:
https://github.com/googleprojectzero/p0tools/tree/master/zforge
