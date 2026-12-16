Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC05D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NAHY2n6k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4IO29UL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MyVZFcqz0Zz9KgTPcoKLnSuLlOUBt+4uBzepjuZOsLw=; b=NAHY2n6kwBjUCNRUFpuUbA7Bmm
	dQK5kAE1Bzis9AyoBcEf0MNXoebpSmk5awnbRhjOWv0lYQZFsUtl4iNT8ddIV5+BRLzHoNzKpOWNU
	ZYm22/+GCOXJ+TLklP09Ml1b14Se8ql3tI++I0+SNvxzrEW2BH2GFjWEgoGn9QQs9+gcD4r0dkQoN
	5jFPbAAusQIZJ3oQCjFOzeX042BmFS3U9zu1HxS0SE5XkVC+d64w3S2L9eM8kLDygyd6lHI3vOT0h
	xlU4c6YZDPEHt9T/p1cS1yDJ/jRif6T4UJWV3cNz1/9E1itidd33hxSFJ5/lMXn3+cmcxN8K5Xchz
	Z8xE4nrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr5-0000000DIPQ-2DaB;
	Wed, 16 Dec 2026 10:03:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr0-0000000DINB-0RAz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:03:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C7B3626DC;
	Wed, 16 Dec 2026 10:03:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CA71F01565;
	Wed, 16 Dec 2026 10:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415401;
	bh=MyVZFcqz0Zz9KgTPcoKLnSuLlOUBt+4uBzepjuZOsLw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A4IO29ULwm0K8przOEb0BL691irs/95YcSaQuRA1BNdWC30P1Zpq4A1bmRrs/WxhW
	 0blMV8eRzB1bFuTgcba8hM5bnh61fBnWn9byQW8TmNXq2BWXOLvVQrj0+x1vzQxU/m
	 LzsuDljn74m3SA5AebfzkTN8VPfePYdDqxunlSHfIv8cNpwIZyxSQDd0hhCtKxSX0A
	 XFn6pj0F9SYr7ZqqCJwFKzxB0+oyRpviclsCV18Z5dsehNXHnUXhF/4Ga7jPLWQEFj
	 hzCn0DwMuKwgvWEFmosh4i6u0ZLRJS5q3/WtZWFnnDf7lvQ5iiwYiCVxWXJ5W4Es/w
	 vdwQbKr3ciqkQ==
Subject: Re: [PATCH net-next v3 08/10] net: sparx5: track IPv4 and IPv6 FIB entries
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:20 +0000
Message-ID: <179741540011.3136.17134179689042328103@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In sparx5_rr_fib_event()
  (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), a failed…
- [Low] In drivers/net/ethernet/microchip/sparx5/sparx5_router.c,
  sparx5_rr_fib_event() returns a bare NOTIFY_BAD when a GFP_ATOMIC…

--

net: sparx5: track IPv4 and IPv6 FIB entries

This commit registers a FIB notifier and keeps a software copy of every
route in the main and local tables. Each entry is keyed by prefix, prefix
length and table, and holds references to the kernel fib_info or to the
fib6_info siblings. FIB events are moved out of atomic context onto the
ordered router workqueue, and no LPM rules are programmed yet.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 068bf8c71b78c..06c6ff7830dd0 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -487,6 +1078,72 @@ static int sparx5_rr_inetaddr_event_handle(struct sparx5 *sparx5,
>  	return NOTIFY_DONE;
>  }
>  
> +/* Handle fib events. Called in atomic context, with rcu_read_lock(). */
> +static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long event,
> +			       void *ptr)
> +{

[ ... ]

> +	router = container_of(nb, struct sparx5_router, fib_nb);
> +
> +	fib_work = kzalloc_obj(*fib_work, GFP_ATOMIC);
> +	if (!fib_work)
> +		return NOTIFY_BAD;

[Severity: Low]
What errno does userspace get when this GFP_ATOMIC allocation fails?

call_fib_notifiers() passes the result through notifier_to_errno().
NOTIFY_BAD is NOTIFY_STOP_MASK | 0x0002. Once the mask is stripped, the
result is NOTIFY_OK - 2, which is -EPERM.

fib_table_insert() and fib6_add_rt2node() reject and undo the route on any
non-zero notifier result. So "ip route add" would fail with "Operation not
permitted" and no extack message, rather than -ENOMEM.

The allocation also runs before any filtering.
sparx5_rr_fib_info_should_track() and sparx5_rr_fib_info_should_ignore()
only run later in the work item. Routes the driver never tracks can be
vetoed too, such as routes in other tables or IPv6 multicast and
link-local routes.

The same path runs during the initial dump in register_fib_notifier().
fib_net_dump() returns the error directly and nothing retries it, so a
temporary allocation failure would make sparx5_rr_router_init() fail with
-EPERM.

The err_free_work path behaves the same way when sparx5_rr_fib6_work_init()
fails to allocate rt_arr.

Would it be better to return notifier_from_errno(-ENOMEM) here? Could the
table and ignore filtering also run before the allocation?

[Severity: Medium]
What happens to the tracked entry if this allocation fails for a
FIB_EVENT_ENTRY_DEL event? The same question applies to the rt_arr
allocation in sparx5_rr_fib6_work_init().

No work is queued, so sparx5_rr_fib4_del() and sparx5_rr_fib6_del() never
run. The core ignores notifier errors on delete:

net/ipv4/fib_trie.c:fib_notify_alias_delete() {
    ...
	call_fib_entry_notifiers(net, fib_event, key, KEYLENGTH - slen,
				 fa_to_notify, extack);
    ...
}

fib6_del_route() also ignores the return value of
call_fib6_entry_notifiers(). The kernel removes the route anyway.

The sparx5_rr_fib_entry then stays in fib_ht and fib_list. It keeps the
reference taken in sparx5_rr_fib_entry_fib4_info_set() or
sparx5_rr_fib_entry_fib6_info_add(). Only a later REPLACE for the same key,
a dump flush, or sparx5_rr_router_deinit() releases that reference.

Can this leak the fib_info and pin the egress netdev? fib_check_nh*() takes
netdev_hold() on the nexthop device. The matching netdev_put() in
fib_nh_common_release() only runs after fib_clntref drops to zero.

Every main and local route is tracked, whatever its egress device. Suppose
a DEL is lost during a device teardown flush. Could unregister_netdevice()
then keep waiting for that device to become free until the sparx5 router
is torn down?

NOTIFY_BAD also sets NOTIFY_STOP_MASK, so FIB notifiers registered after
this one would not see the DEL either.

In the later patches of the series, the stale entry would also keep an LPM
trap rule programmed in hardware. This code is unchanged at the end of the
series.

> +
> +	fib_work->sparx5 = router->sparx5;
> +	fib_work->event = event;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com

