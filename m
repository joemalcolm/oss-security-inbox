X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/21
Message-ID: <87zetxjplt.fsf@athena.silentflame.com>
Date: Tue, 22 Dec 2026 15:34:54 +0000
From: Sean Whitton <spwhitton@...hitton.name>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Cc: Harsh Banshpal <banshpalharsh@...il.com>, Eli Zaretskii <eliz@....org>, Dmitry Gutov <dgutov@...dex.ru>, Vincent Belaïche <vincent.b.1@...mail.fr>
Subject: Two Emacs arbitrary code execution vulnerabilities
Content-Type: text/plain; charset=utf-8

Harsh Banshpal discovered two arbitrary code execution vulnerabilities
in Emacs.

(1) CVE-2026-155801

    Arbitrary code execution if the user opens a specially crafted SES
    (Simple Emacs Spreadsheet) file.
    The file does not need to have any particular extension.
    This is the same class of problems as CVE-2026-149590.

    Probably affects Emacs 25.2 and newer (not rigorously confirmed).

(2) CVE-2026-155802

    Arbitrary code execution upon user invoking Emacs's
    jump-to-definition command, M-. (Alt+.) or Ctrl+click on an
    indentifier.  When a TAGS file already exists but does not include
    entries for every file in the repository, etags-regen-mode is
    enabled, and the user invokes jump-to-definition, Emacs tries to
    invoke a shell command to update the presumed-stale TAGS file.
    Emacs passes the names of the files not mentioned in TAGS to this
    command as arguments, and shell metacharacters are not escaped.
    Thus, an attacker-controlled file name in the repository leads to
    arbitrary code execution.

    This is similar to CVE-2026-149590 although it relies on the user
    invoking the jump-to-definition command, not merely visiting a file
    in the repository.  The user does not need to have etags-regen-mode
    already enabled because the attacker can use file-local variables to
    enable it.

    Affects Emacs 30.1 and newer.

Patches attached, and will be included in the upcoming 31.2 release of
Emacs.

-- 
Sean Whitton

View attachment "0002-SES-Reject-non-standard-cell-names-in-untrusted-file.patch" of type "text/x-patch" (3562 bytes)

View attachment "0001-etags-regen.el-Quote-the-list-entries-before-concate.patch" of type "text/x-patch" (1147 bytes)
