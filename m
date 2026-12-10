X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/5
Message-ID: <CADk+mPAokbys9AzTVcZeryiyfwWoRapLSBbY=GwpX-M4N5g8fg@mail.gmail.com>
Date: Thu, 10 Dec 2026 07:04:04 -0800
From: rgerhards@...scon.com
To: oss-security@...ts.openwall.com
Subject: rsyslog: imfile: local users can crash rsyslogd through followed symlinks in watched directories (GHSA-cc95-63cx-9c9v)
Content-Type: text/plain; charset=utf-8

Hello,

rsyslog has published the following security advisory(ies).

Fix: https://github.com/rsyslog/rsyslog/commit/eedcb56275cdf22b3c859834218f1177200fd520

GHSA-cc95-63cx-9c9v: imfile: local users can crash rsyslogd through
followed symlinks in watched directories
Advisory: https://github.com/rsyslog/rsyslog/security/advisories/GHSA-cc95-63cx-9c9v

### Summary

When an imfile wildcard input follows symbolic links, rsyslogd can
crash (segmentation fault) on a rename in a directory that imfile
watches because of such a link. A local user who may create entries in
a watched log directory, or rename files in the directory a followed
link points into, can trigger the crash at will and repeat it after
every restart. All inputs and outputs of the daemon stop.

### Impact

Local denial of service of the whole rsyslogd process. The attacker
needs a local account with write access to one of the directories
described under "Who is affected"; no network position helps. While
rsyslogd is down, nothing is logged, so the crash can be used to
suppress logging. Severity: Low.

### Worst case

- **Maximum impact:** rsyslogd terminates; with automatic restart
(e.g. systemd `Restart=on-failure`) the attacker can crash it again
after each restart, so logging stays interrupted as long as they keep
doing it.
- **Checked and ruled out:** The fault is a read through a NULL
pointer at a small fixed offset; no memory is written
(AddressSanitizer build, both triggers). We see no path to code
execution or to disclosure of memory.
- **Not checked:** Platforms other than Linux (imfile's inotify mode
is Linux-only; polling mode was only partly checked, see below).

### Who is affected

- **Default configuration:** not affected. imfile is not loaded in the
default configuration of rsyslog or of the major distributions.
- **Required for exposure:** imfile in inotify mode (the default
`mode` on Linux) with a wildcard `File=` pattern whose directory
contains symlinks, and one of:
  1. a less trusted user can create entries (for example a symlink) in
the watched directory, or
  2. a followed symlink points into a directory where a less trusted
user can rename files, and another imfile input names a file in the
parent directory of the wildcard's directory, declared after the
wildcard input.
  Without a less trusted user, case 2 still crashes rsyslogd on
ordinary log rotation (bug report rsyslog#8174, e.g. Kubernetes
`/var/log/containers/*.log`).
- **Settings that do NOT protect:** SELinux or AppArmor confinement of
rsyslogd does not help: the crash is caused by file system events that
rsyslogd is allowed to receive. Running rsyslogd as an unprivileged
user does not help either.
- **Not affected:** imfile inputs without wildcards; wildcard
directories that only root (or the log-writing service itself) can
write to; systems without imfile.

### Workarounds / mitigations

- **Make watched directories and link targets root-writable only.**
  *Why it works:* both triggers need a less trusted user to create
entries or rename files there.
  *Limit:* does not stop the crash on ordinary rotation in case 2 (a
reliability bug, not an attack).
  *Checked:* tested by us.
- **Use `module(load="imfile" mode="polling")`.**
  *Why it works:* the crash happens in the inotify event handler.
  *Limit:* polling has higher latency and CPU cost; checked only for case 2.
  *Checked:* case 2 by the issue reporter; case 1 not tested.
- **Declare plain file inputs before wildcard inputs in the same
directory tree.**
  *Why it works:* avoids case 2 only.
  *Limit:* case 1 stays open.
  *Checked:* reported by the issue reporter.

### Patches

Fixed in rsyslog#8221 (first in daily stable 8.2612.10, built
2026-12-10). Affected: all releases before 8.2612.10 that have imfile
symlink support.

### References

- https://github.com/rsyslog/rsyslog/issues/8174
- https://github.com/rsyslog/rsyslog/pull/8221

### Credits

- Rainer Gerhards of Adiscon with a Claude agent (imfile audit), 2026-11-16
- Anthropic (Claude OSS Scan, ANT-2026-R7273BS7), 2026-11-23
- xiandu568 (public report rsyslog#8174), 2026-12-03 (AI use: not yet stated)
- Robson Pereira (fix for case 2, rsyslog#8197), 2026-12-07 (AI use:
not yet stated)

Affected: rsyslog < 8.2612.10
Fixed in: daily stable 8.2612.10
Severity: Medium, CVSS 3.1 4.7 (CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H)

Regards,
the rsyslog security team
(sent automatically by the rsyslog release system)
