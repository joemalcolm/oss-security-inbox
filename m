X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/2
Message-ID: <CALtw-a=HA4055NMBkMU7FXKL0rGaf7k=dCg7r3gY0ZsmLz+LVg@mail.gmail.com>
Date: Thu, 10 Dec 2026 10:28:35 +0400
From: Huzaifa Sidhpurwala <huzaifas@...hat.com>
To: oss-security@...ts.openwall.com
Subject: Re: zip4j: Seven Security Issues
Content-Type: text/plain; charset=utf-8

Hi All,

I am happy to inform you that the upstream maintainer has responded and
fixed the security issues in release v2.12.0.
https://github.com/srikanth-lingala/zip4j/releases/tag/v2.12.0

We have assigned CVE ids to the security issues as follows:

On Mon, Dec 7, 2026 at 8:39 PM Huzaifa Sidhpurwala <huzaifas@...hat.com>
wrote:

> Hi All,
>
> During a security assessment of zip4j we identified seven vulnerabilities
> in the archive-parsing and extraction paths. Details follow; patches are
> also attached to this email.
>
> 1.  Arbitrary file write outside extraction root (dangling-symlink
> getCanonicalPath() bypass) - CWE-59 / CWE-22
>
Fix: 7a264b66e96bd43116cb6cedd86e628bf1d56c91
Follow-ups by the maintainer:
  - 64ae609976af94e85a625e41ddc4333c98367be4 — reject chained symlinks that
escape the output directory
  - e88083314ae90f4863676984dd9ca856f91cfa3a — stop rejecting legitimate
relative symlinks
  - 85ef7683571eaf53e46057be4751bb3089df1649 — add an opt-in to allow
outside symlinks (off by default)
Public overlap: issues #586, #594 and #599 and pull request #591 describe
this; the release notes attribute the fix to #586, #594 and #599.

We have assigned CVE-2026-149241


> 2.  Unbounded allocation from zip64 EOCD size field (98 B input → 2 GiB
> allocation) - CWE-770
>
Fix: 3603dd72453666f153a9e3c762daa99a65c18611

We have assigned CVE-2026-149242

> 3.  Unbounded allocation from symlink entry uncompressedSize (117 B → 2
> GiB) - CWE-770
>
Fix: 607794bf9e19486fef68ba6964777bb4c2dd0056

We have assigned CVE-2026-149243

> 4.  Decompression bomb via overlapping offsetLocalHeader (bypasses disk
> quotas) - CWE-405 / CWE-409
>
Fix: f7af3636c83d7af19e184713c111f5affd5f05aa
Follow-ups by the maintainer:
  - b76c7a89623b074be80bc27fe723254817e7fc73 — reject entries whose data
overlaps another entry
  - ba73a7a08e287ae01eba6951ce9cdf0e7215841f — fail when an entry is larger
than its declared size
  - 5d9acb9bbeb4a12123f3c2c20b8779ffba119e8a — skip exact repeats of an
entry instead of rejecting them
  - cfb537a9387ae255131cfe458dabc57e059b46c8 — comment correction only

We have assigned CVE-2026-149244

> 5.  Retained-heap amplification via extra-data records (~12:1) - CWE-770
>

Fix: 508982afffd51ebf0411633a1c601600bc40b20c
Follow-up by the maintainer: 2378fc37e77bc18ac89eaa2d1266d9b22df83653 —
stop the entry-count check rejecting numbered split archives

We have assigned CVE-2026-149245

> 6.  Retained-heap amplification via central-directory strings (~2.3:1) -
> CWE-770
>

Fix: f74c57ab7a612707732f2be6498337c3f54f6e0d

We have assigned CVE-2026-149246

> 7.  CPU stall via deep entry paths (getCanonicalPath()/mkdirs()
> super-linear cost) - CWE-40
>

Fix: 5cec9bf0ca4ed90e9cf00bb7a06373945da6a4a1

We have assigned CVE-2026-149247

>
> Finding 1 allows an attacker to create a file at an attacker-controlled
> path (with attacker-chosen content, POSIX mode, and mtime) using the
> default, documented extraction API — we recommend prioritising it.
> Findings 2–4 are pre-authentication denial-of-service issues reachable
> with sub-100-KB inputs.
> Findings 5–7 are lower-severity resource-consumption issues reported for
> completeness.
>
> We have been trying to contact the upstream maintainer for several months,
> but have received no response. In the meantime, some of the issues have
> been made public by other parties via its GitHub repository; for example
> https://github.com/srikanth-lingala/zip4j/pull/591 and
> https://github.com/srikanth-lingala/zip4j/pull/600
> In the meantime, more details about the issues are available on request (I
> don't want to put too many details in the email)
>
> Acknowledgements: Red Hat Lightwell Project.
>
> Can CVE IDs please be assigned to these security issues?
>
> --
> Regards,
>
> Huzaifa Sidhpurwala
> Senior Principal Product Security Engineer
> AI security, safety and trustworthiness
>


-- 
Regards,

Huzaifa Sidhpurwala
Senior Principal Product Security Engineer
AI security, safety and trustworthiness

