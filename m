X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/1
Message-ID: <20261230232430.IRHtcTdF@steffen%sdaoden.eu>
Date: Thu, 31 Dec 2026 00:24:30 +0100
From: Steffen Nurpmeso <steffen@...oden.eu>
To: oss-security@...ts.openwall.com
Subject: Re: The GNU C Library security advisories update for 2026-12-08
Content-Type: text/plain; charset=utf-8

Collin Funk wrote in
 <m17bgqo1eu.fsf@...il.com>:
 |Donald Buczek <buczek@...gen.mpg.de> writes:
 |> I hate that nowadays everything assumes you are using a distribution.
 |> The report mentions several distribution versions but omits the basic
 |> information: which glibc releases are affected. The major vendors
 |> coordinate everything among themselves while the embargo is still
 |> active, yet upstream (glibc) doesn't even publish a release or a
 |> patch.
 |
 |I don't really understand the criticism here. If every package were
 |required to be released whenever a vulnerability was discovered, the
 |cadence would be unsustainable, especially in current year.
 ...
 |You can easily get the patch for any of those versions using 'git diff'
 |with the hash, or from the online repository [3]. I'm not convinced that
 |this is much more work than downloading a patch attached to the email.

I do

  : ${version?'Need $version'}

  curl -L -o .glibc-$version.patch \
          'https://sourceware.org/git/?p=glibc.git;a=commitdiff_plain;hp=refs/tags/glibc-'$version';h=refs/heads/release/'$version'/master'

plus

    patch -p1 -d $SRC/$name-${version:0:4} -i $SRC/$name-$version.patch

(that actually is part of the distribution's Pkgfile).

  ...

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
