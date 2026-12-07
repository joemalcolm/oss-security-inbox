X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/07/2
Message-ID: <CALtw-amAhbj21GNz+UOxGJP1sKT0DGpt429F4be0g8nnQGhV8Q@mail.gmail.com>
Date: Mon, 7 Dec 2026 20:39:00 +0400
From: Huzaifa Sidhpurwala <huzaifas@...hat.com>
To: oss-security@...ts.openwall.com
Subject: zip4j: Seven Security Issues
Content-Type: text/plain; charset=utf-8

Hi All,

During a security assessment of zip4j we identified seven vulnerabilities
in the archive-parsing and extraction paths. Details follow; patches are
also attached to this email.

1.  Arbitrary file write outside extraction root (dangling-symlink
getCanonicalPath() bypass) - CWE-59 / CWE-22
2.  Unbounded allocation from zip64 EOCD size field (98 B input → 2 GiB
allocation) - CWE-770
3.  Unbounded allocation from symlink entry uncompressedSize (117 B → 2
GiB) - CWE-770
4.  Decompression bomb via overlapping offsetLocalHeader (bypasses disk
quotas) - CWE-405 / CWE-409
5.  Retained-heap amplification via extra-data records (~12:1) - CWE-770
6.  Retained-heap amplification via central-directory strings (~2.3:1) -
CWE-770
7.  CPU stall via deep entry paths (getCanonicalPath()/mkdirs()
super-linear cost) - CWE-40

Finding 1 allows an attacker to create a file at an attacker-controlled
path (with attacker-chosen content, POSIX mode, and mtime) using the
default, documented extraction API — we recommend prioritising it.
Findings 2–4 are pre-authentication denial-of-service issues reachable with
sub-100-KB inputs.
Findings 5–7 are lower-severity resource-consumption issues reported for
completeness.

We have been trying to contact the upstream maintainer for several months,
but have received no response. In the meantime, some of the issues have
been made public by other parties via its GitHub repository; for example
https://github.com/srikanth-lingala/zip4j/pull/591 and
https://github.com/srikanth-lingala/zip4j/pull/600
In the meantime, more details about the issues are available on request (I
don't want to put too many details in the email)

Acknowledgements: Red Hat Lightwell Project.

Can CVE IDs please be assigned to these security issues?

-- 
Regards,

Huzaifa Sidhpurwala
Senior Principal Product Security Engineer
AI security, safety and trustworthiness

Content of type "text/html" skipped

Download attachment "finding-2-zip64-eocd-allocation.patch" of type "application/octet-stream" (6232 bytes)

Download attachment "finding-1-symlink-arbitrary-file-write.patch" of type "application/octet-stream" (9222 bytes)

Download attachment "finding-4-overlapping-offset-bomb.patch" of type "application/octet-stream" (13474 bytes)

Download attachment "finding-3-symlink-target-allocation.patch" of type "application/octet-stream" (7386 bytes)

Download attachment "finding-5-extra-data-records.patch" of type "application/octet-stream" (27479 bytes)

Download attachment "finding-6-cd-string-allocation.patch" of type "application/octet-stream" (15600 bytes)

Download attachment "finding-7-path-depth.patch" of type "application/octet-stream" (8922 bytes)
