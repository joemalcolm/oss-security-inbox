X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/17/12
Message-Id: <7D817D5B-D187-4A4F-B5C8-D9A092183652@gmail.com>
Date: Thu, 17 Dec 2026 20:01:24 +0100
From: Antoine du Hamel <duhamelantoine1995@...il.com>
To: oss-security@...ts.openwall.com
Subject: Node.js 26 is vulnerable to RCE
Content-Type: text/plain; charset=utf-8

Node.js 26.15.1 is now available and addresses a critical severity vulnerability to remote code execution via memory corruption in `JSON.parse()` of malformed nested input (CVE-2026-143945 <https://www.cve.org/CVERecord?id=CVE-2026-143945>).

Users of the 26.x release line should upgrade to 26.15.1 or later. Node.js 24.x and 22.x are not affected.

More details in https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability 


