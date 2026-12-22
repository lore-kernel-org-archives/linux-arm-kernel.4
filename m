Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7301A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzmoeLf/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt4AAr6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=; b=QzmoeLf/LCPkcf
	zQyrwwkb9h3qOaWGQ3X2HK+NGa78ywiFv0R88gye4io+q+2IulDcGM5IK9PgwNB6MamBS+XZmpKpy
	35w5Zc8th6s7JrjsoJP8EoAy2lRTtkOQcjf+uPWFXMd+XQIgQj8DP9cuaiARu9k9tTglpQP2CgqLv
	A2/3NJXqWc+TLgLns4+gs6LrFapVROqxa7tkZ4q9BPezC93GqgmP4hlbDtEIQrKjBMOOLLFrPcvct
	NWnIDWi7i5a/wLIzVjBjDIO7w295OIJkgJEygcczi1+E6sChiVXflVqlI4B4CEB7yA6Y/XFyP+eWc
	2ubFLv3sP9o50IOgXD1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYZ-0000000ASSZ-1EOM;
	Tue, 22 Dec 2026 10:57:23 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYR-0000000ASMG-1iIe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:57:19 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efce145bdbso350841f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937033; x=1798541833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=Qt4AAr6aCD35RhuDEQqF7AslozcEr4GEqdDaMmRIqJDXtZGBpG88SLJQhGG+T3aT6S
         5RsMfyhBG3C2gzDsDh9GNKXz4b0PKORgZQyerm1hEqpeVTfGEg72k3FZN3fqJJi1XkTE
         YHaz0kKqKDz5PGqDIBQBIAvrn2VAbJx6v3QQcEWs6u9vzFNrQtwMjVJRLLRbUkTlXRZh
         e9tQBNHWBg0tpi3nF+hz9APdSgFGMVq942sjOo97+Gh4HPP8tTUqZ56PSJiwatSyk8by
         zpp5wMfXapAliztf1/mFdOsAMG4sMrehsg+F4Xp+zUhGJdWpNULzp7So/uhsXHs2tp4N
         3rpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937033; x=1798541833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=v1KsW69zXlGcMaTCHi8lUhqxgIMeEWwljppTiMIwjHlxkhR3liisaEVCxwUZDLRKBN
         M02Z8sjHr/g/S5jdrP9m9Nb5DAFE3wzPWjIhYiswKxGz0gFTt1znVpgjNT/p1T6XzH9V
         dpvjr1om5+O2aUgvHEDKO7h1CNnc/jHzfD8JN0RwjIhTZ2EY2Qw1mGgmQh6/i8QD5m8c
         TpjWKvJh1AV9eceLyXo8isozWx7RPjUB1u6MXzlyLMiq9VMEEkjQR77BeiaN3tojjGus
         t/g8yEIyEmeNrWm3VTVTiclUJ4HaLkddTRSOT1PI+WiiIyWmhRqctO+bJWdL6smK3DdP
         LBkw==
X-Forwarded-Encrypted: i=1; AL+hErGBqGqE+3cMXjen0wfL4gD8yy78DshE2PHLNdNRK6Oyb/u+dqS41S6YiJWiXjMwj3d6WIhrrll2TMDWS6MtNuxp@lists.infradead.org
X-Gm-Message-State: AB4q+uH7VVQr57dsOo+GBlykUZ+CqGtTGaJmkxUArfHWBr8kQFziyBku
	5D1n2+RJtg1EaNb+ydMqdyCa9HigJ+dUAGKVp2nDlJv79qvEaZR9Uu5T
X-Gm-Gg: AZFdTZeQrzZgC0PXtIo2zLFgUgluCEM0JYKu9tHKtxr+5wfWCzio2kuBsllwW5OuRGi
	f2sxs59CqIu6P5vGUdz164EjG0OlfMkEncsYls2HTzAooOHzQnQxDuR7BzlIVTut2yMtdzW7oRv
	uOrzEf9jS7bHP5Q7gj32fl+2JEyZY2wa03JPMVmFXY1RzRaujhjLHFdt2HzGhwcljavZoCG47Br
	+R90H3yonROJMn8KWFtsHFyIdNe4GXp8/FMztWa7c6xPoDkbGLZmOKp+0bLOseF+zP0zYaYZMby
	NumNWeYN9bV3JpvsK8lpX0QYbKXmPCQqqI1vNCa94VjLoD5I1jTpOqzoyykr9nBHMpTkLTTAdSx
	dQlOSN/7MWPthRwYbuST1Zr/F2GYRlb82kA4ohJz57TVLDVF/0zNONt9g8oMPvC+p8vB6PU1C9t
	Agbag4k+mr8Dvi2Eej7LbWUtQFMxzp8j2MmQ/OqR0SV76vmeDn3u8w9gE0WNLxe8v+b12PbzWt4
	v4nfKOiHTu8EuKijhGmceDOp4+yNOurDeE2uOLANUBc8carU9N69qYSKX/QrVJWne1KhIR9Jck0
	XWoJaKd6gCiiAAiRLa4BiQ2Wta7CVV6d+bhPRgNxm5LmIjKxUCAL36BIkbJFyWMEdepq0A3j
X-Received: by 2002:a05:6000:2005:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4f00deefe33mr3046619f8f.45.1797937033506;
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v4 2/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:08 +0100
Message-ID: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025718_035698_14038095 
X-CRM114-Status: GOOD (  28.75  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver has no PM callbacks. If the interface is up during a system
suspend, the controller stays on the bus and keeps acknowledging
frames, and nothing stops the network queue.

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- cancel a pending TX request. Reset mode keeps it, and the controller
  would send the frame again on resume. The A10 and A20 have no reset
  line to clear it;
- put the controller in reset mode, so it leaves the bus;
- drop the frame still waiting in the TX buffer, and count it as
  dropped;
- gate the clock and assert the reset, as close does. The reset also
  clears the error counters.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. The clock and the reset are
set again on resume, because the CCU doesn't restore them after a
hibernation.

A controller that was bus-off starts again too, and gets its carrier
back, as the other CAN drivers do on resume. If the controller doesn't
start, it stays in reset mode with the queue stopped, until the
interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- start the controller again on resume, also after a bus-off, and give
  it back its carrier, as flexcan, rcar_can and bxcan do on resume
- gate the clock and assert the reset during the sleep, as close does:
  the CCU doesn't restore them after a hibernation. The error counters
  read 0 in the meantime (Sashiko review)
- abort a pending TX request before reset mode: without a reset line
  (A10, A20) the controller sent the frame again on resume (Sashiko
  review)
- enable the IRQ after the device is attached, and hold the TX queue
  lock around the attach (Sashiko review)
- not changed: no rtnl_lock() in the callbacks, as in the other CAN
  drivers
- not changed: resume returns early if the reset or the clock can't be
  enabled, as rcar_can does. On sunxi they don't fail
- not changed: the sun4i_can_stop() error is ignored, as in close. The
  clock is gated during the sleep anyway

Changes v2 -> v3:
- keep the clock on and the reset released during the sleep: resume
  can't fail on them, and the error counters stay readable. Drop the
  netif_device_present() check (Sashiko review)
- pulse the reset on suspend: reset mode alone keeps a pending TX
  request and the error counters, which raised a stale TX done and
  error interrupts on resume (Sashiko review)
- keep the queue stopped when the controller doesn't run after resume:
  failed start or bus-off (Sashiko review)
- call can_bus_off() after the device is attached (Sashiko review)

Changes v1 -> v2:
- use can_flush_echo_skb(), so the dropped frame is counted
  [Marc Kleine-Budde]
- on suspend, disable the IRQ, cancel restart_work and use
  netif_tx_disable(), like close does (Sashiko review)
- drop netif_start_queue() after netif_device_attach(): attach
  already wakes the queue (Sashiko review)
- keep a bus-off controller bus-off across a suspend: resume calls
  can_bus_off() again, so a manual or automatic restart still works
  (Sashiko review)
- don't read the error counters while the system sleeps (Sashiko
  review)
- if the controller doesn't start on resume, put it back in reset mode
  and keep its clock on, so a later close stays balanced (Sashiko
  review)

 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..f846293fa7131 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -57,6 +57,7 @@
 #include <linux/interrupt.h>
 #include <linux/init.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -911,10 +912,95 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	u32 sta;
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	/* Reset mode keeps a pending TX request, and the controller would
+	 * send it again on resume. Cancel it, and wait for the end of the
+	 * frame on the bus.
+	 */
+	sun4i_can_write_cmdreg(priv, SUN4I_CMD_ABORT_REQ);
+	if (readl_poll_timeout(priv->base + SUN4I_REG_STA_ADDR, sta,
+			       !(sta & SUN4I_STA_TRANS_BUSY) ||
+			       (sta & SUN4I_STA_BUS_OFF), 100,
+			       20 * USEC_PER_MSEC))
+		netdev_warn(dev, "could not abort the TX request\n");
+	sun4i_can_stop(dev);
+	can_flush_echo_skb(dev);
+
+	/* As in close. The reset also clears the error counters. */
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	priv->can.state = CAN_STATE_SLEEPING;
+
+	return 0;
+}
+
+static int sun4ican_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	struct netdev_queue *txq;
+	int err;
+
+	if (!netif_running(dev))
+		return 0;
+
+	err = reset_control_deassert(priv->reset);
+	if (err) {
+		netdev_err(dev, "could not deassert CAN reset\n");
+		return err;
+	}
+
+	err = clk_prepare_enable(priv->clk);
+	if (err) {
+		netdev_err(dev, "could not enable CAN peripheral clock\n");
+		reset_control_assert(priv->reset);
+		return err;
+	}
+
+	/* Start the controller again, also if it was bus-off */
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		sun4i_can_stop(dev);
+	} else {
+		netif_carrier_on(dev);
+	}
+
+	/* Without a running controller, keep the queue stopped */
+	txq = netdev_get_tx_queue(dev, 0);
+	__netif_tx_lock_bh(txq);
+	netif_device_attach(dev);
+	if (err)
+		netif_tx_stop_queue(txq);
+	__netif_tx_unlock_bh(txq);
+
+	enable_irq(dev->irq);
+
+	return err;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(sun4ican_pm_ops, sun4ican_suspend,
+				sun4ican_resume);
+
 static struct platform_driver sun4i_can_driver = {
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = sun4ican_of_match,
+		.pm = pm_sleep_ptr(&sun4ican_pm_ops),
 	},
 	.probe = sun4ican_probe,
 	.remove = sun4ican_remove,
-- 
2.53.0


