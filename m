X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/16/2
Message-ID: <CAAULCWtoznC=LradDT__446swKn9tuGDZv4se7j9HZcZhPLq+A@mail.gmail.com>
Date: Wed, 16 Dec 2026 13:14:05 +0900
From: Mineyuki KIMOTO <tadwgpai@...il.com>
To: oss-security@...ts.openwall.com
Subject: Re: Use-After-Rebirth: A Past-Life LPE Bug Class in TCP/IP
Content-Type: text/plain; charset=utf-8

Hi,

While waiting for fixed RHEL/Rocky/Ubuntu kernels, I am running a small
BPF LSM stopgap for CVE-2026-143204 and CVE-2026-143466 on a few Rocky
Linux 10 hosts that run untrusted code in podman containers. I have not
seen a published mitigation for CVE-2026-143204 (the IPV6_ADDRFORM
filters posted elsewhere cover only CVE-2026-143466), so I am sharing
it in case it helps others. It is not a fix: please install the fixed
kernel as soon as your distribution ships it.

  https://github.com/paijp/uar-guard

What it does

It refuses with EPERM the transitions named in the advisory, which the
upstream fixes also forbid:

  CVE-2026-143204
    connect() + connect(AF_UNSPEC) + listen()  -> listen() refused
    listen() + shutdown() + connect()          -> connect() refused
  CVE-2026-143466
    setsockopt(SOL_IPV6, IPV6_ADDRFORM)        -> refused

The call is refused before it runs, so the dangerous socket state is
never created, even if the socket is shared with another process. (An
earlier bpftrace version of mine that SIGKILLed the caller after the
syscall could be bypassed that way: a forked child does the transition
and dies, the parent keeps the socket.)

Root in the initial PID namespace is never refused, only reported: it
has nothing to gain, and package scripts or root services should not
break on a false hit. Root inside a container (own PID namespace) is
refused.

The core of the BPF program:

  #define F_DISCONNECTED   1
  #define F_LISTENER       2
  #define F_LISTENER_DISC  4
  /* hist: BPF_MAP_TYPE_SK_STORAGE, __u32 flags per socket */

  SEC("fentry/tcp_disconnect")   /* connect(AF_UNSPEC), shutdown() */
  int BPF_PROG(on_disconnect, struct sock *sk, int flags)
  {
      __u32 *h = bpf_sk_storage_get(&hist, sk, 0,
                                    BPF_SK_STORAGE_GET_F_CREATE);
      if (h) {
          if (*h & F_LISTENER)
              *h |= F_LISTENER_DISC;
          *h |= F_DISCONNECTED;
      }
      return 0;
  }

  SEC("lsm/socket_listen")
  int BPF_PROG(on_listen, struct socket *sock, int backlog, int ret)
  {
      __u32 *h;
      if (ret) return ret;
      h = bpf_sk_storage_get(&hist, sock->sk, 0,
                             BPF_SK_STORAGE_GET_F_CREATE);
      if (!h) return 0;
      if ((*h & F_DISCONNECTED) && (ret = hit(143204)))
          return ret;            /* -EPERM unless root on the host */
      *h |= F_LISTENER;
      return 0;
  }

  SEC("lsm/socket_connect")
  int BPF_PROG(on_connect, struct socket *sock, struct sockaddr *a,
               int len, int ret)
  {
      __u32 *h;
      if (ret) return ret;
      h = bpf_sk_storage_get(&hist, sock->sk, 0, 0);
      return (h && (*h & F_LISTENER_DISC)) ? hit(143204) : 0;
  }

  SEC("lsm/socket_setsockopt")
  int BPF_PROG(on_setsockopt, struct socket *sock, int level,
               int optname, int ret)
  {
      if (ret) return ret;
      return (level == 41 && optname == 1) ? hit(143466) : 0;
  }

hit() reports the event through a ring buffer and returns -EPERM in
enforce mode unless the caller is uid 0 in the initial PID namespace
(nsproxy->pid_ns_for_children->ns.inum == 0xEFFFFFFC). sk_storage is
freed with the socket and not inherited by accept(), so no stale state
carries over to a new socket at the same address.

The repository has a libbpf loader, a systemd unit (watch / enforce
modes, mail on hits and when the program cannot load) and a self-test
that runs each transition harmlessly on 127.0.0.1 as nobody, as host
root and as root in a new PID namespace.

Limits

- Needs bpf in the active LSM list (default on RHEL/Rocky 10; others
  may need lsm=...,bpf) and BTF.
- Protects only while the loader runs; root can stop it, and there is
  a window at boot before it attaches.
- Software that really uses these transitions or IPV6_ADDRFORM gets
  EPERM, as with the upstream fixes. Start in report-only mode.
- Tested only on Rocky Linux 10.3, kernel 6.12.0-264.24.1.el10_3. I
  have not tested it against the public PoC itself, only with the
  transitions.

This was developed with the help of an AI assistant (Claude).
Comments and corrections are welcome.

Regards,
paijp
