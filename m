X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/25/2
Message-ID: <CAK3hNHYUOxvnsCkh6kyqezGW=vCNeYf5JqpSLZiaGmWhJuS1sQ@mail.gmail.com>
Date: Thu, 24 Dec 2026 21:40:39 -0800
From: Abhinav Agarwal <abhinavagarwal1996@...il.com>
To: oss-security@...ts.openwall.com
Subject: [No CVE] VotingWorks VxSuite: missing authorization, sync event forgery and unsigned configuration in VxPollbook; script execution in VxDesign
Content-Type: text/plain; charset=utf-8

Hello,

VxSuite (https://github.com/votingworks/vxsuite, GPLv3) is an open source
voting system. This post covers three issues in VxPollbook, the networked
voter check-in component, and one in VxDesign, the hosted ballot design
application. None of the four is in the scanning or tabulation code.

Affected: Issues 1-3: v4.0.2 through v4.1.1, and the separate pollbook
          tags vxpollbook-v1.1-rc2 through vxpollbook-v1.2.2-rc2
          Issue 4: v4.0.2 through v4.1.1
Fixed:    No fix available. All four are still present on main as of
          cd6e51584777 (2026-12-22), where VxDesign is now named VxHub.
GitHub:   GHSA-5ghc-2qwq-g743, GHSA-w23w-hh6q-q6gp, GHSA-p548-h58x-prw5,
GHSA-wj7r-hxvh-q3jg

Code references are to v4.1.0 (a64b8cce3be8). Paths are relative to
https://github.com/votingworks/vxsuite/blob/a64b8cce3be86c036b5b6214b9b9ffbdfdde2528/


Attacker position for issues 1-3
--------------------------------

Pollbooks sync over a Wi-Fi mesh protected by IPsec (strongSwan). The
attacker needs a certificate and key that chain to the VotingWorks root,
for example from a compromised or diverted VxSuite machine. It does not
have to be a pollbook: the published policy sets "id = %any" for the
remote peer and one CA, with no component or jurisdiction check.

  vxsuite-build-system, scripts/pollbook-files/swanmesh.conf, L12-L15,
L38-L42

https://github.com/votingworks/vxsuite-build-system/blob/335ed3368496c24046f07875739ad86ff111d868/scripts/pollbook-files/swanmesh.conf#L12-L15

In testing, a VxScan certificate and a pollbook certificate from another
jurisdiction were both admitted. One from an unrelated root was refused.


1. VxPollbook: no authorization on the local API (CWE-862)
----------------------------------------------------------

The local API (port 3001) has an empty "before" middleware list, and
checkInVoter does no check of its own. The server listens on all
interfaces.

  apps/pollbook/backend/src/app.ts#L91-L92         before: []
  apps/pollbook/backend/src/app.ts#L298-L313       checkInVoter
  apps/pollbook/backend/src/server.ts#L36          app.listen(PORT)
  apps/pollbook/backend/src/local_store.ts#L412-L419

Exploitation: from the mesh, list voters with
getAllVotersInCurrentPrecinct, then check one in. The pollbook can be
logged out.

  POST /api/checkInVoter HTTP/1.1
  Host: <pollbook>:3001
  Content-Type: application/json

  {"voterId":"<id>","identificationMethod":{"type":"default"},
   "ballotParty":"NOT_APPLICABLE"}

The store stamps the record with its own machineId, so the check-in looks
like it was made at that pollbook, and it then syncs to the others. When
the real voter arrives, checkInVoter returns 'already_checked_in'
(app.ts#L311-L313).


2. VxPollbook: sync events are not bound to their sender (CWE-345)
------------------------------------------------------------------

saveRemoteEvents() stores each event as received. It has the sending
peer's identity but never compares it with the machineId in the event.
The event's receiptNumber becomes event_id, and max(event_id) per machine
is the cursor for the next sync. It has no range check.

  apps/pollbook/backend/src/peer_store.ts#L92-L116    saveRemoteEvents
  apps/pollbook/backend/src/peer_store.ts#L137-L145   event_id > ?
  apps/pollbook/backend/src/store.ts#L752-L761        max(event_id)

Exploitation: pollbooks poll each other for events. When polled, the
attacker's peer returns one event that names another pollbook, PB-C, with
a very large receipt number:

  {"type":"VoterCheckIn","machineId":"PB-C",
   "receiptNumber":1000000000,"voterId":"<id>", ...}

>From then on the victim asks PB-C only for events above 1000000000 and
gets none. Check-ins made at PB-C stop appearing on the victim, with no
anomaly raised. The cursor is rebuilt from the database, so a restart
does not clear it.


3. VxPollbook: unsigned configuration from a peer (CWE-347)
-----------------------------------------------------------

An unconfigured pollbook can download its election package from a peer.
The package is parsed and installed with no signature check.

  apps/pollbook/backend/src/peer_app.ts#L50-L57
configureFromPeerMachine
  apps/pollbook/backend/src/peer_store.ts#L282-L344   fetch and install
  apps/pollbook/backend/src/pollbook_package.ts#L227  hash used as an ID
only

Exploitation: the attacker's peer advertises itself as a configured
pollbook and serves a modified package at /file/pollbook-package. From
the code, it appears that any mesh peer can trigger the download on an
unconfigured pollbook, because the method is on the peer API (port 3002)
with no authorization check:

  POST /api/configureFromPeerMachine HTTP/1.1
  Host: <pollbook>:3002
  Content-Type: application/json

  {"machineId":"<attacker machine id>"}

The victim then runs with the attacker's election definition and voter
list. It must be unconfigured, otherwise the call returns
'already-configured'.


4. VxDesign: script execution through contest.description (CWE-79)
------------------------------------------------------------------

createContest and updateContest validate the ballot measure description
only as a non-empty string. The New Hampshire ballot template emits it as
raw HTML.

  apps/design/backend/src/app.ts#L643-L657
  libs/types/src/election.ts#L262
  libs/hmpb/src/ballot_templates/nh_ballot_template.tsx#L698-L701
  libs/hmpb/src/renderer.tsx#L60                      innerHTML
  libs/hmpb/src/playwright_renderer.tsx#L45-L50       setContent

Exploitation: a VxDesign user who can edit an election calls
updateContest directly, bypassing the rich text editor, with a
description such as:

  <img src=x onerror="..."><script>...</script>

The onerror handler runs when the ballot is first rendered. The script
tag is inert at that point because it is inserted with innerHTML, but it
survives serialization and runs when the page is loaded again with
setContent() to produce the ballot PDF. Both run in the headless Chromium
on the VxDesign server and can change the content of the generated
ballot.


Testing
-------

Issues 1-3 were reproduced with the compiled v4.1.0 pollbook backends in
separate containers over strongSwan 5.9.8 IKEv2/ESP, using certificates
issued from the development CA in the VxSuite repository. Issue 4 was
reproduced with the renderer's browser calls in Playwright 1.40.1 and
Chromium 120.


Vendor response
---------------

Issues 1 and 2: VotingWorks rates these low, because joining the mesh
requires IPsec certificate authentication. It agrees that the firewall
should be tightened and authentication carried into the application.
Issue 3: closed as designed; pollbook packages are not currently signed.
Issue 4: VotingWorks considers the impact modest and intends to fix it.

No CVE IDs have been assigned.


Timeline
--------------

2026-08-07  All four issues reported to VotingWorks via ghsa
2026-09-04  Reported to CERT/CC and CISA through VINCE
2026-09-09  VotingWorks says it will fix issue 4 and considers the
            pollbook issues defense in depth
2026-09-29  VotingWorks asks for separate reports, and for disclosure to
            wait until after the November election
2026-09-30  Refiled as four separate GitHub advisories
2026-10-04  VotingWorks triages the four advisories, as described above
2026-10-07  Disclosure planned for 2026-12-10, 2026-12-15 at the latest
2026-12-25  This post

Abhinav Agarwal

