X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/14/12
Message-ID: <CADk+mPB4oYacQxo+_e6894Ges2ZG-iwcNBGjj7fNJ9zQy+C6eA@mail.gmail.com>
Date: Mon, 14 Dec 2026 06:03:04 -0800
From: rgerhards@...scon.com
To: oss-security@...ts.openwall.com
Subject: rsyslog: mmanon/pmdb2diag: heap out-of-bounds read/write when the MSG offset stays unset (GHSA-5ffx-w6g8-6wqj)
Content-Type: text/plain; charset=utf-8

Hello,

rsyslog has published the following security advisory(ies).

Fix: https://github.com/rsyslog/rsyslog/commit/05bda5533049a0bbbff0087b022568b202c82572

GHSA-5ffx-w6g8-6wqj: mmanon/pmdb2diag: heap out-of-bounds read/write
when the MSG offset stays unset
Advisory: https://github.com/rsyslog/rsyslog/security/advisories/GHSA-5ffx-w6g8-6wqj

### Summary

mmanon, the IP address anonymization module, can read and write past a heap
buffer when the message text it receives is shorter than the message length
rsyslog records for it. This happens in a ruleset whose first parser is the
contrib parser pmdb2diag and that is fed by a network input or the local log
socket: pmdb2diag accepted messages without setting where the message text
starts. A log sender without any account can then crash
rsyslogd, make it write unrelated heap memory into the logs, and the affected
messages are not anonymized.

### Impact

A sender who can deliver log lines to an affected ruleset can:

- stop rsyslogd: on builds with `_FORTIFY_SOURCE=3` (common distribution
  default) glibc detects the write and aborts the daemon; logging stops until
  it is restarted;
- on other builds, have rsyslogd copy heap memory of the processing thread
  (allocator data and text of other messages being processed) into the
  message, which is then written to the configured outputs;
- change address-looking text in other messages that are being processed at
  the same time;
- defeat anonymization: the affected messages leave rsyslog with the original
  IP addresses.

Severity: Moderate. The attacker needs no credentials, but the configuration
is not the default and needs mmanon plus one of the setups described below.

### Worst case

- **Maximum impact:** denial of service of the logging daemon by a remote,
  unauthenticated sender, and disclosure of heap memory into log files or
  forwarding targets readable by others.
- **Checked and ruled out:** the out-of-bounds write only replaces text that
  looks like an IP address with its anonymized form; we saw no overwrite of
  pointers or allocator metadata and see no path to code execution.
- **Not checked:** platforms other than Linux/glibc; whether disclosed
memory can
  contain data from other rulesets or configuration secrets (not shown).

### Who is affected

**Most installations are not affected.** All of the conditions below must
hold at the same time. If any one of them is missing, the system is not
affected.

- **Default configuration:** not affected. mmanon is not loaded by default,
  and pmdb2diag is a contrib module that is not built by default and that, as
  far as we know, no distribution package ships.

**Conditions:** affected only if ALL of the following hold:

1. rsyslog was built with `--enable-pmdb2diag` and the module is loaded;
2. pmdb2diag is the **first** parser of a ruleset (usually its only one).
   If a standard parser such as `rsyslog.rfc3164` comes before it, that
   parser handles the messages and the ruleset is not affected;
3. that ruleset receives messages from a **network input** (imtcp, imptcp,
   imudp, imrelp) or from the local log socket (imuxsock). The setup shown in
   the pmdb2diag documentation, **pmdb2diag behind imfile, is not affected by
   this case**, because imfile sets the message offset itself;
4. **mmanon** runs in that ruleset (without mmanon, the only effect is a
   `%msg%` value that starts one byte too early; no write outside a buffer);
5. the attacker can send lines to that input.

- **Settings that do NOT protect:**
  - TLS or authentication on the input does not help against a sender that is
    allowed to connect: the problem is in message processing.
  - mmanon options (mode, bits, IPv4/IPv6 selection) do not help: the copy is
    made before any option is applied.
  - `parser.escapeControlCharactersOnReceive` does not help: the problem is
    the missing message offset, not the message content.
- **Not affected:** installations without mmanon are not exposed to the
  out-of-bounds write or the heap disclosure; installations that do not use
  pmdb2diag are not affected.

### Workarounds / mitigations

- **Remove mmanon from affected rulesets, or move it to a ruleset without
  pmdb2diag.**
  *Why it works:* the out-of-bounds write and the heap copy happen
inside mmanon.
  *Limit:* addresses are then no longer anonymized; with pmdb2diag behind a
  network input the `%msg%` property is still shifted by one byte.
  *Checked:* tested by us.
- **Use pmdb2diag only behind imfile, as documented.**
  *Why it works:* imfile sets the message offset itself, so the
problem cannot occur.
  *Limit:* none for this issue.
  *Checked:* tested by us.
- **Restrict who can send to the affected input (firewall, permitted peers).**
  *Why it works:* fewer parties can deliver lines.
  *Limit:* every allowed sender can still trigger the issue.
  *Checked:* not tested.

### Patches

Fixed in rsyslog 8.2612.13 (daily stable of 2026-12-13), the first build
that contains the fix (rsyslog/rsyslog#8231, merged 2026-12-12). Scheduled
stable releases taken from that daily or later contain it as well.
Affected: 8.1904.0 up to and including 8.2612.12.

### References / Credits

- Fix: https://github.com/rsyslog/rsyslog/pull/8231

Found independently by:
- Rainer Gerhards of Adiscon using Claude Code (Claude Fable 5.1, Claude
  Opus 4.8), internal audit, 2026-11-09
- Anthropic (Claude OSS Scan, ANT-2026-NITHVSQK), 2026-11-23
- xingmuse, reported 2026-12-08 (found by fuzzing and source review;
  reproduction and write-up with omp (Oh My Pi), GLM-5.4)

CVE: to be assigned later.

Affected: rsyslog >= 8.1904.0, < 8.2612.13
Fixed in: daily stable 8.2612.13
Severity: Medium
Credits: @xingmuse

Regards,
the rsyslog security team
(sent automatically by the rsyslog release system)
