X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/23/7
Message-ID: <lhuqzf8m8ub.fsf@oldenburg.str.redhat.com>
Date: Wed, 23 Dec 2026 14:21:00 +0100
From: Florian Weimer <fweimer@...hat.com>
To: Sean Whitton <spwhitton@...hitton.name>
Cc: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>, Harsh Banshpal <banshpalharsh@...il.com>,  Eli Zaretskii <eliz@....org>, Dmitry Gutov <dgutov@...dex.ru>,  Vincent Belaïche <vincent.b.1@...mail.fr>
Subject: Re: Two Emacs arbitrary code execution vulnerabilities
Content-Type: text/plain; charset=utf-8

* Sean Whitton:

> Harsh Banshpal discovered two arbitrary code execution vulnerabilities
> in Emacs.
>
> (1) CVE-2026-155801
>
>     Arbitrary code execution if the user opens a specially crafted SES
>     (Simple Emacs Spreadsheet) file.
>     The file does not need to have any particular extension.
>     This is the same class of problems as CVE-2026-149590.
>
>     Probably affects Emacs 25.2 and newer (not rigorously confirmed).

I assume the issue here is format detection based on mode lines that
makes it impossible to tell by the file extension that something strange
is going on?

Would it make sense to restrict auto-loading for mode lines by default?

Thanks,
Florian

