Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFEF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qRk7rBJI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD/UDtOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y7QWrsajpIxZ48kmaJjwtRoIal6PIGZ5LSm1dMpahw8=; b=qRk7rBJI5OWC4Xgp3unaSGWiAS
	pIfVmzLQjhWsfv4anlvaW2pHvzK0q9WG6scmmq8DOo+6C5mIlLWM5SnP+cHhizANnJ4SJc8cCL4EG
	XMjl74c6xu37h+GGZVKqH8MTo54foi+LO63z29kemPiVTn/yCtAaHQFX1V9Zs0+eLekZds9jx0ncv
	QRzJ3xq9CNLZ4i/vItD/DvZexZla2VDEYCrktA0yHbLFr0qT2L4SEOIaL8pFYdlbZ7NaICN0DmgHR
	gmvmy66Pl6LWQVWr/v48nREFQkSrcPJxR9qYSzyTnvyqB+aimUbt03q+H/gzBF1XUpVfzICKBYL63
	i/gur5uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUps-0000000DnE1-3te1;
	Thu, 10 Dec 2026 03:28:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUpp-0000000DnCK-25PW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:28:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7EF060E8A;
	Thu, 10 Dec 2026 03:28:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC261F0092B;
	Thu, 10 Dec 2026 03:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873324;
	bh=y7QWrsajpIxZ48kmaJjwtRoIal6PIGZ5LSm1dMpahw8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LD/UDtOY3BbPa8kVGd4Ffsi1xIhSrmuCRssxycIiqThFypcQOCZQ65WQ4HCegVO6P
	 /fFiHDT3LnCkOueKrQYKlmRt9RW5ki1RvGXCKg5RPifPuU3r7tZ3yDp5hF0aEZq4DH
	 6WartTUDKJ5HohtGBOn8CFPrskUdcmdBsMnqrU3B4FDfybe5UDhHIEAA2LgMZs8Lpl
	 ZLckU1ik4rqst3m+G1KRv2kVQ3mm9cJ53huF6RMu54yjMmLsk15v2pQ2+rdoG/japW
	 ZPIo1te4tHsKNh4cKd2wc6TzBKwp8b3xmRTIwTmgFY+lO1tT/BHcffGkNtBXPSm1Xg
	 pCE0jaHB20L5g==
Subject: Re: [PATCH net-next 9/9] net: sparx5: report the offload state of
 trapped routes
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:43 +0000
Message-ID: <179687332338.3148.8797293948157711918@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-9-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-9-bb83dbbff918@microchip.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch marks kernel routes offload_failed in several places
  where the driver keeps no fib_entry and no reference to the route…

--

net: sparx5: report the offload state of trapped routes

This commit sets the trap and offload_failed flags on kernel FIB routes
from the driver state of each tracked FIB entry. Routes the driver
failed to hold, and IPv6 source-specific routes it ignores, are reported
offload_failed. The flags are cleared before the driver drops its
reference to a route.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 0e789d85b8022..906c4711fb5b4 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -649,6 +724,11 @@ static void sparx5_rr_fib_entry_destroy(struct sparx5 *sparx5,
>  	if (fib_entry->hw_route.vrule_id_valid)
>  		sparx5_rr_lpm_rule_del(sparx5, fib_entry->hw_route.vrule_id,
>  				       "route");
> +	/* Clear the flags before dropping the references, the route may
> +	 * outlive the offload.
> +	 */
> +	sparx5_rr_fib_info_offload_mark(&fib_entry->fi, false, false,
> +					fib_entry->offload_fail);
>  	sparx5_rr_fib_info_put(&fib_entry->fi);
>  	kfree(fib_entry);
>  }

[ ... ]

> @@ -1006,29 +1087,37 @@ static int sparx5_rr_fib_replace(struct sparx5 *sparx5,

[ ... ]

>  	/* Holds refs to kernel fib_info */
>  	fib_entry = sparx5_rr_fib_entry_create(sparx5, &key, fi);
> -	if (IS_ERR(fib_entry))
> +	if (IS_ERR(fib_entry)) {
> +		sparx5_rr_fib_info_offload_mark(fi, false, false, true);
>  		return PTR_ERR(fib_entry);
> +	}
>  
>  	/* The kernel routes whatever the hardware does not hold. */
>  	err = sparx5_rr_fib_entry_hw_apply(sparx5, fib_entry);
> +	fib_entry->offload_fail = !!err;
>  	if (err)
>  		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
> +	else
> +		sparx5_rr_fib_entry_offload_mark(fib_entry);

[ ... ]

> @@ -1073,20 +1162,36 @@ static int sparx5_rr_fib6_append(struct sparx5 *sparx5,

[ ... ]

>  	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
> -	if (!fib_entry)
> +	if (!fib_entry) {
> +		if (sparx5_rr_fib_info_should_track(fi))
> +			sparx5_rr_fib_info_offload_mark(fi, false, false, true);
>  		return 0;
> +	}

[ ... ]

> @@ -1681,8 +1786,11 @@ static void sparx5_rr_fib_flush(struct sparx5 *sparx5)
>  	struct sparx5_rr_fib_entry *fib_entry, *tmp;
>  
>  	list_for_each_entry_safe(fib_entry, tmp, &sparx5->router->fib_list,
> -				 fib_node)
> +				 fib_node) {
> +		/* Nothing offloads the tracked routes now, clear the flags. */
> +		fib_entry->offload_fail = false;
>  		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
> +	}
>  }

[Severity: Low]
Can this reset ever take effect? sparx5_rr_fib_replace() and
sparx5_rr_fib6_append() destroy an entry as soon as offload_fail is set
to true. So every entry still on fib_list already has offload_fail ==
false when sparx5_rr_fib_flush() runs.

The routes that do carry offload_failed are ones the driver no longer
tracks:

  sparx5_rr_fib_replace()
    sparx5_rr_fib_info_src_mark()          IPv6 source-specific route
    sparx5_rr_fib_entry_create() fails     marked, nothing tracked
    sparx5_rr_fib_entry_hw_apply() fails   destroy() leaves flag set

  sparx5_rr_fib6_append()
    sparx5_rr_fib_info_src_mark()          IPv6 source-specific route
    no fib_entry for the prefix            marked, nothing tracked
    sibling add fails                      marked, entry destroyed

In each case the work function then drops its hold on the route with
sparx5_rr_fib_info_put(), so the driver keeps no record of it.

On teardown, sparx5_rr_router_deinit() unregisters the FIB notifier and
then calls sparx5_rr_fib_flush(). That only walks router->fib_list.

After unbind or rmmod, would those routes still show rt_offload_failed,
and RTM_F_OFFLOAD_FAILED in netlink dumps, with no offload driver bound?
For example, with the driver bound:

  ip -6 route add 2001:db8::/64 from 2001:db8:1::/64 dev X

Unbinding the device after this seems to leave that route marked
offload_failed.

mlxsw also leaves the flag set on routes it does not track, so this may
be intended. If it is, should the comment and the offload_fail reset be
removed from sparx5_rr_fib_flush(), since they have no effect?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com

