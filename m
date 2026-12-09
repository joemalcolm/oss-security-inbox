X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/6
Message-ID: <f8cea14a-0a7d-463a-a5fc-c02dfe708bfb@nlnetlabs.nl>
Date: Wed, 9 Dec 2026 12:11:23 +0100
From: Yorgos Thessalonikefs <yorgos@...etlabs.nl>
To: oss-security@...ts.openwall.com
Subject: Unbound: 1.26.3 addresses multiple CVE items
Content-Type: text/plain; charset=utf-8

Hi there,

(The official announcement can be found at:
https://community.nlnetlabs.nl/t/unbound-1-26-3-released/3531)

Several vulnerabilities were found in Unbound.

We are releasing 1.26.3 as a security release today (December 9) 
including the relevant fixes.

The overview of the vulnerabilities with a brief description is:


CVE-2026-133557 - severity: CRITICAL
Possible arbitrary code execution via the DNS-over-QUIC acknowledgment 
callback

CVE-2026-133569 - severity: CRITICAL
Possible arbitrary code execution when jostling a DNS-over-QUIC stream

CVE-2026-129515 - severity: HIGH
Crash on empty CNAME RRset on ANY and RRSIG queries

CVE-2026-131913 - severity: HIGH
CONNECTION_CLOSE with empty reason crashes the DNS-over-QUIC logging 
path at verbosity 3 and above

CVE-2026-129554 - severity: MEDIUM
Possible heap use-after-free when a client query over a stream transport 
is jostled out

CVE-2026-133572 - severity: MEDIUM
Leak of uninitialized heap memory on the cleartext error path of 
DNSCrypt processing

CVE-2026-134904 - severity: MEDIUM
Possible crash when combining fast_reload, respip and tags

CVE-2026-134909 - severity: MEDIUM
Race condition on TCP outbound traffic could lead to denial of service

CVE-2026-134918 - severity: MEDIUM
Possible crash when combining fast_reload and logically malformed 
configuration

CVE-2026-137154 - severity: MEDIUM
Possible denial of service with tcp-connection-limit

CVE-2026-134912 - severity: LOW
Case-sensitive comparison for DNS64 PTR query can partially deny synthesis


More information about the vulnerabilities can be found at:
https://nlnetlabs.nl/projects/unbound/security-advisories/


Best regards,
-- Yorgos, on behalf of the Unbound team.


** This email is signed. Keys of the NLnet Labs people are published on
https://www.nlnetlabs.nl/people/ **

Download attachment "OpenPGP_signature.asc" of type "application/pgp-signature" (834 bytes)
