Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7907E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8DYTzgp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqXX3xNv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXdrNUaS7He5FBru8pOIx7BD9fflj2IKriFr3dBEX6c=; b=t8DYTzgpkCIdzHzhw969zX8IP/
	eb3MOq/Gq4oZS+Hi6BmQFoFcCbje3EaFkRL14gEUk7FVMSi9oSAfhtP7ze1xozUyHTDtYuL+HClm9
	DQAWiOAQbTUo6MEUBkV2jLCJ7niLNMQJ3DTzGszeb6n+GY7/utlH6yH2qZoWt53A2n8vhqYOqUv01
	fT6HV7UQhlfz8SpoM5i56KE80pw8TtveuZGnpt+4roLCwtZsV3JExb38YQldA/Z6SjFqRdeQHfNmK
	11HPdJfnP+NI3TxkKZooBgsZ40DWukVvKJxFTcdaleaGFO1PXq0GosDU0rPRrYsKrEsDnriwXi5qV
	tzwPmbnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca15-00000003udB-3GCb;
	Sun, 13 Dec 2026 03:12:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca13-00000003ubu-0jsx;
	Sun, 13 Dec 2026 03:12:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA64644EB3;
	Sun, 13 Dec 2026 03:12:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E149B1F01566;
	Sun, 13 Dec 2026 03:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131567;
	bh=sXdrNUaS7He5FBru8pOIx7BD9fflj2IKriFr3dBEX6c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SqXX3xNvaQuJuuekK4jTv7/Fq9b0/9hhuZmR8oeOrJvGwv0gm9BrBLMJWeMLBN+rB
	 h0bbtZsq/UIDGDE3o58FsugdZRar6a0V5bPqA97TlReluK0hL9W/W/BxqeapKorbYw
	 AHW0+8bRVfQ0dg5Wv9vf6+X4j6xB3l6/m/gMcvQkFonJzlq1AfeC78rc1F57uYO52Q
	 w8MS04ggpmy0Awvmc8Kkux3o9mWuodSeGyjHsRPGGyW59NWwF+UakGIGnuC+s2Mnaw
	 qtfjgKtMxaHgh5XaT8KtO2jdBl8y25rdBLQZYFflte6xr6oD4/eNbBE7ncFtZyc2PO
	 Ji0u428vPS73g==
Subject: Re: [PATCH 03/10] can: hi311x: Hold hi3110_lock across CAN_MODE_START
 in hi3110_do_set_mode()
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: heiko@sntech.de, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 davem@davemloft.net, peter_hong@fintek.com.tw, waltje@uwalt.nl.mugnet.org,
 akshay.bhat@timesys.com, akpm@linux-foundation.org,
 andriy.shevchenko@intel.com, casey.fitzpatrick@timesys.com, chbe@kvaser.com,
 1579567540@qq.com, gregkh@linuxfoundation.org, henning.colliander@evidente.se,
 jakob.unterwurzacher@theobroma-systems.com, extja@kvaser.com,
 johan@kernel.org, kernel@pengutronix.de, support@kvaser.com,
 loz@holmes.demon.co.uk, linux-can@vger.kernel.org, mkl@pengutronix.de,
 martin.elshuber@theobroma-systems.com, max@enpas.org, socketcan@hartkopp.net,
 paskripkin@gmail.com, pengpeng@iscas.ac.cn,
 philipp.tomsich@theobroma-systems.com, rdunlap@infradead.org,
 haas@ems-wuensche.com, mailhol@kernel.org, wg@grandegger.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 03:12:45 +0000
Message-ID: <179713156544.3133.11605914883845061457@kernel.org>
In-Reply-To: <20261211134857.3855305-4-lee@kernel.org>
References: <20261211134857.3855305-4-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message covers only the new hi3110_lock in
  hi3110_do_set_mode(), but the patch makes two more behavioural changes…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but mcp251x, the
  driver hi311x was derived from, has the same double-free that this…
- [High] This problem wasn't introduced by this patch, but the bus-off
  restart path still has an unsynchronized use-after-free/double free of…
- [High] This problem wasn't introduced by this patch, but the
  hi3110_open() error path can deadlock.

--

can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()

This patch takes priv->hi3110_lock around hi3110_clean() and the restart
state updates in hi3110_do_set_mode(). The goal is to stop a double-free
of priv->tx_skb that races with hi3110_tx_work_handler(). It also moves
close_candev() after free_irq() in hi3110_stop(), and after
mutex_unlock() in the hi3110_open() error path.

Closes: https://sashiko.dev/#/bug/linux-5c2b4914-3107-4f02-ac3f-e3a852de8e89

> diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
> index ae90e6716de5b..00d4715838937 100644
> --- a/drivers/net/can/spi/hi311x.c
> +++ b/drivers/net/can/spi/hi311x.c
> @@ -388,12 +388,14 @@ static int hi3110_do_set_mode(struct net_device *net, enum can_mode mode)
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		mutex_lock(&priv->hi3110_lock);
>  		hi3110_clean(net);
>  		/* We have to delay work since SPI I/O may sleep */
>  		priv->can.state = CAN_STATE_ERROR_ACTIVE;
>  		priv->restart_tx = 1;
>  		if (priv->can.restart_ms == 0)
>  			priv->after_suspend = HI3110_AFTER_SUSPEND_RESTART;
> +		mutex_unlock(&priv->hi3110_lock);

[Severity: High]
This is a pre-existing issue, but does the new lock here cover the
echo_skb[0] flush that happens earlier in the same restart sequence?

can_restart() in drivers/net/can/dev/dev.c flushes the echo skbs without
hi3110_lock, and only then calls do_set_mode():

drivers/net/can/dev/dev.c:can_restart() {
    ...
	/* No synchronization needed because the device is bus-off and
	 * no messages can come in or go out.
	 */
	can_flush_echo_skb(dev);
    ...
	err = priv->do_set_mode(dev, CAN_MODE_START);
    ...
}

When restart_ms != 0, hi3110_can_ist() keeps running after can_bus_off()
schedules the restart. This is because force_quit is only set when
restart_ms == 0:

drivers/net/can/spi/hi311x.c:hi3110_can_ist() {
    ...
				can_bus_off(net);
				if (priv->can.restart_ms == 0) {
					priv->force_quit = 1;
					hi3110_hw_sleep(spi);
					break;
				}
    ...
		if (priv->tx_busy && statf & HI3110_STAT_TXMTY) {
			net->stats.tx_packets++;
			net->stats.tx_bytes += can_get_echo_skb(net, 0, NULL);
    ...
}

Suppose the IST handles a TX completion under hi3110_lock while
can_restart_work()->can_restart()->can_flush_echo_skb() runs on another
CPU. Can both of them see the same non-NULL echo_skb[0]?

CPU1 (IST, holds hi3110_lock)
can_get_echo_skb(net, 0, NULL)
    reads echo_skb[0], uses it, passes it to netif_rx()

CPU2 (restart work, no lock)
can_flush_echo_skb()
    kfree_skb(priv->echo_skb[0]);
    priv->echo_skb[0] = NULL;

That would be a use-after-free or double free of the echo skb.

The lock added in hi3110_do_set_mode() only protects the
can_free_echo_skb() call inside hi3110_clean(). That call runs after the
core flush.

[Severity: High]
This isn't a bug introduced by this patch, but mcp251x, the driver
hi311x was derived from, appears to have the same tx_skb double-free.

mcp251x_do_set_mode() calls mcp251x_clean() without priv->mcp_lock:

drivers/net/can/spi/mcp251x.c:mcp251x_do_set_mode() {
    ...
	case CAN_MODE_START:
		mcp251x_clean(net);
    ...
}

mcp251x_tx_work_handler() calls the same helper under the lock:

drivers/net/can/spi/mcp251x.c:mcp251x_tx_work_handler() {
	mutex_lock(&priv->mcp_lock);
	if (priv->tx_skb) {
		if (priv->can.state == CAN_STATE_BUS_OFF) {
			mcp251x_clean(net);
    ...
}

mcp251x_clean() is identical to hi3110_clean(). On the non-bus-off
path, the handler also passes tx_skb to can_put_echo_skb() and then
clears it.

If can_restart() runs while tx_work is processing a pending tx_skb, can
both paths free the same priv->tx_skb, or race on echo_skb[0]?

Should mcp251x get a matching fix? That fix would also need the
close_candev() reordering done here, because mcp251x_open() calls
close_candev() under mcp_lock:

drivers/net/can/spi/mcp251x.c:mcp251x_open() {
    ...
out_close_candev:
	close_candev(net);
	mutex_unlock(&priv->mcp_lock);
    ...
}

>  		queue_work(priv->wq, &priv->restart_work);
>  		break;
>  	default:
> @@ -540,10 +542,9 @@ static int hi3110_stop(struct net_device *net)
>  	struct hi3110_priv *priv = netdev_priv(net);
>  	struct spi_device *spi = priv->spi;
>  
> -	close_candev(net);
> -
>  	priv->force_quit = 1;
>  	free_irq(spi->irq, priv);
> +	close_candev(net);

[Severity: Medium]
The commit message only describes the new hi3110_lock in
hi3110_do_set_mode(). Could it also cover this hunk and the
hi3110_open() error path hunk below?

In this hunk, close_candev() now runs after force_quit is set and after
free_irq(). As a result, the IST can no longer re-arm can.restart_work
through can_bus_off() after cancel_delayed_work_sync() has cancelled it.

In hi3110_open(), close_candev() moves outside hi3110_lock. The main
change seems to require this:

close_candev()
    cancel_delayed_work_sync() on can_priv->restart_work
        waits for can_restart()
            priv->do_set_mode()
                hi3110_do_set_mode()
                    mutex_lock(&priv->hi3110_lock)

With this patch, calling close_candev() while holding hi3110_lock could
deadlock.

This patch is tagged for stable. Would it help to say that these hunks
are required by the locking change? Otherwise they might be dropped as
optional cleanups during backporting.

>  
>  	mutex_lock(&priv->hi3110_lock);
>  
> @@ -792,8 +793,8 @@ static int hi3110_open(struct net_device *net)
>   out_close:
>  	hi3110_power_enable(priv->transceiver, 0);
>   out_close_candev:
> -	close_candev(net);
>  	mutex_unlock(&priv->hi3110_lock);
> +	close_candev(net);

[Severity: High]
This is a pre-existing issue, but can the out_free_irq path just above
this hunk deadlock?

drivers/net/can/spi/hi311x.c:hi3110_open() {
    ...
 out_free_irq:
	free_irq(spi->irq, priv);
	hi3110_hw_sleep(spi);
 out_close:
	hi3110_power_enable(priv->transceiver, 0);
 out_close_candev:
	mutex_unlock(&priv->hi3110_lock);
    ...
}

free_irq() is called while hi3110_lock is still held. hi3110_can_ist()
takes that lock unconditionally on entry:

drivers/net/can/spi/hi311x.c:hi3110_can_ist() {
    ...
	mutex_lock(&priv->hi3110_lock);
    ...
}

Suppose hi3110_hw_reset() or hi3110_set_normal_mode() fails after
request_threaded_irq(), and the IRQ fires in that window, for example
after hi3110_set_normal_mode() enables INTE. The IRQ thread then blocks
on the mutex. free_irq() waits for that thread to finish, which never
happens.

This runs under rtnl_lock from ndo_open, so the hang would block all
network configuration on the system.

mcp251x_open() already handles this case. It sets force_quit and calls
free_irq() only after mutex_unlock(), with a comment noting that calling
it under the lock would deadlock.

Since this patch already reworks this error path, would it make sense
to do the same here?

>  	return ret;
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org

