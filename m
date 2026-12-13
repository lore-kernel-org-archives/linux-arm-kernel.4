Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198EE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ywk+xRdc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRtTpyYz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=abaxXIYlhYe5Qigk6l94qRjnL4/YYoYS7Gh1WNSa4Lc=; b=Ywk+xRdcKa0AiYi2cNhjoXtCXJ
	x09B6lxEo2hMNq+iXT7PhiHjb0Ztr6r5tqLVbSocmn/L5+CZWCHeY/ugxqmvpImu/goljuvVh1nE/
	5/Y/gTqfE3Zua83kH/WtkJvkkvnh/EWzSeLWvQ54cLr3bxMzAkaM1sa7HwLVPZpnUkMIgI5PAc1u2
	4nn8tuYkrWRCEvAlySyVkBlRw+/H/a5hPzYTR/Ur/XXb1AFbOktivQPlv3nUoW/RfSkwj1VeXRl3o
	RgiY8oMhACEIJwy3x5nAPcBVgeSCMQzz0FEpy9WA1DVXNd6jSOyel882VbLeHu0tEuvbZVt5z3Szz
	BZtPNG+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca19-00000003ufk-42Bp;
	Sun, 13 Dec 2026 03:12:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca14-00000003uck-3ejU;
	Sun, 13 Dec 2026 03:12:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 870504504E;
	Sun, 13 Dec 2026 03:12:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2E31F01565;
	Sun, 13 Dec 2026 03:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131570;
	bh=abaxXIYlhYe5Qigk6l94qRjnL4/YYoYS7Gh1WNSa4Lc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LRtTpyYz+CFbBSn6vsz9tiqZFIDQpOXdbaqQRsclrU6a2xGa6xYPoXPcvMGA0ACwq
	 D15dtO8izP+G+FWr9lqynmAdchqfMFeHKGaTdjwLUdEGEsDD39kafJ913sPm3Nk00u
	 QddJ7pvo4eT+JQcLHbpvOnh8e54s1qN29lwb8GLENnbcYttlzDMQAWC+Aqp8F0fxB5
	 USGkT37GBW+FxkaNS4SVAGTY60MWlN9BQqk8oEpe8Rv9ngoAI/iyMkzcTMhm3qyUS9
	 WJO3VwjjTNtkvbg44TUSQIJkhclHOTSd/6cpaT7v6dYDKd9eQt16EzE88xYjJ7V8Rx
	 AVnO5SXeXAuEg==
Subject: Re: [PATCH 05/10] can: f81604: Cancel clear_reg_work on
 f81604_start() failure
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
Date: Sun, 13 Dec 2026 03:12:48 +0000
Message-ID: <179713156802.3133.17547772447516849723@kernel.org>
In-Reply-To: <20261211134857.3855305-6-lee@kernel.org>
References: <20261211134857.3855305-6-lee@kernel.org>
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

- [Low] Discarded under the series rule.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but every bus-off
  recovery adds another full set of URBs.
- [Medium] This problem wasn't introduced by this patch, but when
  f81604_set_normal_mode() fails, the error branch in f81604_start()…

--

can: f81604: Cancel clear_reg_work on f81604_start() failure

This patch adds a cancel_work_sync() of priv->clear_reg_work to the
f81604_set_normal_mode() error path in f81604_start(). The call comes after
the URBs have been killed. The goal is to stop a pending clear_reg_work from
running after disconnect has freed the device.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index fa14b6839e053..4c3e22110a190 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -826,6 +826,7 @@ static int f81604_start(struct net_device *netdev)
>  	ret = f81604_set_normal_mode(priv);
>  	if (ret) {
>  		f81604_unregister_urbs(priv);
> +		cancel_work_sync(&priv->clear_reg_work);

[Severity: Low]
This error path kills the URBs first and then cancels the work, which looks
right. Should f81604_close() use the same order? At this commit it still
cancels the work before it kills the URBs:

drivers/net/can/usb/f81604.c:f81604_close() {
    ...
	netif_stop_queue(netdev);
	cancel_work_sync(&priv->clear_reg_work);
	close_candev(netdev);

	f81604_unregister_urbs(priv);
    ...
}

The interrupt URB can complete between cancel_work_sync() and
f81604_unregister_urbs(). If it does, f81604_read_int_callback() calls
f81604_handle_can_bus_errors(), which can queue the work again:

	if (priv->clear_flags)
		schedule_work(&priv->clear_reg_work);

f81604_disconnect() then calls unregister_netdev() and free_candev(). That
frees priv while clear_reg_work may still be queued.

The commit message only claims to fix the start failure path. The next
patch in the series, "can: f81604: Cancel clear_reg_work after unregistering
URBs on close", moves cancel_work_sync() after f81604_unregister_urbs(), so
this race is gone by the end of the series.

>  		return ret;
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but should this error path also
put the controller back into reset mode?

f81604_set_normal_mode() can fail after the chip has already left reset:

	if ((tmp & F81604_SJA1000_MOD_RM) == 0) {
		priv->can.state = CAN_STATE_ERROR_ACTIVE;
		...
		return f81604_sja1000_write(priv, F81604_SJA1000_IER,
					    ier);
	}

If that IER write fails, the chip stays in operating mode and can.state is
left at CAN_STATE_ERROR_ACTIVE. On the -EPERM path, the last MOD write in
the retry loop is never read back either.

f81604_close() starts with f81604_set_reset_mode(), but this branch has no
equivalent step. Can the controller stay active on the bus, ACKing frames
and taking part in error signalling, while open or restart reports failure?

The next f81604_start() calls f81604_set_reset_mode() first, so the state
recovers on the next open.

>  

[Severity: High]
This isn't a bug introduced by this patch, but does every bus-off restart
add another full set of URBs to priv->urbs_anchor?

f81604_set_mode() is the do_set_mode hook. can_restart() calls it from
restart_work when restart-ms > 0, and from a manual "ip link set canX type
can restart":

can_restart()
  f81604_set_mode(CAN_MODE_START)
    f81604_start()
      f81604_register_urbs()

f81604_start() calls f81604_register_urbs() unconditionally. Nothing on the
bus-off path kills the URBs submitted at open time. can_bus_off() only
turns the carrier off and schedules restart_work.
f81604_read_bulk_callback() and f81604_read_int_callback() keep
resubmitting whatever the CAN state is:

resubmit_urb:
	usb_anchor_urb(urb, &priv->urbs_anchor);
	ret = usb_submit_urb(urb, GFP_ATOMIC);

So each restart allocates and submits another F81604_MAX_RX_URBS bulk-in
URBs with their buffers, plus another interrupt URB with int_data. These are
only released by usb_kill_anchored_urbs() at close or disconnect.

Events are not processed twice, because each extra interrupt URB on the
endpoint receives a different transfer. The problem is that the URBs keep
piling up.

If a bus keeps going bus-off with restart-ms set, can memory and host
controller queue usage grow without bound while the interface stays up?

If a later restart fails, this error branch (and the one in
f81604_register_urbs()) kills every anchored URB, including the ones from
open time. Would the interface then stay up with no RX or interrupt URBs?

Nothing later in the series changes f81604_set_mode() or f81604_start() in
this respect.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org

