Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F69606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 00:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWge7Y5U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXLRT0fR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UElfwDtWT+nPOdIp0qRWG/mC0c71PuD4Z5JWN3Z1cwM=; b=WWge7Y5UD37wNII8pbEw74CDWz
	jhEPDV8duV8kvOhQlrHaUnJWLdY3UMg/jZ5sDu9qut08wLd6g5P543ksl50cx5Tgi0fMOpheFnSsX
	URKnYavptzOMf4dWcM2VUiLVgtmSPaMshZSx9LiJckP1BHwbZVj1WN3Nz7v2Bj3RyD5BhvGjsrDrw
	gJ1j1WEKlBfch3Fz8lm5yzNw/lddu75oBMx70O5URaHvDh1rS18V/yaNOhY2c3jDbTy/FaLL9PyJv
	hHPZ9PB6D7AsA7Ea+2IgrHfsIgkDPuie+P3ptaCeRVFWmfYxL+kvEK95CHaxxi7qntQyu67jL+FZt
	Q18BMckg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgWN3-0000000EDsp-3xqX;
	Thu, 24 Dec 2026 00:07:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgWN2-0000000EDsd-2OB2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 00:07:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F02F443E62;
	Thu, 24 Dec 2026 00:07:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A67A1F000D9;
	Thu, 24 Dec 2026 00:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070867;
	bh=UElfwDtWT+nPOdIp0qRWG/mC0c71PuD4Z5JWN3Z1cwM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QXLRT0fRKp1WAIcqeMdgyM2lhBqYeviNXtX/tYHORAHsSef6TbVXplqIrPlJhtM6R
	 C2MnOr2DNcL1/ogAh+0ouAdGThOQ6t7MS5MMYzovGeQfr0zRqsF/ofmZLjgnHO3Fw3
	 ztFKQJptgHznuJ4dIQrKjpjFNOgs/gnKAF1QMIt40aqDkWAqVQesIpzjASAyIAxEXw
	 rgRTOLgZlXEMP76e90Kyo2Vxht0LYPb9ITOTNJ8RaI2UJ2ifv1dxwy4NrwVDFAYqha
	 4xZf0OMueZ1TmVuoUd9ox5Pvg1gxEd4+bXL2pEs+iYZk/H6YP48ODqApyiOrzJv3s2
	 NbP6tpIw9lMDA==
Subject: Re: [PATCH can-next v4 1/2] can: dev: export can_flush_echo_skb()
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 00:07:46 +0000
Message-ID: <179807086688.3130.1426729103409752065@kernel.org>
In-Reply-To: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new kernel-doc of the exported can_flush_echo_skb() tells the
  caller to exclude only "xmit" and "TX completion".
- [Low] can: dev: can_flush_echo_skb() uses kfree_skb() instead of
  dev_kfree_skb_any()

--

can: dev: export can_flush_echo_skb()

This commit exports can_flush_echo_skb() so CAN drivers can call it. The
first driver user is sun4i_can, which drops the frame still in its TX
buffer on suspend. The commit also adds kernel-doc that lists the rules
for the caller.

> diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
> index 738d5968dfa68..33c1d2e5e9f29 100644
> --- a/drivers/net/can/dev/skb.c
> +++ b/drivers/net/can/dev/skb.c
> @@ -24,6 +24,19 @@ MODULE_AUTHOR("Wolfgang Grandegger <wg@grandegger.com>");
>   * the IFF_ECHO remains clear in dev->flags. This causes the PF_CAN core
>   * to perform the echo as a fallback solution.
>   */
> +
> +/**
> + * can_flush_echo_skb() - Free all the pending echo skbs
> + * @dev: CAN network device
> + *
> + * Each freed skb is counted in tx_dropped and tx_aborted_errors.
> + *
> + * The caller must make sure that no xmit and no TX completion use the
> + * echo skbs at the same time. A driver with BQL must also call
> + * netdev_reset_queue().

[Severity: Low]
Should these caller rules also cover the CAN core's restart work?

The core flushes the echo skbs itself from the auto-restart delayed work:

priv->restart_work
  can_restart_work()
    can_restart()
      can_flush_echo_skb(dev);

can_flush_echo_skb() checks and frees each slot without a lock:

	if (priv->echo_skb[i]) {
		kfree_skb(priv->echo_skb[i]);
		priv->echo_skb[i] = NULL;

Suppose a driver follows only the rules listed here and does not cancel
restart_work. If the device is bus-off with restart_ms set, its call could
then run at the same time as can_restart(). Could that free the same echo
skb twice and also corrupt the tx_dropped and tx_aborted_errors counters?

Both core callers avoid this by cancelling the work before they flush. In
close_candev():

	cancel_delayed_work_sync(&priv->restart_work);
	can_flush_echo_skb(dev);

can_restart_now() does the same before it calls can_restart(). The
sun4ican_suspend() user later in this series also calls
cancel_delayed_work_sync(&priv->can.restart_work). So no current caller
hits this, but the rule is required in practice.

Would it make sense to add that priv->restart_work must not be able to
run, for example by calling cancel_delayed_work_sync() first?

> + *
> + * Context: Process or softirq context.
> + */
>  void can_flush_echo_skb(struct net_device *dev)
>  {
>  	struct can_priv *priv = netdev_priv(dev);

[Severity: Low]
Is this Context line complete now that the function is exported?

The loop in can_flush_echo_skb() still frees each pending slot with
kfree_skb(). The comment above dev_kfree_skb_any() in
include/linux/netdevice.h says kfree_skb() must not be called from
hardirq context or with hardware interrupts disabled.
dev_kfree_skb_any_reason() checks in_hardirq() || irqs_disabled() for
exactly that reason.

Take a driver that serializes its echo_skb array against a hardirq TX
completion handler. It would usually hold spin_lock_irqsave() around
the flush. That caller is in process or softirq context, so it
satisfies the rule written here. Yet it would call kfree_skb() with
interrupts off.

Echo skbs normally hold a socket reference that sock_efree() drops, so
this free does more than release memory.

The other echo helpers in this file use dev_kfree_skb_any(), so
drivers can call them from their interrupt handler or under an
irqsave lock. can_free_echo_skb() is one example.

The existing callers can_restart() and close_candev() in dev.c, and
sun4ican_suspend() later in this series, all run in process context
with interrupts enabled. So nothing breaks today.

Would it make sense to switch the free to dev_kfree_skb_any() and
document any context? Or should the kernel-doc state here that
hardware interrupts must be enabled?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222105708.1119102-1-angelo.compagnucci%40gmail.com

