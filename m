Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E63606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 08:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIPKFWs4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkxol0nw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=; b=AIPKFWs4dtGfK8
	3KH7ILz39Tw15tv2xk3q6o3G3KkSNkxA6tAMSa0tuA1SyNuJZZ13C5guX5YqWsGCckMdTOSCpUjUx
	ClbkLT+raytu6UkEuCTY8I6ndQLM0UTfs3vrCXG5xWs0Je52lq8DyDLoadl750yG6PyEBGLI9d51A
	NQlrsGgrhT5U4OvTKchIwkn0QMmta9mjQCGlTfphaUHxUnR2S/cJBGDmgKyj+xhuUZtHU7CP7RiZz
	ZcvL9PMyppV0EaC6w78KjewLcafJmJ4T8TV10jMD3+kxJgedxmdNeyx7C9wTRSj4iq8kowAO7hqvz
	bKyrA9lM/86R9mRClQlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCXA-00000005sNV-3N05;
	Sun, 20 Dec 2026 08:44:48 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCWv-00000005sKb-18Ld
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 08:44:34 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso30935f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 00:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756271; x=1798361071; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=kkxol0nwMAIW2JLNMf+7RttloEi2TMh/cDl1vk/zvxyb7HZ4M6oS0Q/nOk6bxMLp9k
         W+KgQ+ovI7DBTGrBY2V78+8Oxi48wOElUFoLgbf4Ro5maOFQdNn3m1N/PJoB2r3a6YXo
         dAozz6FZUVaJn+QejMcx3bgLlzw9lBUOppjpnc2mdBTpnr7gRgLy5rPThkEpB8r7hPiN
         TnAI8KnDKttRG/2YOcPmOLdgSbFtl2cZBjKJE+5w9vBmebjVVux3YIdYREu92JrLKrSb
         oU7SqSjLJb2RRCs3efe84CRyXBWHhhsSibFcg/9h+rDcLKk73h06SssUHp3zvqtSd9N1
         lo2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756271; x=1798361071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=kDpSYkGsjqYbH9gLVeICyh9/vop6twIAOnpwPWPPQLaMH+PSAXQbq+7eqI+adJ/gW0
         uAlxbiPY2eDwD5JxQPZ4XlodUXhkVkuROcSwobzMcQt1/Xxp8fbMV+NHvqxnwQWmiCn4
         RJPwfOlDOCZ2ETdIw/ctjqWD+nW72fFpP1cZk1sAg0dxt6L7yiG0l1f85nrzzAeqyeRR
         dumiu5UznAqNKNNciRuATfBhzdooO4pGDpM0+GeZ7BI0ikfk6wFgBFEWcmU8OVIzmQ4f
         pPsiQr5w99B0uUWb3pWHbY7Wldejast8Tn0M+Vby/5z9VFpXCNcA0bbq+Qf+z84gHr52
         nkPA==
X-Forwarded-Encrypted: i=1; AL+hErGxQZ9NecBnF2Ypu5DNejamC/2O2NNjlZ950J50uIwgHe1IcpP5G9ivJ27/Vr+oF/YBOcnlLQEGd7sq5rMoY81q@lists.infradead.org
X-Gm-Message-State: AB4q+uHmX/QwUitGnaB86MDWLYUbfParV1sWM3I8Crg8dZYUUQNh+X+J
	stj4vQeCkgb5raIn9fxAYYGdXxqgHN7L4jylAbEBUnckmqi1roVG0teu
X-Gm-Gg: AZFdTZc0/o/74tsFJHxs/5Exq8CuwYDnhtqT7CN2xDTZrPBc9F6PpU9mBDC7aXgfRtz
	0138Z39Qc5H99dryACGAYlZHMLGCfvaeYZiACYJQmZzdXlyhV0n/hH8jv1HMb/4AWTwNZ/MGBM/
	3YS+yB3MPD18nhOcpPB04KFBJy8Nf0Rjo0qvL7XRsNraqdOKBJ45lyjp5qDI1s9c1+Y3+T6HhNc
	Qm146JG3QitwxWtSbJmnZHyKyVNm0n1DQ67qQGIM/+eD3M12YvB3eR6rowd8Krant4Ta3HiBnIn
	Wex+ocTABV/BkO2W1iXIhcFd1vzmYssYzQpd1kH+/RtZVBaAn2+/MpfMM3vA09x3TBYwJg2cD72
	Sf8QFPdaf2gG30FizqQwz85PWDzHoZ3KRUOVEOMb+uZ4gf4/9JppTVvRaAckx4+Vd8X+asgSNB6
	QMlKwCoCZi48U46MzxMhqVfD1yG3fcMSZ8fTw5N74O59CdQULcngenVajHNSXZY/4rXDSVWwd0E
	hLlpASLivTS0EXYvhBVOBqYN8OhtsL5JgGZjpLAxaYTp0YrrE4JQPDaIF7sfPaRilGd7S8JF8CA
	kuvdS+Y6ip3s1diYvWtERV1jWPvwayBpBjg7+R8Np6QiEwG1WYWz0zG4CFGljzdHLx/zVJny
X-Received: by 2002:a05:6000:3c8:b0:492:820d:1e with SMTP id ffacd0b85a97d-4eee3104f37mr6474996f8f.11.1797756271241;
        Sun, 20 Dec 2026 00:44:31 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:30 -0800 (PST)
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
Subject: [PATCH can-next v2 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:26 +0100
Message-ID: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_004433_334501_4292F39A 
X-CRM114-Status: GOOD (  20.77  )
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
suspend, the controller keeps running with its clock on, and nothing
stops the network queue.

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- put the controller in reset mode, gate its clock and assert its
  reset;
- drop a frame still waiting in the TX buffer, and count it as
  dropped.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. A controller that was
bus-off stays bus-off: it waits for a restart, as before the suspend.

An interface that is down is left alone: it is already off.

While the system sleeps, the controller is in reset: don't read its
error counters then.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..aafc9108d0b63 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -312,6 +312,10 @@ static int sun4ican_get_berr_counter(const struct net_device *dev,
 	u32 errors;
 	int err;
 
+	/* The controller is off during a system sleep */
+	if (!netif_device_present(dev))
+		return -ENODEV;
+
 	err = clk_prepare_enable(priv->clk);
 	if (err) {
 		netdev_err(dev, "could not enable clock\n");
@@ -911,10 +915,79 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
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
+	if (netif_carrier_ok(dev)) {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	} else {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+		can_bus_off(dev);
+	}
+
+	enable_irq(dev->irq);
+	netif_device_attach(dev);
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


