X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/23
Message-ID: <179795415015.3012534.6559208606706261605@gmail.com>
Date: Tue, 22 Dec 2026 07:42:32 -0800 (PST)
From: kasparovabi@...il.com
To: oss-security@...ts.openwall.com
Subject: hashcat 8.0.0: --restore quoting bypass in fish/PowerShell (incomplete CVE-2026-68766 fix), --debug-mode stack leak
Content-Type: text/plain; charset=utf-8

Hello,

hashcat 8.1.0 fixes two issues that I reported through GitHub private
vulnerability reporting. The maintainers published both advisories on
2026-11-30 with the release. No CVE IDs have been assigned yet; I will
reply to this message when they are.


1. The --restore paste line can break out of its quoting in fish and
   PowerShell (GHSA-26fr-2x73-c3wr)

Affected: hashcat 8.0.0. Fixed: 8.1.0.
CWE-78, CVSS 3.1 AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H (7.0 High)

Before 8.0.0, --restore executed the command line stored in the restore
file (CVE-2026-68766). The fix for that CVE makes hashcat print the
stored line, quoted for the shell, so that the user runs it.

On Linux and macOS, restore_shell_quote() in src/restore.c wrapped each
argument in single quotes and left any backslash inside them. That is
correct for sh, bash and dash. fish still reads \' and \\ as escapes
inside single quotes, so an argument that ends in a backslash escapes
its own closing quote, and fish parses the next argument from the file
as shell syntax. The stored working directory went through the same
function, so the printed cd line had the same problem. fish 3.6.0,
4.0.2, 4.2.1 and 4.9.3 all behave this way.

On Windows the arguments are wrapped in double quotes for cmd.exe, and
restore_str_is_pasteable() refused to print a line only when it held
%, ! or ". PowerShell also expands $(...) and treats the backtick as an
escape inside double quotes, so a line that was safe for cmd.exe was not
safe for PowerShell 5.1 or 7.4. When hashcat itself was started from
PowerShell, the printed line begins with the quoted full path of
hashcat.exe, which PowerShell rejects as a parse error. The payload
still runs from the printed cd line on its own, when the user repairs
the line with & "C:\...\hashcat.exe" ..., or when hashcat was started
from cmd.exe and the line is pasted into PowerShell.

Restore files travel with shared cracking jobs. The attacker supplies
the restore file, and the victim pastes the printed line into fish or
PowerShell.

The quoting code came with the CVE-2026-68766 fix (commit fcae69f2) and
first shipped in 8.0.0. Distribution packages as of 2026-12-22:

- Fedora Rawhide (hashcat-8.0.0-1.fc46) and openSUSE Tumbleweed
  (hashcat 8.0.0, openSUSE:Factory and the security project) ship 8.0.0
  with src/restore.c unchanged, so they are affected. From 2026-10-18
  to 2026-11-04 Tumbleweed shipped a 7.1.2 snapshot (7.1.2+git942,
  v7.1.2-942-gef3508ed8) that already had the same code.
- Debian sid and forky (8.1.0+ds1-1), the Ubuntu development series
  (tenacious, 8.1.0+ds1-1), Kali rolling, Arch, Alpine edge testing,
  Gentoo (8.1.0 ebuild) and Homebrew are on 8.1.0.
- Debian trixie and bookworm, Ubuntu 26.04 LTS and 26.10, Fedora 44
  and 45, nixpkgs and FreeBSD ports are on 7.1.2 or older without the
  CVE-2026-68766 fix. This bypass does not apply there, but the
  original issue does.

Trackers that list CVE-2026-68766 as fixed in 8.0.0 may want to note
that 8.0.0 has this issue and 8.1.0 is the first release without it.


2. A rule line with no command makes --debug-mode write stack memory
   into the debug file (GHSA-5jmc-75x6-p4g2)

Affected: hashcat <= 8.0.0. Fixed: 8.1.0.
CWE-124, CWE-125, CVSS 3.1 AV:L/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:L (3.6 Low)

A rule line made only of spaces compiles to a rule with no command: a
space lowers the command count in src/rp.c, and nothing rejects a rule
that ends up with zero commands. When a hash cracks through such a rule
with --debug-mode 1, 3, 4 or 5, kernel_rule_to_cpu_rule() returns -1.
build_debugdata() in src/outfile.c used that value unchecked at both
call sites. It wrote debug_rule_buf[-1] = 0, one byte below a stack
array in check_hash(), and passed -1 on as the rule length.
debugfile_write_append() takes the length as u32, so with --debug-mode
3, 4 or 5 it copied hashcat's own stack into the debug file, with
stack, heap and library addresses in it. 8.0.0 then crashed; earlier
releases kept running with the same file contents. The unchecked use
dates from 2017.


Fix

Both are fixed in one commit, released in 8.1.0:
https://github.com/hashcat/hashcat/commit/f162b4d4e6964334b6cedf59c7b188d93bd910d4

- Each backslash in an argument or in the stored directory is now
  written outside the single quotes as two backslashes, which every
  shell reads as one backslash.
- On Windows, $ and the backtick joined %, ! and " as characters that
  make hashcat list the arguments instead of printing a line to paste.
- A rule that compiles to no commands is written to the debug file as
  ":", the rule that leaves a word unchanged, so the length is never
  negative.


References

https://github.com/hashcat/hashcat/security/advisories/GHSA-26fr-2x73-c3wr
https://github.com/hashcat/hashcat/security/advisories/GHSA-5jmc-75x6-p4g2
https://github.com/hashcat/hashcat/commit/fcae69f2438ff8eae0dc8e206b78067a1e465ed4
https://kasparovabi.github.io/security-research/2026-11-hashcat-restore-quoting-and-debug-rule.html

Ahmet Kazankaya
