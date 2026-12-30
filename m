X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/14
Message-ID: <CAHCzpv64RNWPE6V9qPvXGt+rQcG--iBSM1w5WTFUVe9XztRZVQ@mail.gmail.com>
Date: Wed, 30 Dec 2026 08:53:42 -0800
From: Jonathan Corners <jonathan.corners@...ell.ai>
To: oss-security@...ts.openwall.com
Subject: Nightingale <= v9.3.0: unauthenticated OpenSearch proxy routes and dashboard annotations (vciy-2026-0004)
Content-Type: text/plain; charset=utf-8

Advisory ID: vciy-2026-0004
Canonical URL:
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0004&source=gmail&ust=1798734238248000&sa=E
Related CVE: CVE-2026-58167 (
https://www.google.com/url?q=https://vciy.com/cve/CVE-2026-58167&source=gmail&ust=1798734238248000&sa=E
)
Upstream project:
https://www.google.com/url?q=https://github.com/ccfos/nightingale&source=gmail&ust=1798734238248000&sa=E
Affected versions: Nightingale <= v9.3.0
Upstream fix: PR #3506 (commit 75888945e8e5fca199adbabd6b28680daa38a457)
for OpenSearch proxy routes; GET /api/n9e/dashboard-annotations
remains unauthenticated on main.
Weakness class: CWE-306 (Missing Authentication for Critical Function)

Summary
=======
In ccfos/nightingale through v9.3.0 (center/router/router.go, following
commit 8b57bf05195df88e1d718d362520e3748ddbc883), Prometheus and
Elasticsearch datasource proxy routes are gated inside the
`if rt.Center.AnonymousAccess.PromQuerier` conditional block so that when
AnonymousAccess.PromQuerier is false (the default), every route requires
rt.auth() and rt.user() middleware.

Verification alongside CVE-2026-58167 identified routes registered outside
that conditional block without authentication middleware:

1. Unauthenticated OpenSearch proxy endpoints in v9.3.0
(center/router/router.go:369-371):
POST /api/n9e/os-indices (rt.QueryOSIndices), POST /api/n9e/os-variable
(rt.QueryOSVariable), and POST /api/n9e/os-fields (rt.QueryOSFields) were
registered on the base /api/n9e group outside the conditional block,
invoking dscache.DsCache.Get(f.Cate, f.DatasourceId) -> plug.OSIndices /
plug.OSVariable / plug.OSFields against configured OpenSearch clusters
without authentication. Upstream merged PR #3506 (commit 75888945e8e5)
on 2026-11-24 gating all three OpenSearch proxy routes.

2. Unauthenticated GET /api/n9e/dashboard-annotations
(center/router/router.go:535 on main):
Registered without rt.auth() and rt.user(), whereas its sibling POST,
PUT, and DELETE handlers require rt.auth(), rt.user(), and dashboard
permissions.

Remediation
===========
Apply upstream commit 75888945e8e5fca199adbabd6b28680daa38a457 (PR #3506)
and add rt.auth(), rt.user() to GET /api/n9e/dashboard-annotations in
center/router/router.go, or restrict unauthenticated ingress access to
/api/n9e/.

Timeline
========
2026-10-22: Reported privately via GitHub PVR (GHSA-vhwq-q4p4-5wjf).
2026-11-12: 21-day triage follow-up posted on GHSA-vhwq-q4p4-5wjf.
2026-11-22: 31-day coordinated embargo ceiling reached.
2026-11-24: Upstream merged PR #3506 (commit 75888945e8e5) gating OpenSearch
proxy routes.
2026-11-26: Public advisory published at
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0004&source=gmail&ust=1798734238248000&sa=E
.

Credit
======
Jonathan Corners (@JCorners68), Voxell, Inc. (
https://www.google.com/url?q=https://vciy.com&source=gmail&ust=1798734238248000&sa=E
)

