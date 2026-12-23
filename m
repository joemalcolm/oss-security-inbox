X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/24/3
Message-ID: <1642f067-d849-4034-a6f7-0a4fd07d42f8@cpansec.org>
Date: Wed, 23 Dec 2026 19:20:42 +0000
From: Robert Rothenberg <rrwo@...nsec.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-158426: Dist::AutomationPolicy versions before 0.2.3 for Perl allow a policy file to set the path it is saved to via a filename key in from_json
Content-Type: text/plain; charset=utf-8


========================================================================
CVE-2026-158426                                      CPAN Security Group
========================================================================

         CVE ID:  CVE-2026-158426

   Distribution:  Dist-AutomationPolicy
       Versions:  before 0.2.3
       MetaCPAN:  https://metacpan.org/dist/Dist-AutomationPolicy
       VCS Repo: https://github.com/robrwo/perl-Dist-AutomationPolicy


Dist::AutomationPolicy versions before 0.2.3 for Perl allow a policy
file to set the path it is saved to via a filename key in from_json

Description
-----------
Dist::AutomationPolicy versions before 0.2.3 for Perl allow a policy
file to set the path it is saved to via a filename key in from_json.

Dist::AutomationPolicy generates and parses distribution automation
policies.

The whole validated document is passed to the constructor, and the
schema allows keys that are not part of the policy format. A filename
key therefore sets the filename attribute, the path relative to the
project root where the policy is saved. That path can lead outside the
project root.

A program that reads a policy from an untrusted source and saves it to
the path in the filename attribute creates or overwrites a file at a
location the policy's author chose.

Problem types
-------------
- CWE-915 Improperly Controlled Modification of Dynamically-Determined
   Object Attributes

Solutions
---------
Upgrade to Dist-AutomationPolicy v0.2.3 or later.

References
----------
https://github.com/robrwo/perl-Dist-AutomationPolicy/commit/5edcadd342777495013d7e6b2408c25b04a85d80.patch
https://metacpan.org/release/RRWO/Dist-AutomationPolicy-v0.2.3/changes

