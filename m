X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/3
Message-ID: <cb69cc64-b2e6-400d-9cf5-a246ab9db727@oracle.com>
Date: Wed, 30 Dec 2026 20:33:15 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: lz4 1.12.0 released with security fixes
Content-Type: text/plain; charset=utf-8

https://github.com/lz4/lz4/releases/tag/v1.12.0 states:
> LZ4 v1.12.0 is a major effort that integrates 300+ commits in just 6
> weeks (since the previous release, v1.11.1). Like the rest of the
> industry, LZ4 has faced a deluge of AI-generated requests and
> contributions of varying quality, costing substantial review time and
> maintainer attention.
> 
> This level of effort is a one-off reaction to the changing landscape —
> let's be clear that it is not sustainable in the long term. In the short
> term, however, it has resulted in substantial updates on multiple
> fronts, the most important of which are detailed below:
> 
>  * Major speed, latency, and memory improvements to both the lz4 CLI and
>    liblz4,
>  * Freestanding frame decoding,
>  * Hardened CLI file handling,
>  * Many bug fixes and defensive updates (notably reducing the number of
>    UBs), some of which are being considered for a CVE.
> 
>
> Upgrading is highly recommended, considering that Security Advisories
> are going to be published for versions <= v1.11.1 in the coming weeks.
> These candidate CVEs impact niche use cases and environments, but we
> still want them fixed in distributions.
> 
> liblz4 remains binary compatible with previous v1.x releases.
> 
> Note for static-linking in-place decompression users:
> 
> LZ4_DECOMPRESS_INPLACE_MARGIN() was too small since v1.11.0 due to 
> 64-byte wild copies (+32 -> +65). Applications using in-place
> decompression should be recompiled with v1.12.0 headers.

-- 
	-Alan Coopersmith-                 alan.coopersmith@...cle.com
          Oracle Solaris Engineering - https://blogs.oracle.com/solaris

