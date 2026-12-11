X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/1
Message-ID: <cb3b86d8-909e-41d8-9b10-bf1a5a2fa928@oracle.com>
Date: Thu, 10 Dec 2026 17:37:18 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: Unpatched vulnerabilities in orjson
Content-Type: text/plain; charset=utf-8

https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/
discloses vulnerabilities found by Trail of Bits & OpenAI in the open source
orjson Python module from https://github.com/ijl/orjson and their unsuccessful
attempts to work with the maintainer to fix them.

It states:
> Unpatched vulnerabilities in orjson, a Python library for working with
> JSON, can allow arbitrary code execution when serializing untrusted
> data and allow attackers to alter what an application reads when
> parsing untrusted JSON. Trail of Bits and OpenAI independently found
> vulnerabilities in the library, and both teams demonstrated code
> execution in their tests. We consider these vulnerabilities to be a
> severe risk, as about 3,000 packages depend on orjson directly and
> 17,000 depend on it indirectly; the library is downloaded around eight
> million times per day.
> 
> There is no patched upstream release of orjson. Despite repeated
> outreach attempts, the maintainer did not acknowledge or fix these
> vulnerabilities. Starting on August 6, 2026, Trail of Bits reached out
> to the maintainer twice, and OpenAI and CERT also tried to make
> contact. Seth Larson from the Python Software Foundation received only
> a single reply from the maintainer, and followed up several
> times. Meanwhile, the maintainer shipped two new orjson releases
> without fixing the reported issues.
> 
> If you use orjson, migrate to the Python standard library’s json
> module or to pydantic_core if they meet your performance and API
> needs. If you can’t switch right away, use meteorjson, our temporary
> fork, while you plan a longer-term migration.
> 
> Affected versions include the latest orjson 3.13.0 version, the entire
> 3.12.x and 3.11.x series, and releases going back at least to orjson
> 3.10.6 (released in July 2024). Older versions may also be affected,
> so do not downgrade as a workaround.
