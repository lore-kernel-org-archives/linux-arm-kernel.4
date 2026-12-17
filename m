Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08A1606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5EpdBB1r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hp2zxd73
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0sZHzwWNbRzsSTXP8BSj9V8iPHZp2Q9tbJMiQ3WUkg=; b=5EpdBB1rW8xf++b7Pr9Z59Nwil
	uWKcWX2OPZYUCBYq59OdZGzeVntn2Tgo75m3+4GtCOCosI6EaLZIk4/2zIavAa69IyCr7CczBKcWq
	W2OLCVBEjkmfIQfuoMN/yJ8ejsG6cf6mhoMlXrX6QiMQg+FwE/36lleVj74jpC9i2zpK3B1X/Ggtq
	/Q8hFJ5mABYzofbvpmEbfU298QwOUz0TtrspQOQ+bLVrsOTAhBqRBtFORiqM62hJqepUmWncJQjyh
	GkMuAzFq0AkasowBUlBvvQLczay3DCzFbW3AxC5A7Roy15GR3fjdOXm9WgkSR7bBvJxUKgrtDiHhD
	Coti/8uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2B-000000003YX-1MRp;
	Thu, 17 Dec 2026 18:16:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG29-000000003Xc-0kJw;
	Thu, 17 Dec 2026 18:16:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DC516129C;
	Thu, 17 Dec 2026 18:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE7E1F000DE;
	Thu, 17 Dec 2026 18:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531412;
	bh=m0sZHzwWNbRzsSTXP8BSj9V8iPHZp2Q9tbJMiQ3WUkg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Hp2zxd738p5XmW2po4pUFqJJqdVdSUpR9eMYTDErc09xDUg3AdaUJjse8J1LkJecM
	 w9O45i1PNRd6VDQYSLHzoKKjEE7GWKjMrZkg9qGcf98CvikmcAiBTkPy+tDyXlzZEw
	 IIYXIikgrRRLCvJdnu2MUYoHj+vW9leKGmIxCLLZvKL3/Wob3w8R025f5EmcnBgb60
	 0CeAboiAA7q0yxC5TJT6Af3s6zEzMtywbVPCnhI3cqLRe71QeVrxjO12xQmbr5mYsL
	 YVX6//7Ug+lcRgDBrMPE5G8sk8QK/iBrnFvMSMSHWIO+l3aejrCKJeFz5o89WGxfxZ
	 +N0hj25DUMj8w==
Subject: Re: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off
 restart before closing the device
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:50 +0000
Message-ID: <179753141057.3144.3651399345083771000@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message relies on a guard from another patch in the
  series but never says so.

Pre-existing issues:
- [High] Pre-existing at this revision: on bus-off,
  rkcanfd_handle_state_error_int() calls rkcanfd_chip_stop() ->…

--

can: rockchip_canfd: cancel bus-off restart before closing the device

This patch adds a close_candev_cancel_restart_sync() call at the start of
rkcanfd_stop(). Pending bus-off restart work is now cancelled before the
IRQ is freed and the controller is stopped. The cancellation inside
close_candev() stays, and is meant to drain restart work queued late by a
racing bus-off IRQ.

> A bus-off IRQ can pass the scheduling check before close, then queue
> restart work after the early cancellation. The final cancellation after
> free_irq() drains that late work so it cannot survive close.

[Severity: Low]
Is this description complete? The final cancel inside close_candev()
only waits for the late work to finish. The work can still run anywhere
between the new early cancel and that final cancel, for example after
free_irq() and rkcanfd_chip_stop_sync().

The late work does nothing only because of the netif_running() check in
can_restart():

drivers/net/can/dev/dev.c:can_restart() {
    ...
	if (!netif_running(dev))
		return -ENETDOWN;
    ...
}

It also relies on the gate in can_bus_off():

	restart = priv->restart_ms && netif_running(dev);

Both checks come from the earlier patch in this series, "can: dev: check
netif_running() before bus-off recovery".

Without those checks, the late work would call
can_restart()->rkcanfd_set_mode(CAN_MODE_START)->rkcanfd_chip_start() and
rkcanfd_chip_interrupts_enable(). That restarts the controller after
free_irq() and re-arms the timestamp work. pm_runtime_put() then turns
off the clocks while that work still reads registers, which is the
failure this commit is meant to fix.

Could the commit message name this dependency explicitly, rather than
only referring to "the scheduling check"? Could the Cc: stable tag also
carry a "# depends on" note for it? The close_candev_cancel_restart_sync()
helper patch is already marked as a prerequisite.

The netif_running() patch has its own Cc: stable tag, so it will likely
be picked up anyway. Without it, a backport of this patch would still
build but would leave the fix incomplete.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
> index 1cae86973da5a..59a79fe057e66 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-core.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
> @@ -758,6 +758,7 @@ static int rkcanfd_stop(struct net_device *ndev)
>  {
>  	struct rkcanfd_priv *priv = netdev_priv(ndev);
>  
> +	close_candev_cancel_restart_sync(ndev);
>  	netif_stop_queue(ndev);
>  
>  	rkcanfd_chip_interrupts_disable(priv);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. It
showed up while looking at the restart path. Can the bus-off restart
re-initialise the timestamp delayed_work while it is still armed?

On bus-off, rkcanfd_handle_state_error_int() runs in IRQ context and
does:

rkcanfd_handle_state_error_int()
  rkcanfd_chip_stop(priv, CAN_STATE_BUS_OFF)
    rkcanfd_timestamp_stop()
      cancel_delayed_work(&priv->timestamp);

That cancel is not synchronous. If rkcanfd_timestamp_work() is running
on another CPU at that moment, it re-arms itself:

	timecounter_read(&priv->tc);

	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);

The later restart then runs:

rkcanfd_chip_start()
  rkcanfd_timestamp_init()
    INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
  rkcanfd_timestamp_start()
    timecounter_init(&priv->tc, &priv->cc, ktime_get_real_ns());
    schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);

If INIT_DELAYED_WORK() runs on a timer that is still pending and
schedule_delayed_work() follows, can the same timer be added to the
timer wheel twice and corrupt its list? timecounter_init() also races
with timecounter_read() in the work that is still running.

Later patches in this series appear to fix this:

- INIT_DELAYED_WORK() moves to probe time in
  rkcanfd_timestamp_work_init().
- The bus-off path switches to disable_delayed_work(), protected by
  timestamp_active and timestamp_lock.
- rkcanfd_set_mode() calls synchronize_irq() and
  rkcanfd_timestamp_stop_sync() before rkcanfd_chip_start().

The relevant patches are "can: rockchip_canfd: serialize TX with bus-off
and restart", "can: rockchip_canfd: prevent timestamp work from rearming
after bus-off" and "can: rockchip_canfd: serialize timecounter timestamp
conversion".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com

