X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/9
Message-ID: <2c661815-1f7e-3451-e6a9-bcfbf023fc65@apache.org>
Date: Fri, 11 Dec 2026 11:51:00 +0000
From: Tim Allison <tallison@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149053: Apache Tika: tika-server chunked uploads exceed maxRequestSizeBytes on disk 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 6.9 (medium) CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Tika 4.0.0 before 4.2.0

Description:

Allocation of Resources Without Limits or Throttling in tika-server in Apache Tika 4.0.0 through 4.1.0 on all platforms allows a 
  client to consume temporary disk space beyond the configured maxRequestSizeBytes limit via a request body sent with chunked 
  transfer encoding. The server rejected the over-limit request, but the remainder of the body was still read and written to 
  temporary storage.

  Clients of tika-server are expected to be trusted; this issue is accepted because a limit set by the operator was not applied.

  Users are recommended to upgrade to version 4.2.0, which fixes this issue. Users who cannot upgrade can enforce a request-size 
  limit at a reverse proxy.

Credit:

HaTaeHoon (@dpfkdlemtp) (finder)

References:

https://tika.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149053

