X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/50
Message-ID: <2b846114-4c91-4dbc-8d09-cccc5a061299@vanrees.org>
Date: Wed, 16 Dec 2026 00:09:09 +0100
From: Maurits van Rees <maurits@...rees.org>
To: oss-security@...ts.openwall.com
Subject: Plone Security Hotfix 20261215: anonymous delete and rename, sandbox escape and more
Content-Type: text/plain; charset=utf-8

This is a copy of the official announcement here:
https://plone.org/security/announcements/plone-security-advisory-20261215

On behalf of the Plone/Zope Security Team: today we release fixes for 
two critical and nine less severe vulnerabilities in Plone, as announced 
in the pre-announcement last week (on plone.org: 
https://plone.org/security/announcements/pre-announcement-plone-security-fix-20261215, 
and in the forum: 
https://community.plone.org/t/pre-announcement-plone-hotfix-20261215/23365).

All supported Plone versions are affected: 6.0, 6.1 and 6.2. Older 
versions are affected as well, back to at least Plone 4.3.

Please update now. Details are public from today, and an attacker needs 
no account to use this.


WHAT IS THE PROBLEM?

- Products.CMFPlone: a missing authorization check lets an anonymous 
visitor delete or rename objects that are not regular Plone content. 
This includes portal tools, objects in the Zope root, and even a whole 
Plone site. Regular content stays protected by its normal permissions.

- Products.CMFEditions: some internal methods of the portal_modifier and 
portal_purgepolicy tools could be called by anonymous visitors. An 
attacker could add a broken object to portal_modifier, after which 
nobody can create or edit versioned content until an administrator 
cleans it up.

- Products.CMFPlone: a query injection lets users see catalog results 
they should not have access to.

- Products.CMFDiffTool: anonymous visitors can register any attribute 
name as a diff field in portal_diff. Restricted code, for example a 
theme parameter expression from a Site Administrator, can then escape 
the sandbox.

- Fixed only in new package versions, not in the hotfix: an existing 
content tile that runs any view, a revert to an old version in 
Products.CMFEditions that restores old local roles and ownership, 
server-side request forgery in the RSS tile, the RSS portlet and the 
iCalendar import, cross-site scripting through a POST to a tile, and two 
ways in plone.protect and AccessControl to make methods callable through 
the web by accident.

Thanks to Rongen Wang (@CtrlcvsNya) and Haobo Huang of NitroHex Security 
LLC for reporting the Products.CMFPlone delete and rename issue and the 
Products.CMFDiffTool issue, and to Rafael Oliveira of the Tribunal 
Regional do Trabalho da 3ª Região (Brazil) for reporting the 
Products.CMFEditions issue. Thanks to GitHub user jladage for reporting 
the tile issues, and to GitHub user baeseungwon1010 for reporting the 
RSS tile, RSS portlet and iCalendar import issues. Thanks to the 
Anthropic OSS Scanner for reporting the catalog issue, and Eye Security 
for reporting problems with tiles.

Thanks also to Mauro Amico, David Glick, and Maurits van Rees for the 
fixes and the hotfix, and to Peter Mathis, Jean-Paul Ladage, Jens 
Vagelpohl, Michael Howitz, Mauro, David, and Maurits for reviewing them.


SECURITY ADVISORIES

- Products.CMFPlone: missing authorization check allows unauthenticated 
users to delete or rename objects (critical)
https://github.com/plone/Products.CMFPlone/security/advisories/GHSA-h88x-9c9j-f6mv

- Products.CMFEditions: unauthenticated access to internal methods of 
portal_modifier and portal_purgepolicy (high)
https://github.com/plone/Products.CMFEditions/security/advisories/GHSA-qxgj-7v34-qg7f

- Products.CMFPlone: query injection gives users unauthorized access to 
view catalog results (high)
https://github.com/plone/Products.CMFPlone/security/advisories/GHSA-r838-823j-rv6g

- Products.CMFDiffTool: missing permission check on 
portal_diff.setDiffField allows restricted code to escape the sandbox 
(critical)
https://github.com/plone/Products.CMFDiffTool/security/advisories/GHSA-6647-rh6j-733p

- plone.app.standardtiles: existing content tile runs any view without a 
permission check (high)
https://github.com/plone/plone.app.standardtiles/security/advisories/GHSA-2gvg-jqv7-g5mv

- plone.app.standardtiles: SSRF and local file read in the RSS tile (medium)
https://github.com/plone/plone.app.standardtiles/security/advisories/GHSA-8x46-rr9h-5gjg

- plone.tiles: XSS, because ignore_querystring is skipped for POST 
requests (medium)
https://github.com/plone/plone.tiles/security/advisories/GHSA-ggcf-95px-7hvj

- plone.app.portlets: RSS portlet SSRF through DNS, unlimited chunked 
downloads, and javascript links (medium)
https://github.com/plone/plone.app.portlets/security/advisories/GHSA-67v2-ch7v-w3cv

- plone.app.event: iCalendar import SSRF through DNS, and unlimited 
chunked downloads (medium)
https://github.com/plone/plone.app.event/security/advisories/GHSA-p245-989w-w42r

- plone.protect: protect decorator makes methods publishable against the 
author's intent (medium)
https://github.com/plone/plone.protect/security/advisories/GHSA-qrqw-h5qq-v6p5

- AccessControl: postonly and requestmethod make methods publishable 
against the author's intent (medium)
https://github.com/zopefoundation/AccessControl/security/advisories/GHSA-83vx-94mh-gvjq

CVE numbers have been requested and will be added to the advisories when 
they are assigned.


HOW TO FIX THIS

You have three options:

- Plone 6.0, 6.1 and 6.2: update the package versions listed below. This 
is the recommended way.

- Any Plone version from 4.3 to 6.2: install the hotfix package 
Products.PloneHotfix20261215 1.0 
(https://pypi.org/project/Products.PloneHotfix20261215/). You may need 
to spell this as products-plonehotfix20261215 if you have an old 
setuptools/buildout/pip version.

- Plone 5.1 and earlier, the simplest way: download the hotfix package 
from PyPI, unpack it, and copy the PloneHotfix20261215 directory into 
the products directory of your Zope instance. You don't need to run 
buildout for this.

Restart all Zope instances afterwards.

Since the main fix is in Products.CMFPlone, we will also release Plone 
6.2.4, 6.1.7 and 6.0.17 on dist.plone.org (http://dist.plone.org/) 
shortly after the hotfix is out. These are full releases that include 
bug fixes too, not security-only releases.
They are out now, and  Érico Andrei has published the Docker images for 
them.

Warning: Products.CMFPlone 6.2.4 comes with some already planned updated 
dependencies, and requires Python 3.11+.


PACKAGE VERSIONS

The simplest way is to use the new Plone release for your series: 6.2.4, 
6.1.7 or 6.0.17. If you pin package versions yourself, use the versions 
below. These are in Buildout notation. If you use a pip constraints 
file, use a double equals sign, for example Products.CMFPlone==6.2.X.

Plone 6.2

- Products.CMFPlone = 6.2.4
- Products.CMFEditions = 5.0.4
- Products.CMFDiffTool = 5.0.2
- plone.app.standardtiles = 4.0.1
- plone.tiles = 4.0.2
- plone.app.portlets = 7.0.3
- plone.app.event = 6.0.2
- plone.protect = 6.0.2
- AccessControl = 7.9

Plone 6.1

- Products.CMFPlone = 6.1.7
- Products.CMFEditions = 4.0.8
- Products.CMFDiffTool = 4.0.6
- plone.app.standardtiles = 3.2.4
- plone.tiles = 3.0.4
- plone.app.portlets = 6.0.5
- plone.app.event = 5.2.5
- plone.protect = 5.0.6
- AccessControl = 7.9 (only on Python 3.11 and higher)

Plone 6.0

- Products.CMFPlone = 6.0.17
- Products.CMFEditions = 4.0.8
- Products.CMFDiffTool = 4.0.6
- plone.app.standardtiles = 3.2.4
- plone.tiles = 3.0.4
- plone.app.portlets = 5.0.9
- plone.app.event = 5.2.5
- plone.protect = 5.0.6
- AccessControl = 7.9 (only on Python 3.11 and higher)


HOTFIX

The hotfix Products.PloneHotfix20261215 works on Plone 4.3, 5.0, 5.1, 
5.2, 6.0, 6.1 and 6.2, on Python 2.7 and Python 3. See its page on PyPI 
for installation instructions.

When you use the fixed versions of all the packages above, you do not 
need the hotfix, but it does no harm either.

For Plone 6.0, 6.1 and 6.2:

- The fastest fix is to add the hotfix. Just one extra package, and it 
fixes the most serious problems.
- The best fix is to update the individual packages, so you have all the 
fixes. Then the hotfix is not needed, though it does no harm if you have.

All Docker images for 6.0.17, 6.1.7, and 6.2.4 are now finished, so you 
can use them as well. They have the full new releases, so the security 
fixes plus additional bug fixes and small improvements. They don't have 
the hotfix and don't need it.

Plone 5.2 and older have been out of security support for several years. 
For this fix we made an exception, because of the severity. If you still 
use such a version, your site likely has other known vulnerabilities, 
and you should upgrade to Plone 6 soon.


CHECK WHETHER YOUR SITE WAS ATTACKED

- Deleted or renamed objects: check that your Plone sites, their tools 
and other objects in the Zope root are still there. If something is 
missing or renamed and you did not do it, restore it from a backup and 
treat your server as possibly attacked.

- portal_modifier: with the hotfix, on startup the hotfix checks 
portal_modifier in the Plone sites it can find and logs a warning when 
it finds objects that are not expected there: "POSSIBLE ATTACK: 
UNEXPECTED OBJECTS FOUND IN portal_modifier". It only checks sites it 
finds directly, not sites nested deeper in the database, so check those 
by hand.

- portal_diff: on startup the hotfix also checks portal_diff, and logs 
"POSSIBLE ATTACK: INVALID DIFF FIELDS FOUND IN portal_diff" when it 
finds field names that start with an underscore or contain a double 
underscore. The warning says how to remove them. Also look in the 
Configure tab of portal_diff in the ZMI for field names you don't recognise.

- Refused attempts: after installing the hotfix, a warning in your log 
that a delete or rename was refused may mean that someone tried to use 
this vulnerability. The warning reads "Refused to delete ..." or 
"Refused to rename ...".

- Catalog queries: with the hotfix, a warning "Ignored 
allowedRolesAndUsers_range in a catalog query." may mean that someone 
tried the catalog query injection.


POSSIBLE INCOMPATIBILITIES

On Plone 4.3, deleting several items at once may sometimes skip the link 
integrity warning ("this item is referenced"). This is an existing bug 
in Plone 4.3, not a security problem, and the hotfix does not fully 
solve it.


QUESTIONS

If you have problems with the installation, or see regressions, please 
reply to this forum post, 
on https://community.plone.org/t/plone-security-hotfix-20261215-anonymous-delete-and-rename-sandbox-escape-and-more/23379

If you have a security-sensitive question, or you find further security 
problems, please mail the Plone/Zope Security Team at security@...ne.org.

Subscribe to the low-volume security and release announcements list at 
https://sourceforge.net/projects/plone/lists/plone-announce

Maurits van Rees
Plone/Zope Security Team


