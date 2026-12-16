X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/10
Message-ID: <CABdrxGDc2ck=-j5hfmj_eWYntqhpJ1r8NxZ58Whaf0_PBs72cQ@mail.gmail.com>
Date: Wed, 16 Dec 2026 13:45:18 -0800
From: CJ Cullen <cjcullen@...gle.com>
To: oss-security@...ts.openwall.com
Subject: [kubernetes] CVE-2026-153332: @kubernetes/client-node legacy gcp and azure auth providers bypass ExecCredentialPluginPolicy
Content-Type: text/plain; charset=utf-8

Hello Kubernetes Community,

A security issue was discovered in @kubernetes/client-node 2.0.2 where
the legacy gcp and azure kubeconfig auth providers bypass the opt-in
ExecCredentialPluginPolicy (DenyAll or Allowlist). Kubeconfigs are
normally trusted executable input, and default configurations
(AllowAll) are unaffected.

This issue has been rated Medium
(CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:H/I:H/A:H, 6.7), assuming a
low-privileged user permitted to supply a local kubeconfig to an
application using a restrictive policy, and assigned CVE-2026-153332.
CVSS calculator:
https://www.first.org/cvss/calculator/3.1#CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:H/I:H/A:H

Am I vulnerable?

Kubernetes clusters and control-plane components are not affected. You
are affected only if an application uses @kubernetes/client-node
2.0.2, enables DenyAll or Allowlist, and authenticates with untrusted
kubeconfigs.

Check your version with: npm ls @kubernetes/client-node

Affected Versions

- @kubernetes/client-node 2.0.2

How do I mitigate this vulnerability?

Upgrade to @kubernetes/client-node 2.0.3 or later. Prior to upgrading,
reject or strip any user where user.authProvider?.name is gcp or azure
after loading or merging kubeconfigs (for example, via
KubeConfig.getUsers()). ExecCredentialPluginPolicy only restricts
local process execution and is not a sandbox.

Fixed Versions

- @kubernetes/client-node 2.0.3

Fix impact: 2.0.3 removes the deprecated gcp and azure auth providers
(including static access-token support). Matching entries are now
silently ignored instead of raising an error. Migrate those
kubeconfigs to exec credential plugins (gke-gcloud-auth-plugin for GKE
or kubelogin for AKS).

Detection

Inspect loaded kubeconfigs for gcp or azure auth-provider entries with
unexpected cmd-path or cmd-args fields, and check process logs for
unexpected child processes from your Node.js process. If you find
evidence of exploitation, please contact security@...ernetes.io.

Additional Details

- GitHub Security Advisory:
https://github.com/kubernetes-client/javascript/security/advisories/GHSA-mj42-55pj-7cvp
- Release 2.0.3:
https://github.com/kubernetes-client/javascript/releases/tag/2.0.3
- Tracking issue: https://github.com/kubernetes/kubernetes/issues/145015

Acknowledgements

This vulnerability was reported by Zachariah Mithani (AploSec). The
issue was fixed and coordinated by Brendan Burns and Colin Ihrig.

Thank You,

CJ Cullen on behalf of the Kubernetes Security Response Committee
