X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/1
Message-ID: <axdKLerD1qhVfREz@mertle>
Date: Mon, 7 Dec 2026 19:07:09 -0500
From: Michael Orlitzky <michael@...itzky.com>
To: oss-security@...ts.openwall.com
Subject: Re: CVE-2026-143532: Linux TCP port hijack by unprivileged users (4.11 to 7.4-rc3, any configuration)
Content-Type: text/plain; charset=utf-8

On 2026-12-07 15:11:13, Juan Agustin Niccolini wrote:
>
> Mitigation
> ----------
> There is no general mitigation for this issue that can be applied
> without side effects. Restricting unprivileged port binding or limiting
> which ports each service may bind can prevent exploitation, but it
> requires configuration specific to each system and may affect existing
> services. Updating the kernel is the recommended fix.

Disable ipv6? Or is there a less obvious exploit?
