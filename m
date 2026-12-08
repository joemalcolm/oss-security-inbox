X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/17
Message-ID: <CAE-f1xTC7Gyf92M3+ka+Oaj-4ne0Cjp8Q3F8u+5QT9H03G2nEw@mail.gmail.com>
Date: Tue, 8 Dec 2026 12:41:46 -0600
From: Charles Oliver Nutter <headius@...dius.com>
To: oss-security@...ts.openwall.com
Subject: Infinite loop DoS in JRuby triggered by jcodings bug; fixes released last week
Content-Type: text/plain; charset=utf-8

This is a follow-up to the release announcement I sent to distros last week.

We have published the advisory on the infinite loop DoS vulnerability in
JRuby, triggered by a bug in jcodings. The triggering bug was fixed in
jcodings 1.0.65 some weeks ago, and the vulnerability in JRuby releases was
fixed on 3 December 2026 in versions 9.4.16.1, 10.0.8.1, and 10.1.3.1.

Character length methods in jcodings return 0 for multibyte Emacs-Mule
sequences, leading to infinite loops in JRuby character-traversal methods:

https://github.com/jruby/jruby/security/advisories/GHSA-jwmh-hw8c-qhhg

