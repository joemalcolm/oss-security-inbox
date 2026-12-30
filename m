X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/18
Message-ID: <m17bgqo1eu.fsf@gmail.com>
Date: Wed, 30 Dec 2026 14:21:13 -0800
From: Collin Funk <collin.funk1@...il.com>
To: oss-security@...ts.openwall.com
Cc: Sam James <sam@...too.org>,  Özgün Kültekin <ozgun@...efield.co>
Subject: Re: The GNU C Library security advisories update for 2026-12-08
Content-Type: text/plain; charset=utf-8

Donald Buczek <buczek@...gen.mpg.de> writes:

> I hate that nowadays everything assumes you are using a distribution.
> The report mentions several distribution versions but omits the basic
> information: which glibc releases are affected. The major vendors
> coordinate everything among themselves while the embargo is still
> active, yet upstream (glibc) doesn't even publish a release or a
> patch.

I don't really understand the criticism here. If every package were
required to be released whenever a vulnerability was discovered, the
cadence would be unsustainable, especially in current year.

Maybe it would be possible for certain severe vulnerabilities, but then
inevitably someone will be unhappy when they consider something severe
that the project doesn't. Perhaps any time a software security company
thinks it is warranted to register a condescending domain name [1], a
new release should be made? That seems like the most objective measure.

> If you are not using a distribution, you don't get any information
> until the embargo is lifted. And because distributions have already
> fixed the issue, upstream does not seem to feel the need to help those
> who use glibc directly. We are left to dig through repositories and
> cherry-pick the patches ourselves.

There isn't any possible way to contact every person who uses glibc
directly, i.e., not using a distribution, without effectively making the
issue public. That would make any embargo meaningless.

> I don't object to the embargo. I object to what we get when it ends.
> By then, large distributions have fixed packages ready, but those who
> use glibc directly get no clear list of affected releases, no new
> release and no ready-to-apply patch from upstream. The information
> should be complete and useful to everyone, not only to those who can
> wait for their distribution. Free software should not leave small
> organisations and individuals to piece together their own security
> fixes from the repository.

>From the glibc git repository [2]:

    Vulnerable-Commit: c90a2db6e0c4661091a9c5b1454a9beffc611e9e (glibc-2.1.9000-385)
    Fix-Commit: 360590d3b2339f1418e82806c334a3dffc7313e7 (2.45)
    Fix-Commit: dbfe61f146a2360cae7c1a02f1b2df7cdb053269 (2.44-98)
    Fix-Commit: 6570e979ffea228a65f43ac56f01b641d138f882 (2.43-104)
    Fix-Commit: 52413b8eddd0e14bd558a4e20a50639867972717 (2.42-123)
    Fix-Commit: d9087f90b8422f76ce07aec025668fb15b3e519b (2.41-186)
    Fix-Commit: 8042da2f3ff7cfb82138067d524b2cfc0511065e (2.40-276)
    Fix-Commit: 33f8312522b07750cfbab8f1533b71f4e2c61f11 (2.39-341)
    Fix-Commit: 2ac4bf00e0a23f9b4e74b75a7dac076fbc5b1793 (2.38-263)
    Fix-Commit: f4fd9ae87afb6ceecfb8b838687b599f7d630d92 (2.37-232)
    Fix-Commit: 2b751cf94f07df7f2381de0db1c4dbdd9c63bad4 (2.36-304)
    Fix-Commit: 80c48b60b9aa3568ef89118de84386ba75734229 (2.35-440)
    Fix-Commit: be95f7699dce0ad9516d9cabaeee4b68d4e49607 (2.34-566)

The tag to the right of the "Vulnerable-Commit" shows the first affected
version, generally, and you can easily see other affected versions using
'git tag --contains' on the commit hash in the "Fixed-Version".

You can easily get the patch for any of those versions using 'git diff'
with the hash, or from the online repository [3]. I'm not convinced that
this is much more work than downloading a patch attached to the email.

Collin

[1] https://glibchit.com/ for this one, gpg.fail, and so on...
[2] https://forge.sourceware.org/glibc/glibc-mirror/src/commit/fe05cb2c56dc2c2977a11821c38d57773ed5de82/advisories/GLIBC-SA-2026-0033
[3] https://forge.sourceware.org/glibc/glibc-mirror/commit/360590d3b2339f1418e82806c334a3dffc7313e7.patch
