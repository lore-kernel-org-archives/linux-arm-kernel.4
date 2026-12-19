Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBB1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BzGwqcYy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz/d8IC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=; b=BzGwqcYyRGC4lZuNbpeVZP4Jvb
	A+FdHFTGOKxxwjQyeKYAylY+101coW+TRdtf9GwKgjtRz3Ivx9U6QKrAulfuaxb/TNdh4C1WyFe5e
	r7+oi6RrT4QUDoRWOi3ValTgVxFm97X5mqOTGaLIqrMINjbqfX32bg4uFEsKLmv14ftWdd/kCm9Sc
	RgYck1ZKvHpg6hFp40zXfPPAWKH6aWOToGLVn6bslFkdIrNgEVK7dzwON2OkWruQxC85eZBC0Ee81
	SQkPVoKGfMqwn2duhfTIRj3XrthZkYihcev82yRPeEd+uINtRKAPheE54ZcXFDuj4Gb1rKQy5wMAW
	tZlya/tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xey2F-00000005AOY-2A5k;
	Sat, 19 Dec 2026 17:15:55 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xey2C-00000005AOB-0FA2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 17:15:53 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so16823015e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 09:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700550; x=1798305350; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=iz/d8IC7ItJO1q57FzBD+7aAsNXDQc2jptauHLUK+xImh4AIrmU5sZvliyBsuGMO9R
         5HWEcKRH4W5jsGoKVfg+bD7EGTI+EiWrS9xfA4GHt/zH4wXlHaR+l2Fe3dHF/nvBjsZ1
         8hihs2QXm3adQixsxFkWldMvtBAoRF2FwdCz19O7qwkDiS9fjYyzXGuEvobJpWUJtPES
         yXm8JlByY4ODis/HBGHJJz10Nug5GKhO3o2sMwW6s5GanUiNFF+69c/z4xGp0MsFdAWd
         4Kg/7c65hRV8SvP7rewR8aNAel8WPcp5JqOYkTRM95kz+5PaxP8GIK3VkMkealG0wwgA
         GUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700550; x=1798305350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=IpzRjW2cTxdejL0l60K9D4c1PmZpXNP9LRZ7MrwhTH8yA1pN6VEY9j6xA3ybIrkaUf
         CKbI5kXzpJEWaLtlaU+quf7aiz41uFKok6CcHrAhhl0eZb6ZMTlimHEeVfBxDJbtDhiZ
         +aY3XI/Q+hfDbP+6u1tIljJh/Ibgv2OJX8eMdZGGBD/Wm+JBOzV/d581bQtgcY/E8SZX
         hh+m2x5e9+qGlyKGecaLPf4wVvyjD94f9GBmm8lab0aNjP0TAOlGNCcLBl9jt6YQiF7Y
         0g43ZG4etEfJQTT8+0wR7Y8f7wyDF6laYmaGurKfRRsetpcf43lZV83gR+/gFf423zST
         AN2A==
X-Forwarded-Encrypted: i=1; AL+hErE8mIFCJ83epPRYbFnBsEY0qPb6/SPJ0U7nZkSiOJGEl8r7iWyh+U4JCDzmppoKCkK24b3MdJLddgzAh0+KGG6V@lists.infradead.org
X-Gm-Message-State: AB4q+uFeIBUpI0WwjG7cCt4oigELuSwSLiYiZRgFo/ndkKb4MGiLGKti
	WrAISFgzVYPJk9igAAg+40VUUgIAVbkgAF9gIVspqHH1e1bKy4p6jjlvC/SVDTnQ
X-Gm-Gg: AZFdTZc+2qbhpw/Rw0Kpuuq5cKlKwUvrfPSdEN6vj6vC1nN1Kp42DtABRTes9aqlXon
	Wi+atQv8Xjp7HZWRJSmuirouUWEHemnE7U9aEJTZnuonb8v90bCPshmzzqyFPeDhPbzTJppF+hL
	W0knNU2vOkjl+hTnYL2ScfB4yRj9oLtwwYe1vlVO8Kodpf3BkfAfa834l5r82YNRY3YH2A3n2q8
	g9CqUANuXAXxbNHLUs9ohExwN4KE4Ga2ARoNBhMSSOcGazidQHBKYZT470vzqID5kBfMUQiZo35
	rkcD8Dlb+MNb6a3tXlpHzEJxdCLpgU0myisqdNCb/nOdlssQ7sqYx+oWfNVlFkcwHvrdvX2bJDT
	fya932jKMVBgaMQtXezp1PT6K6qbSGYCV/GCj5G7zpwKq4umQ5f+Bg+9XojnJ8OMq6UIVWdL9KH
	f2xGV6woWklGfK/0GBhOIeg6LZflTKAUVAQTQn4tKUtootynZev26V/KwgHo79spGlAqYyzS/wS
	gypNVz1Q/8SI9h5Ta4lsK/1esEqbW6zAEh4Vl0NYaD3uBM4UyQ/mD9J1BWORKg/Ltf9r35kOlD0
	SazGijalvmjIf+hFMkY6PX8wJiWqmXhDrWGmoOilyFDHIRWgXuEYrqEp/8mD5swDk/iBkIn8
X-Received: by 2002:a05:600c:a010:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdb2557865mr36902055e9.18.1797700549859;
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm38174735e9.4.2026.12.19.09.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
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
Subject: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:15:47 +0100
Message-ID: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_091552_162462_ED414064 
X-CRM114-Status: GOOD (  16.53  )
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

Add suspend and resume callbacks:
- on suspend, stop the queue, put the controller in reset mode, gate
  its clock and assert its reset. Any frame still waiting in the TX
  buffer is dropped.
- on resume, release the reset, enable the clock and start the
  controller again with the same bit timing.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/net/can/sun4i_can.c | 66 +++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..227d0e7bac98a 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	netif_stop_queue(dev);
+	netif_device_detach(dev);
+
+	sun4i_can_stop(dev);
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
+	can_free_echo_skb(dev, 0, NULL);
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
+		goto exit_clock;
+	}
+
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		goto exit_can_start;
+	}
+
+	netif_device_attach(dev);
+	netif_start_queue(dev);
+
+	return 0;
+
+exit_can_start:
+	clk_disable_unprepare(priv->clk);
+exit_clock:
+	reset_control_assert(priv->reset);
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

base-commit: 018bd271a2e3edce570ac5f9f36f2ada7ba3c1c1
-- 
2.53.0


