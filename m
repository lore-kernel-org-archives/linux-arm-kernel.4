Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F7F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBVc1Hea;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZvkPq3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=; b=iBVc1HeaedNWCe
	yg5nQDpr/2q7zIVOtZHAM6hFOBn0UatrekXGANZRUG1fMHE6ssYjTH4MwMEg1YU9kR2tPOg9UK63X
	u+7zUdI7vi4MW0CRcKua83ATw7Yf4DkvCU89MnbyPXHhQYrBRcyjkxQJRJjbJZcpoN5B8HSQUG5OI
	WwhASFf8nTe6whdd/WeBWQouZkJmL6ODMkzvDV/QeEzqKswYHsMMUOh1VSSKryv7/e1LA9AzwvZBp
	sgrr1mix92gHvWTDb0D5l/NTvmsNw7i7EYMRwLREmpQN3K0u1P+NchcFNgBYqZQ34TVLcYMOSbOFA
	AfH3LkrjrbM1rWftanZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZP-000000065Zn-133P;
	Sun, 20 Dec 2026 10:55:15 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZH-000000065X5-3c8J
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:55:09 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so14694485e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764106; x=1798368906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=RZvkPq3u8g1WLTSTPWpc2wi6tFEllJvu58SZbVFeeJgIbb3/Rf1e2HAAu/ljG0dsHb
         v9d9akCjFyOGsKb1bNXE3cxX9v48ZXfNrH97IfMGiWWgeSKMxNF1DM20T/No7CPm+um8
         0cuFb5aD05OQ6sfNRyK7vmIkd9mPpjhsxtk4j+CLtQLO5AQtYfJ3z/E6403pimGyrsPG
         xJQOGF3d9sx/0vZqILN+Av8oplJYXDHAe8E04hxp2s0qkUJjRJmFtkOExANPV0uDHBaw
         h0Ur/+Qrass9Ia9HcihDhYxg3R3Njp0tIkyHfokN/Sddt3I6Rw7avcWT2RwP+Pls85t0
         uTjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764106; x=1798368906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=tZSdgQGaIYtoqy3uzuaKFtFkdTZxlQ0hq+id+n34JH/BE7AooV8shNdNMxSdM4V15R
         2C2HQ81n8FpC97wpn5lgkN8G3AIX/VjRuTy2BRSfFMVx+UxdY35RiIjAmVYQw6cvRXWV
         9TcJdTP5NGLAGboaazTpvI0+DzlZPc2Ni9vh+/Vb0QucPaueeEywfMPUmKg/kesxa07a
         yxmR+vRYdVeWrhF7H73mXVXqCB26gg6ukz5/kQqzdx+XgAInboi/npe4YLzl1DAYzqCR
         bvmpTh5vJTwKgy0MTUxZY/9mnmbBsf6lLjsi090Ira3raac79HFmC0Y4xtiOk8DO8NM8
         NhDg==
X-Forwarded-Encrypted: i=1; AL+hErEgQcXamwQlxMKQx9M9M6i0yqdGBGy+AlhW+ZOdT1gsP3B8XwOKmsJiFEMJaY4EfP3xOPDxxvSeAJkCF6j/FBop@lists.infradead.org
X-Gm-Message-State: AB4q+uEB8pqyToc8AJLiPlcshK4mMpg8SPYpzJb229eKVcAU74hgRW+4
	DZz6omzQRh4FzNsgANt/94MBZNyRkVffgD6c/mjuQKR5+G1CvBZeVSDEc0LfG0D7
X-Gm-Gg: AZFdTZcBvb8Drj2MvA7sE7nBnZ9f/VMqr7XBRATrZv+wEV21M8ar6vgHSw7wFZTlcy4
	DU8zCW+BL/2gBVH5LQQKJ7ERyMb5oM1qb/74kQoDMGwXBqJI1l7mUlCg0+VF0t0MJOId1Ek9hWl
	NP67rI+VLJQ1jpAwwCh08Es1y5Azc3Rw2AxwfJiOEBhMyESpyRWQqmncEHG0QUyOPxPiWjY80h0
	iKpnQaAF8sWXI0EIMOqBhdjoI4dV9Vf4LrjhqWQvn3gj2/SaZo/H+AjaRgFwAot0aYWMl7hLrv1
	d/3CY4W37GFiIRehm1BWEa+Hb1hWS6rirfOTg3zPE57D0fHxhcoZLKSLAo6PmtLIqWUQNJRbLGu
	yZwjp22g1CkXKkytPzJQl0uw5nbPCPdUdX12/Zfsu9oQzXbC3ZkjnpfpLxXy/E2JcJLdpCMg0Zw
	5zXghWUhi/ptPcx3LDYO+qtG5V7bge7Wql0Z1jrUkopqruHXxK0x1qHK65AQTvSTQBeqUzPwbrC
	DED8mzEcbqu1zBl4gyI9DZ5mOAHkPG7kMpwY0KSNfl0y3Qa1nv3Hl5WUIbMhr3Dsn/qNlqVM+E6
	hTThLl4Unmrf3Tq7fpwp1q2vGjz+7LNsK1T0M3sJpLZSo7u7kqaXRFFb/UV4BL5M/s0sWhCv
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr86925805e9.7.1797764105894;
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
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
Subject: [PATCH can-next v3 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:55:01 +0100
Message-ID: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_025507_950593_E56EEDD1 
X-CRM114-Status: GOOD (  25.03  )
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
- put the controller in reset mode, so it leaves the bus;
- pulse its reset line. Reset mode keeps a pending TX request and the
  error counters, and on resume they would raise stale TX done and
  error interrupts;
- drop the frame still waiting in the TX buffer, and count it as
  dropped.

The clock stays on and the reset is released during the sleep, as for
an interface that is up. So the error counters can still be read.

On resume, start the controller again with the same bit timing. A
controller that was bus-off stays bus-off: it waits for a restart, as
before the suspend. If the controller doesn't start, it stays in reset
mode with the queue stopped, until the interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..2879927aac210 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	sun4i_can_stop(dev);
+
+	/* Reset mode keeps a TX request and the error counters: reset the
+	 * controller, so it starts clean on resume. The frame is lost.
+	 */
+	reset_control_assert(priv->reset);
+	reset_control_deassert(priv->reset);
+	can_flush_echo_skb(dev);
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
+	bool bus_off = !netif_carrier_ok(dev);
+	int err = 0;
+
+	if (!netif_running(dev))
+		return 0;
+
+	if (bus_off) {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+	} else {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	}
+
+	enable_irq(dev->irq);
+
+	/* Without a running controller, keep the queue stopped */
+	netif_tx_lock_bh(dev);
+	netif_device_attach(dev);
+	if (bus_off || err)
+		netif_stop_queue(dev);
+	netif_tx_unlock_bh(dev);
+
+	if (bus_off)
+		can_bus_off(dev);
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


