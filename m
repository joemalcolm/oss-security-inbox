X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/5
Message-ID: <Oth7UyPBA5Xv_nUYbijfBG0Mcr1ixJ6wivd3B5OYUhVCEslm0FIGJLuDT7jFJwC8f_o2FN7qnZ4NlhxfryXtT2JD2UeBUzIGoX9v7_anA9w=@protonmail.com>
Date: Fri, 11 Dec 2026 12:45:57 +0000
From: totekuh <totekuh@...tonmail.com>
To: "oss-security@...ts.openwall.com" <oss-security@...ts.openwall.com>
Subject: Stuck CVE record: CVE-2026-79062 (MediaTek WiFi driver)
Content-Type: text/plain; charset=utf-8

Subject: Stuck CVE record: CVE-2026-79062 (MediaTek WiFi driver)

Hi,

I'm having trouble getting a CVE record published and would appreciate any suggestions.

CVE-2026-79062 was assigned by MITRE on September 9, 2026 for a pre-auth heap buffer overflow in MediaTek's mt_wifi kernel driver. The vulnerability affects 10+ chipsets across multiple vendors.

The vulnerability has been public since December 7, but the CVE record is still in RESERVED status on cve.org. Several vendors have already published advisories referencing it:

- MediaTek December 2026 Security Bulletin (live Dec 7): https://www.mediatek.com/product-security-bulletin/december-2026
- ipTIME patch advisory covering 112 router models: https://iptime.com/support/security/CVE-2026-79062
- Keenetic patched in KeeneticOS 5.2
- CERT/CC vulnerability note (VU#171529) is scheduled for Dec 14

I filed an RBP report (CAN-2026-2047104) on Dec 7 and followed up twice by email, but haven't received a response. TP-Link is also waiting on the record to publish their own advisory.

Has anyone had success getting a stuck MITRE-assigned record published?

Thanks,
Daniil

Sent with [Proton Mail](https://proton.me/mail/home) secure email.
