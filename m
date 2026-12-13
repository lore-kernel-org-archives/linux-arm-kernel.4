Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9AE606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G3ILeLMQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+glCzX8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UHZ4xJi7rV+G1tBaR0R7WlSL4VgWumAKVXzhPT8x93g=; b=G3ILeLMQO3VQwA
	2ZUhAIl1c4kShpwVLbDYgnjrOxdcf6PFLc57vciWrbhAk+AnNWG5EQONZimAmSl4+Jrww1WC48JPO
	G/9suHHGrUpSDxUhYyfp3ApxVC05yCJN4kh9RkELcpdUpHhMZSbPlT2B0UznLoTD7V/he6VE5Pj7l
	L84MzqbBkt0N2BgE+q1EAKWNYXDLgf++Et4E28bgsgwZDhj15OXQAaX8hqCB25M7L0/M8Zeq+EMhd
	C8HVafbMMs+PZG+jZpYRCzVHWEyG8mcP9/n8adWgmSjSD6xUPgHJn49R0kO1kMvNgYF5jcfNPuAqx
	Xg1y/3lwr1agI5TY4c4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnHm-00000005Qpp-0aQt;
	Sun, 13 Dec 2026 17:22:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnHl-00000005QpR-0g98;
	Sun, 13 Dec 2026 17:22:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9843940913;
	Sun, 13 Dec 2026 17:22:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B145E1F00936;
	Sun, 13 Dec 2026 17:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182576;
	bh=UHZ4xJi7rV+G1tBaR0R7WlSL4VgWumAKVXzhPT8x93g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V+glCzX86jMq/fb7WglYuFcTNs4XrUbGyXKqOlFvKuBJFuJItyH5ItamjF7sTZjPw
	 r45wQfIHU6lIZ/KNsUDYGEpXic99KYx1ayimef3K1mipmESaZS/lJE79i/WW5BaNqG
	 AIBvOcgf6TlS6tORr7xT/hkep0KaafbjZllkHJgXUwSmbNV8/9fFcwJZCqW6pdhSzE
	 QQnPycDeEN56K6m1y0M7MKZ2Bxkt0kVYMESJ6bJ0YZq7Vnb8FcFXUBPhVBVZyVcD7y
	 8iwsaa7TYQZ67kHYgbmtuA6UD8Yl6LCSstFfibzAa+BD6J/vno6crj2ajG3MAD8JC8
	 DLUYt/ITTqPGQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Cunhao Lu <1579567540@qq.com>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 01/10] can: rockchip_canfd: Initialise timestamp delayed work once in probe
Date: Sun, 13 Dec 2026 17:21:18 +0000
Message-ID: <20261213172231.3533738-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On bus-off in hardirq context, rkcanfd_chip_stop() calls the
asynchronous cancel_delayed_work() on priv->timestamp.  If
rkcanfd_timestamp_work() is concurrently executing and re-arms itself,
subsequent bus-off recovery calls rkcanfd_timestamp_init() which runs
INIT_DELAYED_WORK() on the active delayed work, corrupting the timer
wheel.

Initialise priv->timestamp once during probe via a new
rkcanfd_timestamp_setup() helper, and stop any pending work
synchronously at the start of rkcanfd_timestamp_init().

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Closes: https://sashiko.dev/#/bug/linux-57c7805f-a469-4fa0-8995-b51e7fafde50
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/rockchip/rockchip_canfd-core.c      | 2 ++
 drivers/net/can/rockchip/rockchip_canfd-timestamp.c | 8 +++++++-
 drivers/net/can/rockchip/rockchip_canfd.h           | 1 +
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 37c1c22c40c9..3d9ef1bc0aa5 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -929,6 +929,8 @@ static int rkcanfd_probe(struct platform_device *pdev)
 			priv->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
 	}
 
+	rkcanfd_timestamp_setup(priv);
+
 	err = can_rx_offload_add_manual(ndev, &priv->offload,
 					RKCANFD_NAPI_WEIGHT);
 	if (err)
diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index 72774cd2f94b..85562fa8f097 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
@@ -37,6 +37,11 @@ static void rkcanfd_timestamp_work(struct work_struct *work)
 	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);
 }
 
+void rkcanfd_timestamp_setup(struct rkcanfd_priv *priv)
+{
+	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
+}
+
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 {
 	const struct can_bittiming *dbt = &priv->can.fd.data_bittiming;
@@ -46,6 +51,8 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 	u64 work_delay_ns;
 	u64 max_cycles;
 
+	rkcanfd_timestamp_stop_sync(priv);
+
 	/* At the standard clock rate of 300Mhz on the rk3658, the 32
 	 * bit timer overflows every 14s. This means that we have to
 	 * poll it quite often to avoid missing a wrap around.
@@ -73,7 +80,6 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 	max_cycles = min(max_cycles, cc->mask);
 	work_delay_ns = clocksource_cyc2ns(max_cycles, cc->mult, cc->shift);
 	priv->work_delay_jiffies = div_u64(work_delay_ns, 3u * NSEC_PER_SEC / HZ);
-	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
 
 	netdev_dbg(priv->ndev, "clock=%lu.%02luMHz bitrate=%lu.%02luMBit/s div=%u rate=%lu.%02luMHz mult=%u shift=%u delay=%lus\n",
 		   priv->can.clock.freq / MEGA,
diff --git a/drivers/net/can/rockchip/rockchip_canfd.h b/drivers/net/can/rockchip/rockchip_canfd.h
index 95bea9bfd8a2..dabd0ca9e692 100644
--- a/drivers/net/can/rockchip/rockchip_canfd.h
+++ b/drivers/net/can/rockchip/rockchip_canfd.h
@@ -551,6 +551,7 @@ int rkcanfd_handle_rx_int(struct rkcanfd_priv *priv);
 
 void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
 			       struct sk_buff *skb, const u32 timestamp);
+void rkcanfd_timestamp_setup(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_start(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_stop(struct rkcanfd_priv *priv);
-- 
2.56.1.987.g2ec0ab4260-goog


