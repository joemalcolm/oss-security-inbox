X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/15
Message-ID: <CAHCzpv5VwN==Ckn7QngADBE1qxBaZHeJWCHBApqeUhP4QQ3x0g@mail.gmail.com>
Date: Wed, 30 Dec 2026 08:53:45 -0800
From: Jonathan Corners <jonathan.corners@...ell.ai>
To: oss-security@...ts.openwall.com
Subject: rustypaste <= 0.18.1: incomplete fix for CVE-2026-90774 and sibling path traversal (fixed in v0.18.2, vciy-2026-0001)
Content-Type: text/plain; charset=utf-8

Advisory ID: vciy-2026-0001
Canonical URL:
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0001&source=gmail&ust=1798734237289000&sa=E
Technical analysis:
https://www.google.com/url?q=https://vciy.com/articles/sibling-handlers-incomplete-cve-fixes&source=gmail&ust=1798734237289000&sa=E
Related CVE: CVE-2026-90774 (
https://www.google.com/url?q=https://vciy.com/cve/CVE-2026-90774&source=gmail&ust=1798734237289000&sa=E
)
Upstream project:
https://www.google.com/url?q=https://github.com/orhun/rustypaste&source=gmail&ust=1798734237289000&sa=E
Affected versions: rustypaste <= 0.18.1
Fixed version: rustypaste 0.18.2 (commit
e752139494ac6a840d5c19488f7afd9a2fa28f60)
Weakness class: CWE-22 (Path Traversal)

Summary
=======
Commit ac05d552596af4a8429d80f30d11f67117ce02c8 (released in rustypaste
v0.18.1 to address CVE-2026-90774) updated Paste::store_file to re-derive
file_name from path.file_name() after calling util::safe_path_join.

Source verification of v0.18.1 identified two residual path-containment
defects fixed upstream in v0.18.2:

1. Reflexive Path::starts_with in util::safe_path_join
(src/util.rs:193-199):
Rust's std::path::Path::starts_with is reflexive:
cleaned_base.starts_with(&cleaned_base) returns true. When user input
normalizes to cleaned_base itself (such as "." or "a/.."), safe_path_join
returned cleaned_base rather than rejecting it.

2. Unpatched sibling Paste::store_url (src/paste.rs:381-389):
Unlike Paste::store_file, store_url did not re-bind file_name from
path.file_name() after safe_path_join. When an expiry timestamp was
supplied, path.set_file_name(format!("{file_name}.{timestamp}")) replaced
the final directory component of url_upload_path (<upload_path>/url) and
wrote into the parent <upload_path> directory.

Standalone Rust Reproduction (rustc --edition 2021)
===================================================
use std::path::Path;

fn main() {
let url_base = Path::new("/srv/uploads/url");
let joined = Path::new("/srv/uploads/url"); // normalized "." or "a/.."
assert!(joined.starts_with(url_base)); // v0.18.1 passes reflexive match

let mut escaped = joined.to_path_buf();
escaped.set_file_name(".1795240000");
assert_eq!(escaped, Path::new("/srv/uploads/.1795240000"));
}

Remediation
===========
Upgrade to rustypaste >= 0.18.2:
https://www.google.com/url?q=https://github.com/orhun/rustypaste/releases/tag/v0.18.2&source=gmail&ust=1798734237289000&sa=E
https://www.google.com/url?q=https://github.com/orhun/rustypaste/commit/e752139494ac6a840d5c19488f7afd9a2fa28f60&source=gmail&ust=1798734237289000&sa=E

Credit
======
Discovered and reported by Jonathan Corners, Voxell, Inc.
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0001&source=gmail&ust=1798734237289000&sa=E

