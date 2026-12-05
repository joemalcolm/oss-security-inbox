X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/05/1
Message-ID: <58ce3a42-25a7-4ba2-8461-c1c299ae66da@oracle.com>
Date: Fri, 4 Dec 2026 18:01:27 -0800
From: Alan Coopersmith <alan.coopersmith@...cle.com>
To: oss-security@...ts.openwall.com
Subject: XZ Utils 5.8.5 released with security fixes
Content-Type: text/plain; charset=utf-8

https://github.com/tukaani-project/xz/releases/tag/v5.8.5 and
https://tukaani.org/xz/#_security_issues list the following as
fixed in yesterday's 5.8.5 release:
> GHSA-vhhh-g38j-pr8q: LZMA2 encoder data corruption
> https://github.com/tukaani-project/xz/security/advisories/GHSA-vhhh-g38j-pr8q
> 
> In XZ Utils 5.8.4 and older, the LZMA2 encoder can corrupt data (data recovery
> should usually be possible with a slightly modified decoder). With dictionary
> sizes smaller than 64 KiB, triggering the bug might also result in invalid
> memory reads.
> 
> The bug has been fixed in XZ Utils 5.8.5 and in the Git repository branches
> v5.8, v5.6, v5.4, and v5.2.
> 
> The bug was reported by Vladimir Kukharenko (GenProof).
> 
> 
> GHSA-6237-3fq8-r2hg: x86 filter deadlock and data corruption
> https://github.com/tukaani-project/xz/security/advisories/GHSA-6237-3fq8-r2hg
> 
> In XZ Utils 5.8.4 and older, data corruption or deadlock is possible in the
> x86 BCJ filter when the buffer passed to the filter function exceeds 4 GiB
> and contains appropriate input data. Apps, that use smaller buffers to
> process large files, aren’t affected.
> 
> The bug has been fixed in XZ Utils 5.8.5 and in the Git repository branches
> v5.8, v5.6, v5.4, and v5.2.
> 
> The bug was reported by Vladimir Kukharenko (GenProof).
> 
> 
> GHSA-jvh7-x64f-69mg: Threaded encoder reinitialization bugs
> https://github.com/tukaani-project/xz/security/advisories/GHSA-jvh7-x64f-69mg
> 
> XZ Utils 5.8.4 and older have bugs in lzma_stream_encoder_mt:
> 
>   - Reinitialization with different lzma_mt.block_size can result in a buffer
>     overflow.
> 
>   - If the encoder is reinitialized in some other situation than after
>     lzma_code has returned LZMA_STREAM_END, the reinitialized encoder can
>     corrupt data, deadlock, or show wrong progress indicator information.
> 
> The bugs have been fixed in XZ Utils 5.8.5 and in the Git repository branches
> v5.8, v5.6, v5.4, and v5.2.
> 
> The bugs were reported by Mar.


