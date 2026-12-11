X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/6
Message-ID: <f063aa7b-c2b5-e7e5-1c50-2d323049bab8@apache.org>
Date: Fri, 11 Dec 2026 11:50:16 +0000
From: Tim Allison <tallison@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-148997: Apache Tika: tika-grpc does not enforce client-certificate requirement when trust collection is missing 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 8.3 (high) CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:L/VA:L/SC:N/SI:N/SA:N

Affected versions:

- Apache Tika 3.0.0-BETA2 before 4.0.0

Description:

Missing Authentication for Critical Function in tika-grpc in Apache Tika 3.0.0-BETA2 through 3.3.2, 4.0.0-alpha-1 and 4.0.0-beta-1 
  on all platforms allows a client with network access to call the gRPC service without a client certificate via a server started 
  with --client-auth-required but without a readable --trust-cert-collection file, or with --client-auth-required but without 
  --secure.

  Users are recommended to upgrade to version 3.3.3 or 4.0.0, which fixes this issue. Users who cannot upgrade should confirm that 
  both --secure and a valid --trust-cert-collection are set.

Credit:

Priyank Nigam Affiliation: Microsoft Security Engineering (finder)

References:

https://tika.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-148997

