X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/31/2
Message-ID: <e8d72355ffbb7fa529d71ea63a74d444@metztli.com>
Date: Wed, 30 Dec 2026 20:19:45 -0800
From: Jose R Rodriguez <jose.r.r@...ztli.com>
To: oss-security@...ts.openwall.com
Cc: Greg KH <greg@...ah.com>, Edward Shishkin <edward.shishkin@...il.com>, Reiserfs Devel <reiserfs-devel@...r.kernel.org>
Subject: Re: NoisyTCP — CVE-2026-99288 (Was Re: Backports available - cBPF JIT spray hardening)
Content-Type: text/plain; charset=utf-8

On 2026-11-19 16:45, Dominique Martinet wrote:
> Hi Jose,
> 
> (not sure why this comes as a reply to the bpf hardening CVE..)
> 
> Jose R Rodriguez wrote on Thu, Nov 19, 2026 at 03:25:25PM -0800:
>> Since the time of your comment I have been keeping up with reiser4 
>> -enhanced
>> 5.15 LTS build iterations -- with the latest being 5.15.224.
>> Notwithstanding, 'NoisyTCP — CVE-2026-99288' came along and the latest
>> 5.15.225 LTS iteration did not address the critical vulnerability. I 
>> have
>> the 5.15 LTS kernel(s) deployed online and I got spooked. Accordingly, 
>> on a
>> best effort basis, I backported the patch from upstream:
> 
> The patch "inet: reject unhashed sockets during established lookups"
> marked as fixing this CVE already has been backported to older trees,
> including 5.15 already and is in the 5.15.226-rc1 (which will likely be
> released today (11/20) or tomorrow)
> 
> You can already pull the patch from
> git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
> if you want to rebuild your own kernel early
> 
> 
> OTOH if you want quick fixes it's best to upgrade to a newer release if
> possible
Fact is there are no reiser4 patches for 6.x.y, much less 7.x.y. 
Accordingly, looking at 5.15.227 LTS even CVE-2026-157840 "ConfusedTCP" 
has not made it yet. Thus, I have, as well, backported a patch to 
address referenced vulnerability (as I have resources online running 
LTS):

 From 8154a65d7b126d62d20bb6d92ee472979e3820cd Mon Sep 17 00:00:00 2001
 From: Metztli Information Technology <jose@...ocoiatzin.metztli.it>
Date: Wed, 30 Dec 2026 20:03:27 -0800
Subject: [PATCH] Ic ce (First) commit patch for 5.15.227 LTS against
  ConfusedTCP - CVE-2026-157840

---
  net/ipv4/route.c     |  3 ++-
  net/ipv4/tcp_ipv4.c  | 28 ++++++++++++++++++++++++++++
  net/ipv4/udp.c       | 15 ++++++++++++++-
  net/mptcp/protocol.h |  2 +-
  net/mptcp/subflow.c  |  2 +-
  5 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index 0440fe07e0a1..3dd76ecae6e9 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -1191,7 +1191,8 @@ void ipv4_sk_update_pmtu(struct sk_buff *skb, 
struct sock *sk, u32 mtu)

  	odst = sk_dst_get(sk);

-	if (sock_owned_by_user(sk) || !odst) {
+	if (sock_owned_by_user(sk) || !odst ||
+	    odst->ops->family != AF_INET) {
  		__ipv4_sk_update_pmtu(skb, sk, mtu);
  		goto out;
  	}
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 3a4dce8ea95c..11b32cfe81d2 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -474,6 +474,23 @@ EXPORT_SYMBOL(tcp_ld_RTO_revert);
   *
   */

+/* Checks the ops, not sk_family, because v4-mapped sockets and 
requests
+ * made from an IPv4 SYN are AF_INET6 too but send IPv4.
+ */
+static bool tcp_sk_sends_ipv6(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family != AF_INET6)
+		return false;
+	if (sk->sk_state == TCP_NEW_SYN_RECV)
+		return inet_reqsk(sk)->rsk_ops->family == AF_INET6;
+	return READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len ==
+	       sizeof(struct ipv6hdr);
+#else
+	return false;
+#endif
+}
+
  int tcp_v4_err(struct sk_buff *skb, u32 info)
  {
  	const struct iphdr *iph = (const struct iphdr *)skb->data;
@@ -501,6 +518,11 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
  	}
  	seq = ntohl(th->seq);
  	if (sk->sk_state == TCP_NEW_SYN_RECV) {
+		if (unlikely(tcp_sk_sends_ipv6(sk))) {
+			sock_gen_put(sk);
+			__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+			return -ENOENT;
+		}
  		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
  				     type == ICMP_TIME_EXCEEDED ||
  				     (type == ICMP_DEST_UNREACH &&
@@ -510,6 +532,12 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
  	}

  	bh_lock_sock(sk);
+	if (unlikely(tcp_sk_sends_ipv6(sk))) {
+		bh_unlock_sock(sk);
+		sock_put(sk);
+		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+		return -ENOENT;
+	}
  	/* If too many ICMPs get dropped on busy
  	 * servers this needs to be solved differently.
  	 * We do take care of PMTU discovery (RFC1191) special case :
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index b3878e610c2a..b353cd5975f2 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -647,6 +647,17 @@ static int __udp4_lib_err_encap_no_sk(struct 
sk_buff *skb, u32 info)
  	return -ENOENT;
  }

+static bool inet6_sk_no_ipv4_addr(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	return sk->sk_family == AF_INET6 &&
+	       !ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
+	       !ipv6_addr_v4mapped(&sk->sk_v6_rcv_saddr);
+#else
+	return false;
+#endif
+}
+
  /* Try to match ICMP errors to UDP tunnels by looking up a socket 
without
   * reversing source and destination port: this will match tunnels that 
force the
   * same destination port on both endpoints (e.g. VXLAN, GENEVE). Note 
that
@@ -701,7 +712,7 @@ static struct sock *__udp4_lib_err_encap(struct net 
*net,
  		up = udp_sk(sk);

  		lookup = READ_ONCE(up->encap_err_lookup);
-		if (!lookup || lookup(sk, skb))
+		if (!lookup || inet6_sk_no_ipv4_addr(sk) || lookup(sk, skb))
  			sk = NULL;
  	}

@@ -743,6 +754,8 @@ int __udp4_lib_err(struct sk_buff *skb, u32 info, 
struct udp_table *udptable)
  			       iph->saddr, uh->source, skb->dev->ifindex,
  			       inet_sdif(skb), udptable, NULL);

+	if (sk && unlikely(inet6_sk_no_ipv4_addr(sk)))
+		sk = NULL;
  	if (!sk || udp_sk(sk)->encap_type) {
  		/* No socket for error: try tunnels before discarding */
  		if (static_branch_unlikely(&udp_encap_needed_key)) {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0e1136783873..f03b1e22b116 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -621,7 +621,7 @@ static inline void mptcp_subflow_tcp_fallback(struct 
sock *sk,
  	sk->sk_write_space = ctx->tcp_write_space;
  	sk->sk_error_report = ctx->tcp_error_report;

-	inet_csk(sk)->icsk_af_ops = ctx->icsk_af_ops;
+	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);
  }

  static inline bool mptcp_has_another_subflow(struct sock *ssk)
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index c0fb2400b907..258a4afc64a2 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1441,7 +1441,7 @@ void mptcpv6_handle_mapped(struct sock *sk, bool 
mapped)
  		return;

  	subflow->icsk_af_ops = icsk->icsk_af_ops;
-	icsk->icsk_af_ops = target;
+	WRITE_ONCE(icsk->icsk_af_ops, target);
  }
  #endif

-- 
2.53.0

  - except for embedded or platforms with specific hardware it's
> generally not too hard to switch to the latest LTS.

-- 
Best Professional Regards.

--
Jose R R
http://metztli.it
---------------------------------------------------------------------------------------------
Download Metztli Reiser4: Debian Trixie w/ Linux 5.17.15-4 AMD64
---------------------------------------------------------------------------------------------
feats ZSTD compression https://sf.net/projects/metztli-reiser4/
-------------------------------------------------------------------------------------------
Official current Reiser4 resources: https://reiser4.wiki.kernel.org/
View attachment "metztli-5_15_227-LTS-ConfusedTCP.patch" of type "text/x-diff" (4892 bytes)
