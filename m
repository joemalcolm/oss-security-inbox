X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/02/2
Message-ID: <4e44f087-c3c6-44a5-b85d-8363680fbfb7@mrkva.eu>
Date: Sat, 2 Jan 2027 05:22:02 +0100
From: Radek Pilar <mrkva@...va.eu>
To: oss-security@...ts.openwall.com
Subject: Secureboot bypass using shim >=15.7
Content-Type: text/plain; charset=utf-8

Happy new year everyone!
shim since version 15.7 can be used to bypass UEFI Secure Boot, assuming 
attacker has root/Administrator access on system not booted using shim.

The issue is quite trivial:
     0. Attacker with superuser access sets non-volatile MokListRT EFI 
variable with their certificate.
     1. efi_main() calls load_unbundled_trust() before calling 
import_mok_state()
     2. load_unbundled_trust() reads shim_certificate_0.efi from the ESP 
and verifies it via verify_image() -> check_allowlist().
     3. check_allowlist() checks the image signature against db, and 
MokListRT via check_db_cert() / check_db_hash(). But that happens before 
MokListRT variable gets created/checked in import_mok_state().
     4. Because of this the signature verification succeeds and the 
certificate from .db section in shim_certificate_0.efi gets imported.
     5. efi_main deletes planted MokListRT (making it necessary to the 
set the variable from trusted OS again).
     6. Shim continues the boot and verifies next stage against the 
certificates/hashes it has (including the certificate loaded from 
shim_certificate_0.efi). It also might be possible to gain persistence 
here by writing to MokList, but I haven't verified this.

The biggest mitigating factor for this vulnerability is that it needs 
superuser (root/Administrator) access for OS not booted using shim 
(because once shim sets MokListRT it cannot get overwritten).

This means setups that use their custom Secure Boot keys are mostly not 
vulnerable (unless they also sign a shim binary) - however setups using 
standard Microsoft signed keys are.

Instructions how to put everything together are on:
https://github.com/Mrkvak/secureboot-bypass/

Regards
Radek Pilar
