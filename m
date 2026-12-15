X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/15
Message-ID: <37882c6d-f225-46ff-ba35-2b831e8fa334@inliniac.net>
Date: Tue, 15 Dec 2026 19:55:17 +0100
From: Victor Julien <lists@...iniac.net>
To: oss-security@...ts.openwall.com
Subject: Multiple vulnerabilities in Suricata before 8.0.9
Content-Type: text/plain; charset=utf-8

Suricata 8.0.9 was released addressing a number of vulnerabilities.

- HIGH: stream: repeated inspection of buffered TCP data beyond a gap 
can exhaust CPU (Issue #9347)

- HIGH: ldap: quadratic complexity parsing incomplete indefinite-length 
BER messages (Issue #9348)

- HIGH: detect: rejected transactions can cause CPU exhaustion on 
long-lived flows (Issue #9349)

- HIGH: stream: sparse TCP data can exhaust CPU and the stream 
reassembly memcap (Issue #9352)

- HIGH: pop3: quadratic complexity in unterminated multiline response 
processing (Issue #9354)

- HIGH: smtp: unbounded RCPT TO list can exhaust memory (Issue #9388)

- HIGH: af-packet: XDP bypass with use-percpu-hash disabled can overflow 
a stack buffer (Issue #9392)

- HIGH: stream: out-of-bounds write when pruning overlapping reassembly 
buffer regions (Issue #9406)

- HIGH: smtp/mime: unbounded MIME headers and URLs can exhaust memory 
(Issue #9427)

- HIGH: detect/http2: header keywords in bidirectional rules can trigger 
a use-after-free (Issue #9435)

- MODERATE: stream/tcp: urgent data oob policy removes the wrong byte, 
leading to detection bypass (Issue #9165)

- MODERATE: tcp: inline overlap rewrite after urgent data can lead to 
detection bypass (Issue #9203)

- MODERATE: lua: precompiled bytecode in rule scripts bypasses the Lua 
sandbox (Issue #9361)

- MODERATE: http2: HPACK static-table header references can exhaust 
memory (Issue #9386)

- MODERATE: datasets: dataset:set without a memcap has no memory limit 
(Issue #9390)

- MODERATE: ipfw: autofp reinjection with another packet's divert 
address can bypass firewall rules (Issue #9425)

- MODERATE: http: small multipart files can bypass file.data inspection 
(Issue #9495)

- MODERATE: ipfw: per-packet divert reinjection errors terminate 
Suricata (Issue #9496)

No CVE ID's assigned yet. Requests for our previous releases haven't 
come through since August. We're in the process of applying to become 
our own CNA.

I've left out our LOW severity issues, please let me know if it would be 
useful to add those as well.

-- 
----------------------------------------------
Victor Julien
https://www.inliniac.net/
PGP: https://www.inliniac.net/victorjulien.asc
----------------------------------------------


