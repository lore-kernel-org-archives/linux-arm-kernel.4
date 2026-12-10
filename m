Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12276606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pty9hhmq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls0tDQOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gaP5jDB+jWZAAM1GU8Z/vCklA2eZ3AHyLwHDpO4diHQ=; b=Pty9hhmqgXzEX7T2n49BF+RZCx
	Mxw8l7Jc7eka+Crt6H3AMSJ2I2ebIZdn62ifPsiRCiJRTPcHT5amPTEnvsctfeH++T6PZukSnPGtF
	MW40N+IyJCNrc1EJD0TCC+odf6xVvcpvU8BFafzIMwkVaUdmGFSQjNHMxiRgnRKHXLOxfrghTllfu
	yUvCN8mx+5gYYEs8YI7vX8vylB1UlTzcMndLqnNt91pV4F+a9H9Oj+3wtHFLKqeLiFdoUEvaGTciw
	tIbk7XO6CDMZ2vlCz2mtXLXXO+XhSDnxRpPfYbujV16VyJdGqjNSsFq3Ozm+zTYMH/uAqUd7irN/z
	5MhUuLvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUps-0000000DnDL-2SNE;
	Thu, 10 Dec 2026 03:28:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUpn-0000000DnBH-046Z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:28:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 088F3404FC;
	Thu, 10 Dec 2026 03:28:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32DE21F00A04;
	Thu, 10 Dec 2026 03:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873321;
	bh=gaP5jDB+jWZAAM1GU8Z/vCklA2eZ3AHyLwHDpO4diHQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ls0tDQOuJPWEyElBLlFYUTPfsK+z4/Fy5295LKYcob2DbyjB+asnC2Fjns520nJsA
	 GCscKB7wSbY5WLdVFJAYE433bfRt51ffPDGqUUNoFR8QPSXVJsC0KG8q2fLUoAMdn7
	 GZcu+Hl7xaNce6omlSXGjVzi58PCKMolRanKhUomYb32WWo3PrXhIM5+VlT8EwwWIi
	 yTFPc//BKFeuVDBVIiKmffSr6+LFYyCbp8lN9obBviRzjbEdqJYON6Pex6p9WiwSw/
	 35dEceOw2qudbfyz0afDW0Pod/XlU4gtJxAQHKWopag3YbjjDUN9IhZk0UZTNg6ggI
	 Y4YlAUNr2LQ4g==
Subject: Re: [PATCH net-next 7/9] net: sparx5: track IPv4 and IPv6 FIB entries
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:40 +0000
Message-ID: <179687332071.3148.5135560252304513704@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-7-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-7-bb83dbbff918@microchip.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] sparx5_rr_fib_event() runs kzalloc_obj(*fib_work, GFP_ATOMIC)
  for every AF_INET/AF_INET6 FIB_EVENT_ENTRY_REPLACE/APPEND/DEL in…
- [Low] The block comment at the top of sparx5_router.c says without
  qualification: "Every route in the main and local tables gets a fib…

--

net: sparx5: track IPv4 and IPv6 FIB entries

This commit registers a FIB notifier in the sparx5 router code. It keeps a
software copy of IPv4 and IPv6 routes from the main and local tables in an
rhashtable, holding references to the kernel fib_info and fib6_info objects.
FIB events are deferred from atomic context to the ordered router workqueue,
and no LPM rules are programmed yet.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 068bf8c71b78c..2c065e21767db 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -21,10 +25,40 @@
>   * 1) Router legs, which correspond to IP interfaces. They can have multiple IPs
>   *    attached and are associated with a VLAN, and are identified in hardware
>   *    by their VMID.
> + *
> + * 2) Fib entries, which correspond to entries in the routing table.
> + *    > ip route add 6.6.0.0/16 nexthop via 1.0.10.10
> + *    creates a fib entry for 6.6.0.0/16. Every route in the main and
> + *    local tables gets a fib entry.
>   */

[Severity: Low]
This isn't a bug, but is this comment accurate? sparx5_rr_fib_replace() and
sparx5_rr_fib6_append() both return early through
sparx5_rr_fib_info_should_ignore():

	return rt->fib6_src.plen ||
	       ipv6_addr_type(&rt->fib6_dst.addr) &
		       (IPV6_ADDR_MULTICAST | IPV6_ADDR_LINKLOCAL);

That means IPv6 multicast, link-local and source-specific routes in the main
and local tables never get a fib entry.

The commit message lists these exclusions, but this comment does not. The
comment is also unchanged at the end of the series. Could it mention the
exclusions too?

[ ... ]

> +static int sparx5_rr_fib6_work_init(struct sparx5_fib_event_work *fib_work,
> +				    struct fib6_entry_notifier_info *fen6_info)
> +{

[ ... ]

> +	nrt6 = fen6_info->nsiblings + 1;
> +
> +	rt_arr = kzalloc_objs(struct fib6_info *, nrt6, GFP_ATOMIC);
> +	if (!rt_arr)
> +		return -ENOMEM;

[ ... ]

> @@ -487,6 +1077,72 @@ static int sparx5_rr_inetaddr_event_handle(struct sparx5 *sparx5,
>  	return NOTIFY_DONE;
>  }
>  
> +/* Handle fib events. Called in atomic context, with rcu_read_lock(). */
> +static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long event,
> +			       void *ptr)
> +{

[ ... ]

> +	if (event != FIB_EVENT_ENTRY_REPLACE &&
> +	    event != FIB_EVENT_ENTRY_DEL &&
> +	    event != FIB_EVENT_ENTRY_APPEND)
> +		return NOTIFY_DONE;
> +
> +	router = container_of(nb, struct sparx5_router, fib_nb);
> +
> +	fib_work = kzalloc_obj(*fib_work, GFP_ATOMIC);
> +	if (!fib_work)
> +		return NOTIFY_BAD;

[Severity: Medium]
Can this NOTIFY_BAD make route updates fail because of this driver?

This allocation runs for every IPv4 and IPv6 REPLACE, APPEND and DEL event
in init_net. The table check in sparx5_rr_fib_info_should_track() and the
IPv6 checks in sparx5_rr_fib_info_should_ignore() only run later, in the
worker. For IPv6, the second GFP_ATOMIC allocation in
sparx5_rr_fib6_work_init() also ends in NOTIFY_BAD through err_free_work.

For REPLACE and APPEND, call_fib_notifiers() turns NOTIFY_BAD into -EPERM
with notifier_to_errno(), and fib_table_insert() rolls the route back:

net/ipv4/fib_trie.c:fib_table_insert() {
    ...
		err = call_fib_entry_notifiers(net, fib_event, key, plen,
					       new_fa, extack);
		if (err)
			goto out_remove_new_fa;
    ...
}

The replace path earlier in fib_table_insert() restores the old alias the
same way, and IPv6 behaves similarly.

Under atomic memory pressure, could ip route add or replace then fail with
-EPERM and no extack message? This would also affect routes the driver never
tracks, such as VRF or custom tables and IPv6 multicast, link-local or
source-specific routes, even though nothing is programmed into hardware in
this commit.

For DEL, the notifier error is ignored and the route is deleted anyway:

net/ipv4/fib_trie.c:fib_notify_alias_delete() {
    ...
	call_fib_entry_notifiers(net, fib_event, key, KEYLENGTH - slen,
				 fa_to_notify, extack);
}

The IPv6 delete path also ignores it. The driver only drops its references
in three places: a processed DEL in sparx5_rr_fib4_del() or
sparx5_rr_fib6_del(), a REPLACE for the same key, or sparx5_rr_fib_flush()
at teardown.

After a lost DEL, does the sparx5_rr_fib_entry keep its fib_info
(fib_clntref) or fib6_info (fib6_ref) reference for a route that no longer
exists?

Releasing those objects is what eventually drops the nexthop device
reference:

net/ipv4/fib_semantics.c:fib_nh_common_release() {
	netdev_put(nhc->nhc_dev, &nhc->nhc_dev_tracker);
    ...
}

If so, could unregister_netdevice() of the egress device hang in
netdev_wait_allrefs() until the switch driver is unbound?

mlxsw uses the same NOTIFY_BAD pattern. This driver, however, only tracks
the main and local tables. Could sparx5_rr_fib_event() filter on tb_id and
apply the IPv6 ignore rules before allocating, so that untracked routes are
never vetoed?

The commit message says "the kernel keeps routing every frame in software".
It does not mention that route updates can now fail because of this
notifier. sparx5_rr_fib_event() is still unchanged at the end of the series.

> +
> +	fib_work->sparx5 = router->sparx5;
> +	fib_work->event = event;

[ ... ]

> +		err = sparx5_rr_fib6_work_init(fib_work, fen6_info);
> +		if (err)
> +			goto err_free_work;

[ ... ]

> +err_free_work:
> +	kfree(fib_work);
> +	return NOTIFY_BAD;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com

