X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/04/4
Message-ID: <010601a24173a954-60546dc3-3278-47e0-92b3-c757ae4db2d8-000000@ap-northeast-1.amazonses.com>
Date: Fri, 4 Dec 2026 14:27:08 +0000
From: security@...drelic.org
To: oss-security@...ts.openwall.com
Subject: Vast.ai: 276-entry assessment, 17 Critical returned as P4 or Duplicate, no fix confirmed on day 46
Content-Type: text/plain; charset=utf-8

An external assessment of Vast.ai's open source release chain and its tenant
isolation was submitted on 2026-10-19: 276 catalogued entries, 111 independent
root causes, 17 rated Critical.

The open source surface matters here because it is what users install: packages on
npm and PyPI that carry the vendor's own tool names, and container images pulled
from public registries by the template catalogue. We found third-party packages
claiming names that correspond to the vendor's CLI and tooling, one of which
instructs users to supply their real platform API key, with further matching names
left unregistered. We found no build provenance across the vendor's published
artefacts: no PEP 740 attestations, no signed images, no digest pinning on
catalogue-referenced images.

Vast.ai's Vulnerability Disclosure Policy commits to initial triage and severity
rating within five business days. That milestone fell on 2026-10-26.

The first per-entry disposition arrived on 2026-11-20, covering the 17 Critical
entries. All 17 were assigned to P4 or to Duplicate. None was validated at
Critical. We contested 14 of the 17 with entry-by-entry factual questions on
2026-11-21. That letter has not been answered.

On 2026-12-01 Vast.ai replied that the assessments "remain unchanged", that it
"has not agreed to the proposed review or disclosure deadlines", and that monetary
rewards are "discretionary and are not guaranteed". No date has been given for the
remaining 259 entries.

As of publication, day 46, no fix has been confirmed to the reporter for any entry.

The record contains the submission dates, the entry counts, the severity
distribution, the per-entry dispositions as issued, the remediation status as known
to us, and the full correspondence (16 messages, redacted):

    https://disclosure.voidrelic.org/vast

Repository, with SHA-256 of every artefact:

    https://github.com/voidrelic-security/voidrelic.org/tree/main/vast

The record contains no customer data, no credentials, no exploitation steps, no
reproduction detail, and no description of any finding's location or mechanism.
Entry-level technical detail is scheduled for 2027-01-17, the ninetieth day after
submission, which is the window the vendor's own policy provides.

voidrelic research
security@...drelic.org
