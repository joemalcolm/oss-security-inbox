X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/3
Message-ID: <20261230002825.GA24935@oevtugenva.nrevsny.pk>
Date: Tue, 29 Dec 2026 19:28:28 -0500
From: Rich Felker <dalias@...c.org>
To: musl@...ts.openwall.com
Cc: oss-security@...ts.openwall.com
Subject: OVE-20261229-0001: musl libc: elevation from CAP_NET_ADMIN to code execution in processes using if_nameindex/getifaddrs
Content-Type: text/plain; charset=utf-8

OVE-20261229-0001: musl libc: elevation from CAP_NET_ADMIN to code
execution in processes using if_nameindex/getifaddrs

Overview:

The netlink backend using to implement if_nameindex and getifaddrs in
musl libc does not validate netlink data structures, assuming they
originate from a trusted source (the kernel). However, Linux allows a
process with CAP_NET_ADMIN capabilities to forge netlink packets to
processes with an open netlink socket.


Impact:

By crafting forged netlink packets, an attacker with the CAP_NET_ADMIN
capability can cause a process which calls if_nameindex or getifaddrs
to clobber memory in a controlled manner, potentially obtaining
control over the flow of execution.

In ordinary usage this is expected only to be an escalation from a
compromised network-configuration process, but the impact may be more
complex in certain containerized setups where network configuration
and in-namespace execution are designed as entirely separate privilege
domains.


Affected versions:

The affected code was introduced in version 1.1.4 and affects all
versions up through 1.2.6.


Mitigation:

Affected users should apply the patch, which rejects netlink packets
from non-kernel sources as well as oversides packets the kernel may
have been manipulated to emit.

Other mitigations through kernel policy may be possible but have not
been researched.





Note on vulnerability IDs:

Since MITRE no longer hsa a non-Google-forms-based CVE request
workflow and since it is not clear which if any CNAs are behaving
responsibly in handling the information required to request a CVE, I
will be using Openwall OVEs instead of CVEs for the forseeable future.

OVEs can be obtained by anyone with the click of a button at
https://www.openwall.com/ove/

View attachment "0001-netlink-guard-against-non-kernel-source-and-or-overs.patch" of type "text/plain" (2177 bytes)
