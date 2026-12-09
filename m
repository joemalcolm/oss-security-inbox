X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/9
Message-ID: <179682962198.2502003.3030485816012173546@notcve.org>
Date: Wed, 09 Dec 2026 16:20:21 +0100
From: advisories@...cve.org
To: oss-security@...ts.openwall.com
Subject: [NotCVE-2026-0021] Freshermeat Release Tracking Worker SSRF Allows Authenticated Users to Reach Internal Hosts and Capture GitHub Credentials
Content-Type: text/plain; charset=utf-8

----------------------------------------------------------------------------
NotCVE Advisory — NotCVE-2026-0021
----------------------------------------------------------------------------

[-] Summary:
Server-side request forgery in the release-tracking worker of Freshermeat,
an open-source software directory and release tracker by Cédric Bonhomme,
allows an authenticated user to make the server send HTTP GET requests to
destinations they choose. When GitHub credentials are configured, they are
sent to that destination. CVSS:3.1 5.0 (AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:N/A:N).

[-] Affected:
Freshermeat 0.6 through 0.8.1 (latest release) and the master branch.
Release tracking must be running (flask fetch_releases). No fixed version
is verified.

[-] Technical Description:
Each project has a free-text automatic_release_tracking value. The
fetch_releases command takes everything after the first colon of that
value and passes it to requests.get() in fetch_release.py. Scheme, host
and address are never checked. Any active account can store the value,
through the project edit form or through POST /api/v2/projects/, which
builds the project from the raw JSON body.

The worker therefore requests any address from the server's network
position, including loopback and internal services. On the github: path
it also attaches the instance's GitHub client credentials or token, which
reach the host named in the stored value. Response bodies are not returned
to the attacker; only release-shaped JSON is parsed and stored.

Weaknesses:
CWE-918: Server-Side Request Forgery (SSRF)
CWE-915: Improperly Controlled Modification of Dynamically-Determined
Object Attributes

[-] Credit:
Discovered by jose matheus catoia vieira (https://github.com/voidheart33).

[-] Full Details and Updates:
https://notcve.org/notcve/NotCVE-2026-0021

[-] Main References:
https://github.com/cedricbonhomme/freshermeat
https://github.com/cedricbonhomme/freshermeat/blob/v0.8.1/freshermeat/workers/fetch_release.py
https://github.com/cedricbonhomme/freshermeat/blob/v0.8.1/freshermeat/web/views/api/v2/project.py

[-] About NotCVE:
NotCVE (https://notcve.org) assigns public, timestamped NotCVE IDs to
vulnerabilities not acknowledged by vendors. Vendor will not assign a CVE?
Request a NotCVE: https://notcve.org/form/ · Contributors:
https://notcve.org/hall/
