X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/2
Message-ID: <CAAULCWur9wd9CwVdTHWnXAj2xOtHeQwhRMkfWMySJr_DwRod_w@mail.gmail.com>
Date: Mon, 28 Dec 2026 20:31:46 +0900
From: Mineyuki KIMOTO <tadwgpai@...il.com>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-157519 (Linux perf): perf_event_paranoid=3 does not help on Rocky Linux 10
Content-Type: text/plain; charset=utf-8

Hi,

CVE-2026-157519 lets an unprivileged user test the contents of kernel
memory through perf tracepoint filters. The CVE description says this
works even with perf_event_paranoid=2. It is fixed in 6.12.123,
6.18.69, 7.3.10 and 7.4.

As of 2026-12-28 I see no fix for Rocky Linux 10: the changelog of the
current kernel, 6.12.0-264.29.1.el10_3, does not list one, nor does the
CentOS Stream 10 changelog up to 6.12.0-300.el10. With the holidays
ahead, some hosts may stay exposed for a while.

Some sites advise setting kernel.perf_event_paranoid to 3. That level
is a Debian/Ubuntu patch. On Rocky Linux 10 I set it to 3 and 4, and an
unprivileged user could still call perf_event_open().

What I found on Rocky Linux 10:

- Podman's default seccomp profile refuses perf_event_open() in
  containers.
- With SELinux in enforcing mode, login users are unconfined_t by
  default and can still call it. Users mapped to user_u cannot, but
  they also lose sudo, su, listening on TCP ports and rootless podman.
- Users who can use rootless podman, staff_u included, can still call
  it through "podman unshare" or "runcon -t container_runtime_t".

So this matters mostly for hosts with local users who are not fully
trusted, or where a compromised service could run code as an
unprivileged user outside a container.

For hosts that cannot update yet, a small BPF LSM program can refuse
the call. Mine attaches to the perf_event_open hook and returns -EPERM
unless the caller is root on the host. It needs "bpf" in the active LSM
list. The perf command and profilers stop working for other users.

  https://github.com/paijp/lsm-guard

It is new and has seen little use. The kernel side is about 100 lines
(lsm-guard.bpf.c), so please read it before you load it. If I were you,
I would give it to an AI and say: "Read this and write me a program
that does the same." The hook is lsm/perf_event_open. Either way, check
that an unprivileged user is really refused.

I have not run an exploit. I only checked that perf_event_open() is
refused. The code and this message were written with the help of an AI
(Claude). Corrections are welcome.

Regards,
paijp
