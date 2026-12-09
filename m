X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/1
Message-ID: <FREAwsYS6vkoTWNH4ZyAP3ByqogTcJtDPpLg483R0EJepvyHsGjT-xXKgY2uYFjdPkxMD0fioCno0fiXLzkqTVh1cnlSDPqUkaldOThww1g=@secints.com>
Date: Wed, 09 Dec 2026 22:35:58 +0000
From: SECINTS <office@...ints.com>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Subject: Re: @shelf/aws-lambda-libreoffice (npm) <= 8.0.5: OS command injection
Content-Type: text/plain; charset=utf-8

Correction: MITRE has declined a CVE for this. The function is not documented as accepting
untrusted input, and the use of a shell was already discussed with the author in
https://github.com/shelfio/aws-lambda-libreoffice/issues/114 (sanitising is the caller'sresponsibility). We have reclassified the advisory as a usage note. Apologies for the noise.

SECINTS

Gesendet mit [Proton Mail](https://proton.me/mail/home): Ein sicherer E-Mail-Dienst.

SECINTS <office@...ints.com> schrieb am Dienstag, 8. Dezember 2026 um 1:31 vorm.:

> Subject:
>
> Hello,
>
> SECINTS has published an advisory for an OS command injection vulnerability (CWE-78) in the npm
> package @shelf/aws-lambda-libreoffice, all versions up to and including 8.0.5. The exported
> convertTo(filename, format) passes both arguments into a shell command string executed via
> child_process.exec without escaping, so an application that lets untrusted input reach either
> argument allows arbitrary command execution. No fixed version exists.
>
> The vendor was notified on 2026-11-08 with a disclosure date of 2026-12-08 and did not respond.
> A CVE ID has been requested from MITRE.
>
> Advisory:
> https://github.com/SECINTS/security-research/blob/main/advisories/SECINTS-2026-001-shelf-aws-lambda-libreoffice.md
>
> Regards,SECINTS
>
> SECINTS e.U.
>
> Salzgries 19/6
>
> 1010 Vienna, Austria
>
> office@...ints.com
>
> +43 690 10 44 0002
>
> Gesendet mit [Proton Mail](https://proton.me/mail/home): Ein sicherer E-Mail-Dienst.
