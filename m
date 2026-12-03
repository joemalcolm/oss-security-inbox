X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/4
Message-ID: <axE-syni32qnk22n@donburi.himad.notcom.org>
Date: Thu, 3 Dec 2026 12:13:07 +0200
From: Valtteri Vuorikoski <vuori@...com.org>
To: oss-security@...ts.openwall.com
Subject: Roundcube webmail: multiple vulnerabilities prior to 1.6.22 / 1.7.7
Content-Type: text/plain; charset=utf-8

Roundcube, a webmail frontend, released versions 1.6.22 (LTS) and 1.7.7
with fixes to numerous XSS, injection and other vulnerabilities
on Nov 23.

>From the announcement <https://roundcube.net/news/2026/11/23/security-updates-1.6.22-and-1.7.7>:

  * Fix (again) HTTP request injection via the spellcheck ATD backend, reported
  by Ankesh Singh.

  * Fix CSS-scoping bypass via html comments in inline style.

  * Fix remote content blocking bypass via CSS comments in SVG FuncIRI
  attributes, reported by kleju13.

  * Fix CSS-scoping bypass via a direct access to CSS proxy and multiple style
  links, reported by Wahab “NeoX” Khadir.

  * Fix response disclosure in the CSS proxy using leading whitespace/BOM,
  reported by Mohamed Elgzouli.

  * Fix namespace-prefixed attribute bypass of the washtml attribute allowlist
  (PHP < 8.4), reported by nakko.

  * Fix (again) bug where insecure attachment content (PDF/PostScript/SVG) was
  passed to ImageMagick, reported by korosuke587.

  * Fix sieve script injection via a comparator name, reported by Lee.

  * Fix DoS via uncapped MAPI multi-value loop in rcube_tnef_decoder, reported
  by Sourabh Singh.

  * Fix XML injection in XIMSS driver of the password plugin, reported by
  Mohammed Fathy (Robusta Technology Group).

  * Fix falling back to insecure IMAP/SMTP/Managesieve connection when TLS is
  configured but no capability reported, reported by Dickson Wu (SEAL & CertiK).

  * Fix Sieve script injection via the body/address/envelope part fields,
  reported by Shu Jie.

No CVEs or other indicators were provided. Additionally the announcement
notes that the 1.6 (LTS) branch will end support after this release due
to the effort of backporting patches. Only the 1.7 branch will be supported
going forward.

 -valtteri
