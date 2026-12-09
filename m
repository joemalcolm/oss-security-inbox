X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/4
Message-ID: <179681007199.2121765.11736286307888599132@notcve.org>
Date: Wed, 09 Dec 2026 10:54:31 +0100
From: advisories@...cve.org
To: oss-security@...ts.openwall.com
Subject: [NotCVE-2026-0020] mwguerra FileManager FileStreamController Storage Mode Missing Authorization Allows Bypass of view and download Permissions
Content-Type: text/plain; charset=utf-8

----------------------------------------------------------------------------
NotCVE Advisory — NotCVE-2026-0020
----------------------------------------------------------------------------

[-] Summary:
Missing per-file authorization in mwguerra/filemanager, an open-source
file manager package for Laravel and Filament, allows an authenticated
user who holds only the general view_any ability to read any file under
the storage-mode root through the package's signed stream and download
routes. CVSS:3.1 6.5 (AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N).

[-] Affected:
mwguerra/filemanager 0.1.4 through 2.1.1 (latest release) and the main
branch, when used in storage mode with per-file view or download rules.
No fixed version is verified.

[-] Technical Description:
FileStreamController::serveFile() checks the URL signature and that a
session exists, then calls checkAuthorization(). That method evaluates
the per-item ability (canView) only for database-mode requests that carry
an identifier; every other request, including all storage-mode requests,
is decided by canViewAny() alone. The policy abilities that take an item,
view and download, are never consulted for the requested path.

An application that restricts individual files through the package's
permissions or a custom policy therefore has those rules bypassed on the
streaming path: a user allowed to browse can open or download any listed
file. Only read access is affected. With the shipped defaults, where
every authenticated user may view every file, nothing further is granted.

Weaknesses:
CWE-639: Authorization Bypass Through User-Controlled Key
CWE-862: Missing Authorization
CAPEC-1: Accessing Functionality Not Properly Constrained by ACLs

[-] Credit:
Discovered by jose matheus catoia vieira (https://github.com/voidheart33).

[-] Full Details and Updates:
https://notcve.org/notcve/NotCVE-2026-0020

[-] Main References:
https://github.com/mwguerra/filemanager
https://github.com/mwguerra/filemanager/blob/v2.1.1/src/Http/Controllers/FileStreamController.php
https://github.com/mwguerra/filemanager/issues/5

[-] About NotCVE:
NotCVE (https://notcve.org) assigns public, timestamped NotCVE IDs to
vulnerabilities not acknowledged by vendors. Vendor will not assign a CVE?
Request a NotCVE: https://notcve.org/form/ · Contributors:
https://notcve.org/hall/
