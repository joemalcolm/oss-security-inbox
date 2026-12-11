X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/11/10
Message-ID: <33266909-9add-b5b1-e860-428cac379914@apache.org>
Date: Fri, 11 Dec 2026 11:51:13 +0000
From: Tim Allison <tallison@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-149058: Apache Tika: Crafted file can make Tesseract OCR read other image files on the host 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 4.0: 6.3 (medium) CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N

Affected versions:

- Apache Tika 2.0.0 before 3.4.0
- Apache Tika 4.0.0-alpha-1 before 4.3.0

Description:

External Control of File Name or Path in the Tesseract OCR parser in Apache Tika 1.7 through 3.3.3 and 4.0.0-alpha-1 through 4.2.0 
  on all platforms allows an attacker who can supply a file to obtain the recognized text of other image files readable by the Tika 
  process, and to learn whether a given path exists, via a crafted file that is not an image. Tika passed such files to the tesseract
  program, which treats input it does not recognize as an image as a list of image file paths and runs OCR on each. The crafted file
  may be embedded in another document. Only files that Tesseract can decode as images are exposed, and only installations where 
  Tesseract is installed and OCR is enabled are affected.

  Users are recommended to upgrade to version 3.4.0 or 4.3.0, which fixes this issue. Users who cannot upgrade can turn OCR off or 
  run Tika where Tesseract is not installed.

Credit:

ashkite (finder)

References:

https://tika.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-149058

