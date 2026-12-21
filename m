Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDE0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TN0ky3Hh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKJRPEvO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bZAiHznbth+ui8QD/pbq5HxkI6Kqi5YaZHv1XbiLwmw=; b=TN0ky3Hhlpsb8GbsQTdm50h/KK
	Fk43rQCKnTrxLoTd6/TLDo6a8vBVljjkVw+UgPtBCSTxAk3CSUz42MlRrnXnZioUx4ocVPUEKvpDj
	dh2hyh29A0SfZcwconpiw8QyCsZ7LqDS4KrGiEuvrKdaIrSEXjeCHiFWHCFRuL0ZK9nndakZtWG7j
	Ob8lfdjcCqkNJE+MZOpminMYCkkjWQ5IOz7n3dmXa22T3IrYSx8piHrn857rIryl4sGcx8XxotcFX
	WfisojnzsVGSHs+KWBSfx9zD/kOFj2FTXZrK4wH2kg3LKnXBfAgSVA3T40zXSiRpRX9LUSPeX2BE2
	iyYbcESQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflQ6-00000009HC8-00bE;
	Mon, 21 Dec 2026 21:59:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflQ4-00000009HC1-2cmX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:59:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4ED1602C3;
	Mon, 21 Dec 2026 21:59:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0916B1F000DA;
	Mon, 21 Dec 2026 21:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890387;
	bh=bZAiHznbth+ui8QD/pbq5HxkI6Kqi5YaZHv1XbiLwmw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BKJRPEvOuehnRl7tBPTlvFLXoBSpt60MfY/7hGoD/laHfnXO3mjFunO0SNGfYkbZi
	 txTEz9HiQtSeYPQ36EMVFoi28Wo8UKRUSi3wFUapJLGFf+EvZIjJVxOe9gURwfbtwL
	 h/a6oe82ZL1FfQY4hhrCu8v7s3/e/XRBeXoisKgfYXUDreesaTKvw8dciHW/SJCgV7
	 YFHbiME3F2F7AxmmZjc97fNKVvdd+eSAnlbdiozZc/nHf4WP00w/b2RdbxZ6E5+icG
	 EY9yOVPH144vT/Z+E6+jaNPfeDJs9NVn6oN6VGcc6nW81c2ksMfxuYqHrexIJQeMzp
	 r+oxjkft6OAIg==
Subject: Re: [PATCH can-next v2 1/2] can: dev: export can_flush_echo_skb()
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Mon, 21 Dec 2026 21:59:46 +0000
Message-ID: <179789038654.3130.16760932688168439055@kernel.org>
In-Reply-To: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch exports can_flush_echo_skb() in
  drivers/net/can/dev/skb.c (lines 27-42) for drivers to use, but the…

--

can: dev: export can_flush_echo_skb()

This commit exports can_flush_echo_skb() so CAN drivers can call it. The
first driver user will be sun4i_can, which uses it on suspend to drop the
frame still waiting in its TX buffer.

> diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
> index 738d5968dfa68..382ca332b51b1 100644
> --- a/drivers/net/can/dev/skb.c
> +++ b/drivers/net/can/dev/skb.c
> @@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
>  		}
>  	}
>  }
> +EXPORT_SYMBOL_GPL(can_flush_echo_skb);

[Severity: Low]
This isn't a bug, but now that can_flush_echo_skb() is a public API,
should it have a comment of its own that states its contract?

The only comment above it is the "Local echo of CAN messages" block. That
block covers IFF_ECHO fallback for the whole echo skb section. It doesn't
say that the function frees every pending priv->echo_skb[] entry and counts
each one in tx_dropped and tx_aborted_errors.

The function also takes no lock while it walks priv->echo_skb[] and updates
dev->stats. The neighbouring exported helper can_put_echo_skb() documents
the locking rule:

    /* Put the skb on the stack to be looped backed locally lateron
     *
     * The function is typically called in the start_xmit function
     * of the device driver. The driver must protect access to
     * priv->echo_skb, if necessary.
     */

The only place the flush's locking assumption is written down is in the
core caller, can_restart() in drivers/net/can/dev/dev.c:

    /* No synchronization needed because the device is bus-off and
     * no messages can come in or go out.
     */
    can_flush_echo_skb(dev);

That reasoning holds only for the bus-off restart path. A driver that calls
this export before it stops its xmit path and its TX-done interrupt would
race with both of them on priv->echo_skb[].

The planned sun4ican_suspend() user does stop both first, with
disable_irq(), cancel_delayed_work_sync(), netif_tx_disable() and
sun4i_can_stop(), so nothing in the tree is affected today.

Would a short kernel-doc comment help here? It could say that the function
drops all pending echo skbs, updates the TX drop and abort stats, and that
the caller must make sure TX and TX completion can't touch priv->echo_skb[]
concurrently.

>  
>  /* Put the skb on the stack to be looped backed locally lateron
>   *

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220084426.3333841-1-angelo.compagnucci%40gmail.com

