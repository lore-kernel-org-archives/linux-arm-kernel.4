Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2ED606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n5XU/3rp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMBaTh7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2XZQLdEuRSs9cIbQ5G9b1ajx/T+h7kHpiOV5T29C64I=; b=n5XU/3rp3MjEMRo4DVACguFrbV
	ygbnxACceLdoVHWZnW0X0dX3Ab287WTM+GJN3l+EYBvbAk4b12qaDKAnHG3yqEKqp9CB48U6sPBKN
	qablquD48Cy/CmnRnz6RVD10BQELji126/93sxgG+gv1Hyy4cDB5d/26DWUMbyLlY+tUapmtX18sJ
	WudjIr7gBZ+VVRrTSvDgoNTxeWxbbCeAXcA1TSdSUm4jUy7Jol+rft7GAsnKCNEWt59EWlbr6Cw89
	Cn5Gd2KG14cy110sQh0yekDOju3HmZQdcaWeeuGEQ/j8DlgBGWNMC41v0sI5SMMvo0WZbfAhX9vsa
	HyhmfV9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr6-0000000DIQj-0lnt;
	Wed, 16 Dec 2026 10:03:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr1-0000000DIO8-0LAH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:03:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D230D449A0;
	Wed, 16 Dec 2026 10:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067D61F00936;
	Wed, 16 Dec 2026 10:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415402;
	bh=2XZQLdEuRSs9cIbQ5G9b1ajx/T+h7kHpiOV5T29C64I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IMBaTh7DEat/gCTOJTUS6F9TBv6xsq1kmAN6xwVV2XFFz+QoUj8k3bLRSkwNsA8/e
	 Wg+CR4UtOTIN1ob7Cg8+7vEah36VJh6IwESdr3XGh2+cxpQSyWSF/e8msjj7Jxh75i
	 xVAq+En1KYO9ItLUmL9bvPAxhhQaPXqWzz6UFXLYmtTMJi5Q/triphmkDiwQI0xgRk
	 GEr/xsVmPcKmVU2fFIUDCFWqfMD+ceznJuqmve0vOKavGknZoPfhK6nXWg5UCuIkYN
	 UKk4lZ0MOSI6ToxsEFsQSATe1FgWG/Ls+VlhLck77nPPUDQ35/jjAEiZFSeA9ZkIdn
	 gS+rcpTOpe6ow==
Subject: Re: [PATCH net-next v3 10/10] net: sparx5: report the offload state
 of trapped routes
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:21 +0000
Message-ID: <179741540156.3136.3889594020301639830@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-10-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-10-5f6325333bea@microchip.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/ethernet/microchip/sparx5/sparx5_router.c, the new
  field `struct sparx5_rr_fib_entry::offload_fail` is never true for an…

--

net: sparx5: report the offload state of trapped routes

This commit sets the route hardware flags for each FIB entry the sparx5
router tracks. A route with an installed rule is reported as trap. A route
the driver failed to hold is reported as offload_failed, and the flags are
cleared before the driver drops its reference to a route.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index e204e8a0f2554..63fd68758a722 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> @@ -127,6 +127,7 @@ struct sparx5_rr_fib_entry {
>  	struct list_head fib_node; /* Router member, all fib entries */
>  	struct sparx5_rr_hw_route hw_route;
>  	struct sparx5_rr_fib_info fi;
> +	bool offload_fail;
>  };

[ ... ]

> +static void
> +sparx5_rr_fib_entry_offload_mark(struct sparx5_rr_fib_entry *fib_entry)
> +{
> +	/* Every rule the driver programs traps to the CPU. */
> +	sparx5_rr_fib_info_offload_mark(&fib_entry->fi, false,
> +					fib_entry->hw_route.vrule_id_valid &&
> +					!fib_entry->offload_fail,
> +					fib_entry->offload_fail);
> +}

[Severity: Low]
This isn't a bug, but can fib_entry->offload_fail ever be true when this
helper runs?

Only two places set it to true, and both destroy the entry right away.
The first is in sparx5_rr_fib_replace():

	fib_entry->offload_fail = !!err;
	if (err)
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

The second is in sparx5_rr_fib6_append():

		fib_entry->offload_fail = true;
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

In all other cases it keeps the zero value from kzalloc_obj() in
sparx5_rr_fib_entry_create(). So every live entry passed to
sparx5_rr_fib_entry_offload_mark() has offload_fail == false. That means
the !fib_entry->offload_fail term is always true, and the offload_failed
argument is always false.

The same is true of the new assignment in sparx5_rr_fib_flush():

		/* Nothing offloads the tracked routes now, clear the flags. */
		fib_entry->offload_fail = false;
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

Every entry on fib_list already has offload_fail == false, so this line
does nothing. The comment suggests it resets a lasting failure state, but
no such state can exist. The flags are actually cleared by the
sparx5_rr_fib_info_offload_mark() call inside
sparx5_rr_fib_entry_destroy().

The field's only real job is to act as a hidden argument from the two
error paths into sparx5_rr_fib_entry_destroy(). Would an explicit
offload_failed parameter to sparx5_rr_fib_entry_destroy() be clearer?
That would remove the struct field, the always-true condition and the
no-op assignment in the flush loop.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com

