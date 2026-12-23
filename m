Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC338606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/CrxtKT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bictCcvs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/xfcVkSSJj62DJBvp2DPK39ySLiOUlOnaoHm4WDtkE=; b=d/CrxtKTwvOC9P
	bLDK53b/ZBWDNMGu6iycbxxXr4d2rpVbX/HKdxF27VMuzP9nMU5l9vNBzWVO8X6PNm23LBpl0aCWw
	ul9Mz6zPBRI/2rLyIH5Dm8NZysX4rGomMR2EtCtlMUWrFmFEtn0J4t1wz+l3pDL5HgZX7EBx8Q/dn
	6gfMTEeAEAA4LahSdbXZgAG6ecJqLBS6ceW2YZ7uWkDICZaQ9v9he1j8ln3InV/FzM0HmoxL64pAI
	S/4ogJtBMA55VgKxNwBt88F+G4LF1YxlKk0wBKp/ubIxH3H/Ruf6tO+Q8+2Q4M0Bvm8+tgA9NS8Kb
	mAhgED5A5R6QOtg9Jeww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNRC-0000000DeIk-3xfj;
	Wed, 23 Dec 2026 14:35:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNR8-0000000DeHZ-45PG;
	Wed, 23 Dec 2026 14:35:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C94CB61160;
	Wed, 23 Dec 2026 14:35:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EBB1F000D9;
	Wed, 23 Dec 2026 14:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036525;
	bh=r/xfcVkSSJj62DJBvp2DPK39ySLiOUlOnaoHm4WDtkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bictCcvs6PynEoGdUsqbjKMxqgHZUGLS87OFqzqPFkV7CGlHs6yCYzCNcP9w0k5Ct
	 mDrH7LnFZqulAWyp5z6CoPQaooOmfPtub//uV73P17ahRKMe1S6TJb7T1BaykJ7qLp
	 +dPiulfx7bUp4OTWla0ItPFbeZsV0Ov1kcnp06+gdWuYcRG148Pr70abc/CpzLZRK5
	 T3LI0v6DIp80tqsb7WpkXvnBv9WYxzn9mU+n6X9opZe6PbaYGlCE2TJvWDVdENvFeb
	 895ZhUkW5frcJYNXDs3jc4IDez4q9cCD37hH7H9XZGV/Fm64HfMUnmoxvXIcvZ2AZO
	 SL9yieCz8r7aw==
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
Subject: [PATCH v4 01/10] can: rockchip_canfd: Initialise timestamp delayed work once in probe
Date: Wed, 23 Dec 2026 14:33:46 +0000
Message-ID: <20261223143500.2034586-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On bus-off in hardirq context, rkcanfd_chip_stop() calls the
asynchronous cancel_delayed_work() on priv->timestamp.  If
rkcanfd_timestamp_work() is concurrently executing and re-arms itself,
subsequent bus-off recovery can read the timestamp register while the
core and APB bus reset are asserted and then run INIT_DELAYED_WORK() in
rkcanfd_timestamp_init() on the active delayed work, corrupting the
timer wheel.

Initialise priv->timestamp once during probe via a new
rkcanfd_timestamp_setup() helper, and stop any pending timestamp work
synchronously at the start of rkcanfd_chip_start() before
rkcanfd_chip_set_reset_mode() asserts reset.

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Closes: https://sashiko.dev/#/bug/linux-57c7805f-a469-4fa0-8995-b51e7fafde50
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Move rkcanfd_timestamp_stop_sync() from rkcanfd_timestamp_init() to
   the start of rkcanfd_chip_start() before rkcanfd_chip_set_reset_mode()
   so re-armed timestamp work is drained before asserting core/APB reset
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/rockchip/rockchip_canfd-core.c      | 3 +++
 drivers/net/can/rockchip/rockchip_canfd-timestamp.c | 6 +++++-
 drivers/net/can/rockchip/rockchip_canfd.h           | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 37c1c22c40c9..cfe635d36e22 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -264,6 +264,7 @@ static void rkcanfd_chip_start(struct rkcanfd_priv *priv)
 {
 	u32 reg;
 
+	rkcanfd_timestamp_stop_sync(priv);
 	rkcanfd_chip_set_reset_mode(priv);
 
 	/* Receiving Filter: accept all */
@@ -929,6 +930,8 @@ static int rkcanfd_probe(struct platform_device *pdev)
 			priv->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
 	}
 
+	rkcanfd_timestamp_setup(priv);
+
 	err = can_rx_offload_add_manual(ndev, &priv->offload,
 					RKCANFD_NAPI_WEIGHT);
 	if (err)
diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index 72774cd2f94b..2be030f857ff 100644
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
@@ -73,7 +78,6 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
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
2.98.0.rc2.307.g244b56dba8-goog


