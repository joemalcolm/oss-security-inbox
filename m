X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/4
Message-ID: <6ebe6fce-3ae4-4d82-8035-a2beeb052ffb@redhat.com>
Date: Tue, 8 Dec 2026 15:21:30 +0100
From: Zdenek Dohnal <zdohnal@...hat.com>
To: oss-security@...ts.openwall.com
Subject: cups: security fixes in 2.4.21
Content-Type: text/plain; charset=utf-8

Hi all,

except for CVE-2026-118978 announced in separate email, the new version 
2.4.21 brings fixes to the following security issues, where two have CVE 
ids - CVE-2026-107885 and CVE-2026-107655 :

        SECURITY-5.5: CUPS: auth-info-required=none causes an infinite 
loop in save_auth_info() (GHSA-8g82-45xh-j7qh)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-8g82-45xh-j7qh

        SECURITY-4.3: NULL dereference in ippValidateAttributes from a 
22-byte malformed IPP response (no-value tag upgraded to TEXT on a 
continuation value) (GHSA-x75c-fjjg-wmmp)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-x75c-fjjg-wmmp

        SECURITY-3.3: Use After Free and Integer Overflow or Wraparound 
in cups (GHSA-572w-qjg6-xvmj)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-572w-qjg6-xvmj

        SECURITY-3.3: cupsd: NULL pointer dereference in Purge-Jobs when 
job-ids lists a job twice (GHSA-7p2g-2mq7-49vp)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-7p2g-2mq7-49vp

        SECURITY-3.3: cupsd: use after free of the job-sheets attribute 
sent in a subscription group (GHSA-xffw-v7h2-9vcf)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-xffw-v7h2-9vcf

        SECURITY-3.3: cupsd: incomplete fix for GHSA-wjc4-qhjr-5m5x, 
repeated IPP group tags still crash 2.4.20 (GHSA-xvwj-4wgx-qjpc)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-xvwj-4wgx-qjpc

        SECURITY-3.3: CUPS Local Authentication Certificate Disclosure 
via Attacker-Controlled AF_UNIX Printer URI (GHSA-5v9q-84cf-2ww4)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-5v9q-84cf-2ww4

        SECURITY-3.3: Unauthenticated RCE via octetString Newline 
Injection into FoomaticRIPCommandLine PPD Keyword (GHSA-w5p3-jrq8-wx4v)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-w5p3-jrq8-wx4v

        SECURITY-3.3: CUPS cupsd vulnerable to denial of service through 
improper IPP attribute validation (GHSA-p6cf-j6h3-rcf7)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-p6cf-j6h3-rcf7

        SECURITY-3.3: CUPS: Print-Job with many INT_MIN resolution 
values overflows the get_options() heap buffer in cupsd 
(ANT-2026-AS9CM0E9) (GHSA-56v5-mj3w-4f59)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-56v5-mj3w-4f59

        SECURITY-3.3: CUPS cupsd: use-after-free when dereferencing 
job->filetypes from a printer-private document-format (GHSA-fw5x-gqfr-7jh7)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-fw5x-gqfr-7jh7

        SECURITY-3.3: CUPS cupsd: use-after-free in Set-Job-Attributes 
handling of job-printer-state-message (GHSA-3mc2-9qgx-j5rx)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-3mc2-9qgx-j5rx

        SECURITY-3.3: Incomplete Send-Document request globally 
suppresses job submission timeouts, allowing unauthenticated DoS 
(CVE-2026-107885)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qqmc-p6rg

        SECURITY-3.3: Embedded job ticket comments can lead to a crash 
(CVE-2026-107655)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-58wv-9ffm-5w78

        SECURITY-2.5: CUPS cupsd local authentication leaks the root 
certificate token, granting cupsd administrator privileges 
(GHSA-8q78-mrwh-rm85)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-8q78-mrwh-rm85

        SECURITY-2.3: CUPS-Get-Document ignores per-printer OpPolicy, 
exposing spooled job documents to unauthenticated clients 
(GHSA-prqr-xrqh-456q)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-prqr-xrqh-456q

        SECURITY-2.3: Persistent Default Printer Override via Newline 
Injection in CUPS Destination Names (GHSA-hp44-ph36-rc52)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-hp44-ph36-rc52

        SECURITY-2.0: CUPS: SNMP marker-levels formatting overflows a 
stack buffer in backendSNMPSupplies() of the network backends 
(ANT-2026-JRXF4QFG) (GHSA-5cpc-rwrw-jp83)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-5cpc-rwrw-jp83

        SECURITY-2.0: Stack Buffer Overflow in CUPS SNMP Supply 
Processing Allows Persistent Print Backend DoS (GHSA-g863-fq3c-86jm)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-g863-fq3c-86jm

        SECURITY-0: cupsd local certificates come from random(), which 
cupsd re-seeds with time(NULL) when a job's saved authentication data is 
removed (2.4.x and master without arc4random)
      (GHSA-f33q-qc2j-585m)
https://github.com/OpenPrinting/cups/security/advisories/GHSA-f33q-qc2j-585m


Have a nice day!


Zdenek

-- 
Zdenek Dohnal
Senior Software Engineer
Red Hat, BRQ-TPBC


