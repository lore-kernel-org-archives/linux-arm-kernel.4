Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA95606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IqOrqRFg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9sK3Ufc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+tP+t58z7To2LkP88pCzQVIzFVJ8czgHAF4seYxBdRo=; b=IqOrqRFgXycm5WVxYOAW/p45Dw
	5bPnvXilioVGeGkhxP1Hgh4rMlfxbm+Dhw/vlAV7XxfSILygryBFwcnDoQ1c3eutmHOjZJZMOB9PC
	Gt/x1OELEtKgB7+ktvqL+jJWWI/smiyETGqQ7Rz22S+i1cuO3nMprh9fajxT3k+/lFCDchSxulHdb
	R8m/yekuVpp4dS7l8AgIetTx+EFFFhzF996Mcs4uwsfgyv5mzVSdzsiSsRkOIdrJW+WhDcsvy4NAm
	wgGoMLFJuKumU2usY7bIsuv/j3TrIUilwTM3ma/GxBKUOMtdozAFsx9TswtnYvvjxpAJnXrjmrhqJ
	E7gbTgFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca1E-00000003ujt-1aqH;
	Sun, 13 Dec 2026 03:13:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca17-00000003ueI-1pTy;
	Sun, 13 Dec 2026 03:12:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31F6345072;
	Sun, 13 Dec 2026 03:12:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E7E1F01566;
	Sun, 13 Dec 2026 03:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131573;
	bh=+tP+t58z7To2LkP88pCzQVIzFVJ8czgHAF4seYxBdRo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M9sK3UfcivRMjEOi1V57oMBpgbEAkvZTqTnt46+CC7DISrD2n+KBh41EWy+XARe2G
	 kev3BNi30XceReQmRyTy2EsPCv5+9uvgcX859Z7VsNz1z/MsSTw5Lo6O4iemzPz8Ay
	 dHl7bGLr1o3XKgMRc6cTvH/Qv+xUrGdAGjJ7d5IZvTGsDxN9HgxuUT3tLCC64r5TRy
	 BK6+SQLpi5Ms7BSP3VYI3mSVBfGAQpT7SP6+Fb4xTFUD6AtO5QBaQOB6/pZlud63lU
	 YUrbY5OjYHaN+MHTUokuEkjdLVteqOVZdKGA6KThvIW+S1czO4uRlTIIeJUzW9jjQI
	 aeSNc/Eq1WBKA==
Subject: Re: [PATCH 06/10] can: f81604: Cancel clear_reg_work after
 unregistering URBs on close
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
Date: Sun, 13 Dec 2026 03:12:50 +0000
Message-ID: <179713157061.3133.6285979617074631840@kernel.org>
In-Reply-To: <20261211134857.3855305-7-lee@kernel.org>
References: <20261211134857.3855305-7-lee@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but there is a
  data race on priv->echo_skb[0] during close that can double-free an…

--

can: f81604: Cancel clear_reg_work after unregistering URBs on close

This commit moves cancel_work_sync(&priv->clear_reg_work) in
f81604_close() so that it runs after f81604_unregister_urbs(). The goal
is to stop interrupt URB completions from re-queueing clear_reg_work
after it has been cancelled, which would lead to a use-after-free on
disconnect.

Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 4c3e22110a190..f5b29752e3537 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -1078,10 +1078,10 @@ static int f81604_close(struct net_device *netdev)
>  	f81604_set_reset_mode(priv);
>  
>  	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
>  	close_candev(netdev);
>  
>  	f81604_unregister_urbs(priv);
> +	cancel_work_sync(&priv->clear_reg_work);

[Severity: High]

Is this fix complete? close_candev() still runs before
f81604_unregister_urbs(), and close_candev() is the call that cancels
priv->can.restart_work:

close_candev()
    cancel_delayed_work_sync(&priv->restart_work);
    can_flush_echo_skb(dev);

The interrupt URB is still live between those two calls. Suppose it
completes with F81604_SJA1000_IRQ_EI set in isrc and
F81604_SJA1000_SR_BS set in sr. Then f81604_handle_can_bus_errors()
computes CAN_STATE_BUS_OFF. That differs from the CAN_STATE_STOPPED
which f81604_set_reset_mode() just stored:

	if (can_state != priv->can.state) {
		...
		if (can_state == CAN_STATE_BUS_OFF)
			can_bus_off(netdev);
	}

If restart_ms is set, can_bus_off() re-arms the work that
close_candev() just cancelled:

	if (priv->restart_ms)
		schedule_delayed_work(&priv->restart_work,
				      msecs_to_jiffies(priv->restart_ms));

Nothing cancels restart_work after that. f81604_disconnect() only calls
unregister_netdev() and free_candev(), and ndo_stop is not called again
on an interface that is already down.

If the device is disconnected before the timer fires,
can_restart_work() runs against the freed netdev private area.

If the timer fires first, can_restart() calls
priv->do_set_mode(dev, CAN_MODE_START) without checking
netif_running():

can_restart_work()
  can_restart()
    f81604_set_mode(CAN_MODE_START)
      f81604_start()
        f81604_register_urbs()

That resubmits the interrupt URBs on a closed interface. Those URBs can
call schedule_work(&priv->clear_reg_work) after f81604_close() has
already run cancel_work_sync(). Wouldn't a later disconnect then hit
the same clear_reg_work use-after-free that this commit describes?

The interrupt payload comes from the USB device. Disabling IER in
f81604_set_reset_mode() does not stop a report that is already in
flight.

Could f81604_unregister_urbs() be called before close_candev(), with
cancel_work_sync(&priv->clear_reg_work) after it? With that order, no
URB completion could re-arm either restart_work or clear_reg_work.
Later patches in the series don't change f81604.c, so this window is
still open at the end of the series.

[Severity: High]

This is a pre-existing issue, but can close_candev() here double-free
echo_skb[0]?

close_candev()->can_flush_echo_skb() runs while the interrupt URB and
any in-flight bulk-out URB are still submitted. The flush checks, frees
and clears the slot without a lock:

	for (i = 0; i < priv->echo_skb_max; i++) {
		if (priv->echo_skb[i]) {
			kfree_skb(priv->echo_skb[i]);
			priv->echo_skb[i] = NULL;

At the same time, URB completion context can consume the same slot:

  - f81604_read_int_callback()->f81604_handle_tx() calls
    can_get_echo_skb(netdev, 0, NULL), or can_free_echo_skb(netdev, 0,
    NULL) in one-shot mode.

  - f81604_write_bulk_callback() calls can_free_echo_skb(netdev, 0,
    NULL) for any error status other than -ENOENT, -ECONNRESET or
    -ESHUTDOWN, for example -EPIPE.

If both sides see echo_skb[0] as non-NULL before either one clears it,
the skb could be freed twice, or freed while netif_rx() is still using
it.

The reordering suggested above, with f81604_unregister_urbs() before
close_candev(), would also close this window.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org

