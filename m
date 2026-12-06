X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/06/2
Message-ID: <axV74hSJgmuEwF39@mertle>
Date: Sun, 6 Dec 2026 10:14:42 -0500
From: Michael Orlitzky <michael@...itzky.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-145738: composer-patches vulnerable tmpdir handling
Content-Type: text/plain; charset=utf-8

Anyone using PHP's composer with the patches plugin[0] should check on
this one. Predictable subdirectories of the system temporary directory
(e.g. /tmp) are being used unsafely in two ways:

1. As a temporary download location for remote patches in transit. A
   bad guy can replace the patch in-flight while its sha256 is being
   computed. It's a race condition, but hash() is slow.

2. As a fallback patch (file) cache when the composer cache is
   disabled or unusable. This can happen if --no-cache is used,
   or in my case if you sudo to a user with no home directory
   before running composer.

There's a github issue open for the first one[1]: under normal
circumstances two composer users on the same machine will notice the
problem when the second user can't download his patches to the first
user's directory (because they're the same directory).

As a workaround, I'd recommend a wrapper script that uses `mktemp -d`
and then overrides PHP's temporary directory

  php -d sys_temp_dir=$(mktemp -d) /path/to/composer ...

for the duration of the composer command. This defeats the purpose of
the local cache, but at least it's safe. And if you download your
patches (as opposed to listing a URL), it's not a big deal.


[0] https://packagist.org/packages/cweagans/composer-patches
[1] https://github.com/cweagans/composer-patches/issues/654
