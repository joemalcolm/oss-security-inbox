X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/7
Message-ID: <lhuy09ya7j5.fsf@oldenburg.str.redhat.com>
Date: Wed, 09 Dec 2026 14:49:18 +0100
From: Florian Weimer <fweimer@...hat.com>
To: "Casper H.S. Dik - Senior Principal Software Engineer" <casper.dik@...cle.com>
Cc: oss-security@...ts.openwall.com
Subject: Re: Sun RPC cross-request information disclosure due to stale buffer read
Content-Type: text/plain; charset=utf-8

* Casper H. S. Dik:

> Hi Florian,
>
> Thanks for the report.
>
> Looking through the old source code archive, so like that most have
> existed in SunOS 3.0, around 1984.
>
> There are several copied in Solaris itself today and I have located
> three different version; the original version work on sockets and
> later STREAM based networking.
>
>
> Unfortunately, the proposed fix is not correct.

Yes, that was my impression as well.  Thank you for looking into this
and providing explanations.

> diff --git a/sunrpc/svc_udp.c b/sunrpc/svc_udp.c
> --- a/sunrpc/svc_udp.c
> +++ b/sunrpc/svc_udp.c
> @@ -297,9 +297,15 @@ svcudp_recv (SVCXPRT *xprt, struct rpc_msg *msg)
>    if (rlen < 16)                /* < 4 32-bit ints? */
>      return FALSE;
>    xdrs->x_op = XDR_DECODE;
> -  XDR_SETPOS (xdrs, 0);
> +  if (!XDR_SETPOS (xdrs, 0))
> +    return FALSE;
> +  /* Bound decode to bytes received in this datagram.  */
> +  xdrs->x_private = xdrs->x_base;
> +  xdrs->x_handy = (u_int) rlen;
>    if (!xdr_callmsg (xdrs, msg))
>      return FALSE;
>
> The xdrs structure has three important fields when it comes to
> consuming data and one implicit field:
>
>  * x_base: the address of the buffer
>  * x_private: the address of where we are currently are in the buffer
>  * x_handy: how much we have consumed.
>  * the size of the buffer; it only be derived: x_bufsize = x_handy +
>    (x_private - x_base)

The service structure already keeps track of the appropriate buffer
length for the recvmsg call.  It's not necessary to stick this into the
XDR structure (which cannot be changed).

I expect a real fix to look like this:

diff --git a/sunrpc/svc_udp.c b/sunrpc/svc_udp.c
index 44fbada691..681f98e150 100644
--- a/sunrpc/svc_udp.c
+++ b/sunrpc/svc_udp.c
@@ -166,7 +166,8 @@ svcudp_bufcreate (int sock, u_int sendsz, u_int recvsz)
     }
   su->su_iosz = ((MAX (sendsz, recvsz) + 3) / 4) * 4;
   rpc_buffer (xprt) = buf;
-  xdrmem_create (&(su->su_xdrs), rpc_buffer (xprt), su->su_iosz, XDR_DECODE);
+  /* This will be reinitialized on receive.  */
+  xdrmem_create (&(su->su_xdrs), rpc_buffer (xprt), 0, XDR_DECODE);
   su->su_cache = NULL;
   xprt->xp_p2 = (caddr_t) su;
   xprt->xp_verf.oa_base = su->su_verfbody;
@@ -297,8 +298,7 @@ again:
     }
   if (rlen < 16)		/* < 4 32-bit ints? */
     return FALSE;
-  xdrs->x_op = XDR_DECODE;
-  XDR_SETPOS (xdrs, 0);
+  xdrmem_create (xdrs, rpc_buffer (xprt), rlen, XDR_DECODE);
   if (!xdr_callmsg (xdrs, msg))
     return FALSE;
   su->su_xid = msg->rm_xid;
@@ -335,8 +335,7 @@ svcudp_reply (SVCXPRT *xprt, struct rpc_msg *msg)
   struct msghdr *mesgp;
 #endif
 
-  xdrs->x_op = XDR_ENCODE;
-  XDR_SETPOS (xdrs, 0);
+  xdrmem_create (xdrs, rpc_buffer (xprt), su->su_iosz, XDR_ENCODE);
   msg->rm_xid = su->su_xid;
   if (xdr_replymsg (xdrs, msg))
     {
@@ -377,10 +376,8 @@ svcudp_getargs (SVCXPRT *xprt, xdrproc_t xdr_args, caddr_t args_ptr)
 static bool_t
 svcudp_freeargs (SVCXPRT *xprt, xdrproc_t xdr_args, caddr_t args_ptr)
 {
-  XDR *xdrs = &(su_data (xprt)->su_xdrs);
-
-  xdrs->x_op = XDR_FREE;
-  return (*xdr_args) (xdrs, args_ptr);
+  xdr_free (xdr_args, args_ptr);
+  return true;
 }
 
 static void

Basically, use the proper APIs instead of poking at XDR struct
internals.

To illustrate that the change is safe for svcudp_freeargs, I replaced
the quasi-inline expansion with a call to the public xdr_free function.
Its implementation looks like this:

void
xdr_free (xdrproc_t proc, char *objp)
{
  XDR x;

  x.x_op = XDR_FREE;
  (*proc) (&x, objp);
}

In other worse, it's undefined if proc reads any XDR field except x_op.
This means that the change that xdrmem_create makes in svcudp_reply
should not influence callback behavior.

Thanks,
Florian

