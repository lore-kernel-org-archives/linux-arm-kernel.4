Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0399360A3807
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q332V7Cw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaQX77Uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=udUfd4pEKfTG8vNmeh44q/ul+aTUW+0uEqbXrABw7Hg=; b=Q332V7Cw+EFvxfcfrNSLtP6L9w
	WD9aBUqEW5EzVxyPLGO2YmIHbmbBqKlvIsd+oLFcCDA7uUhCeKBzOsQom0TilPQsZam/m1rOAkeG4
	DdQ3zYYMydnJJEIBaVlOmvntemwHbtb4zRVyiNgX6DOUkouv8O6v92Ym66cmefjZE4FkNqjQABgGL
	YlT+EE6aRqndjOBLuF5/jyj/1lCUJ4qVMB70Q7f52N64Ve96tXaMzFkbnaOq0TRAyhLkC0+2pEIss
	PCl1a5mfMoMuxGfuLjQVFIFg2ojz1JC6MitvOWKFfp0NhVLdraBLrh3tq4FTGEV1N/AJrkdEU8EhX
	CRm6PimA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNf-0000000CBsc-1kSt;
	Wed, 16 Dec 2026 03:08:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNZ-0000000CBeA-0dui;
	Wed, 16 Dec 2026 03:08:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9704A6266D;
	Wed, 16 Dec 2026 03:08:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390512;
	b=S7N/cJEtp5LZDvos/blm8Pg1qE3KQIrqY1+kfb9T5tv0e9RB53Es9suz+ucET3QYvp3B
	 ZsmzIDch3FZpnhLlp93kZya/aWp//e4SPpk+q1ug6Mc6oSK2dIP/96o5+W4NJlB0G1GXs
	 3K7hwt5tfhic3MrssLH+8L07DX1PvBkE8YzY2PZFGMojZ+EHABKNbSkjY7AGwvVeETRUN
	 MYuEsJH/+ey2f2kTZLcACP45MrAF+4pUGrB3TauQOPLcpv/6/SvX8DVjuwOlml+qBwK++
	 LEM3V2Npg5X1nhCVRLXiQoMlDj7ZdTyD0Zd/ZqUZXDLkS3nqdn/oJxaUs94Hz1Q4UEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=udUfd4pEKfTG8vNmeh44q/ul+aTUW+0uEqbXrABw7Hg=;
	b=gs79STH7nTi2EvGoJSduBiELN2f06zramwVWPOfUm3q7nsRixDJAVBV4b21CYdQEJjXL
	 ovkQcfLAkycQ5wlHeVGh1jaq4ogJXczTORu/oSwdGYfZKaLmJemhfTLvjNpau8MNIvB1l
	 kAl2roNYACqGeQay7pIjlr9FjY0jXQ+3TePjJpbIx0BZy1XG3BjKanSa9M8kSZdAbS3sP
	 hfh4j6XYDPm9K2zypIFxbxLARUeBlPUAOKrfYx2Yfq3h3P60I/vq4dHC2Ep+Py1BSvP3e
	 gzm0k/3MxXXBSUaRZCxpTvDpegGt/J7/1xYP45u6JN5oCsAm97hgKFCi+AFDLYVHLZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9264D1F01565;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390512;
	bh=udUfd4pEKfTG8vNmeh44q/ul+aTUW+0uEqbXrABw7Hg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XaQX77UvF+iyrraENIsSJTOmDAOkUPwqC34iOXbnWCkEl+znbkdsMWZItD1l7V/tc
	 F8KRP5cjXUYshCFBaVvQyywakg+Ff7kFMPoJAPvIfFiOYhfl9gjSV5MmSmpO95+dex
	 CF/KsGIzLJleWhXsF+d96UCJqXgYtme16O9S3srht/LgXRGf7BtyC2fhQUvO59auVG
	 Wi8xt/pJMPRVkp3TTmi3pY6QOSHFPwYlAHDlL3BQIiveKJItcBFHlqUxeUebNOf5JK
	 9gOJWxmfcTYYmofGTFR5BePuHSKPxSJFseWYmJO3OMdqEh8wM2icWhnc/IToP+oBrB
	 ImNgB69L8GRYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51BDD5448F;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:29 +0000
Subject: [PATCH RESEND net v10 09/10] can: rockchip_canfd: prevent
 timestamp work from rearming after bus-off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-9-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de, 
 Vincent Mailhol <mailhol@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: linux-can@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=4527;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=ABn0bK96SnI2Q5RbNGlu+ciN/arLXrOc0lqa+p83K2o=;
 b=L/wWFcU+18EA69XQUSNrgXojZmMmsDqF9YsmI5BKWNRnswiy5GI6imgSG9EKwH5AWeNKl/D6N
 yfJV82b6WQeBXsHccdAGPQxgg6l7GH8B3e4AoW3iNr4CPAoyeb1E1Am
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

The bus-off IRQ cancels timestamp work asynchronously. If the worker
is already running, it can requeue itself after cancellation and keep
polling during bus-off, causing unnecessary wakeups and counter reads.

Use disable_delayed_work() to block requeueing on bus-off. Initialize
the work disabled and enable it after initializing the timecounter.

Keep the active check and counter read under timestamp_lock so stop
waits for an in-flight read before the controller is reset. Use the
active flag to avoid disabling work twice when restart or close follows
bus-off.

Keep workqueue operations outside timestamp_lock; the IRQ and restart
paths already serialize start and stop. Synchronous stop waits for the
callback before reinitialization or clock shutdown.

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v9:
- Use disable_delayed_work() to block self-requeueing, with balanced
  enable/disable calls across repeated stops.
- Move worker requeueing and initial scheduling outside timestamp_lock.
---
 .../net/can/rockchip/rockchip_canfd-timestamp.c    | 30 ++++++++++++++++++++--
 drivers/net/can/rockchip/rockchip_canfd.h          |  3 +++
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index ad582afbbd68..7c7b95343aa8 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
@@ -30,18 +30,26 @@ static void rkcanfd_timestamp_work(struct work_struct *work)
 {
 	const struct delayed_work *delayed_work = to_delayed_work(work);
 	struct rkcanfd_priv *priv;
+	unsigned long flags;
 
 	priv = container_of(delayed_work, struct rkcanfd_priv, timestamp);
-	timecounter_read(&priv->tc);
+	spin_lock_irqsave(&priv->timestamp_lock, flags);
+	if (priv->timestamp_active)
+		timecounter_read(&priv->tc);
+	spin_unlock_irqrestore(&priv->timestamp_lock, flags);
 
 	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);
 }
 
 void rkcanfd_timestamp_work_init(struct rkcanfd_priv *priv)
 {
+	spin_lock_init(&priv->timestamp_lock);
+	priv->timestamp_active = false;
 	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
+	disable_delayed_work(&priv->timestamp);
 }
 
+/* The caller must quiesce IRQs and timestamp work before reconfiguration. */
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 {
 	const struct can_bittiming *dbt = &priv->can.fd.data_bittiming;
@@ -93,17 +101,35 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 
 void rkcanfd_timestamp_start(struct rkcanfd_priv *priv)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->timestamp_lock, flags);
 	timecounter_init(&priv->tc, &priv->cc, ktime_get_real_ns());
+	priv->timestamp_active = true;
+	spin_unlock_irqrestore(&priv->timestamp_lock, flags);
 
+	enable_delayed_work(&priv->timestamp);
 	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);
 }
 
 void rkcanfd_timestamp_stop(struct rkcanfd_priv *priv)
 {
-	cancel_delayed_work(&priv->timestamp);
+	unsigned long flags;
+
+	/* Stop counter reads before the caller resets the controller. */
+	spin_lock_irqsave(&priv->timestamp_lock, flags);
+	if (!priv->timestamp_active) {
+		spin_unlock_irqrestore(&priv->timestamp_lock, flags);
+		return;
+	}
+	priv->timestamp_active = false;
+	spin_unlock_irqrestore(&priv->timestamp_lock, flags);
+
+	disable_delayed_work(&priv->timestamp);
 }
 
 void rkcanfd_timestamp_stop_sync(struct rkcanfd_priv *priv)
 {
+	rkcanfd_timestamp_stop(priv);
 	cancel_delayed_work_sync(&priv->timestamp);
 }
diff --git a/drivers/net/can/rockchip/rockchip_canfd.h b/drivers/net/can/rockchip/rockchip_canfd.h
index 07fc5bc605df..9fa0327b3e74 100644
--- a/drivers/net/can/rockchip/rockchip_canfd.h
+++ b/drivers/net/can/rockchip/rockchip_canfd.h
@@ -477,6 +477,8 @@ struct rkcanfd_priv {
 
 	/* Serialize TX submission/completion with bus-off and restart. */
 	spinlock_t tx_lock;
+	/* Serialize timestamp work with start/stop. */
+	spinlock_t timestamp_lock;
 	void __iomem *regs;
 	unsigned int tx_head;
 	unsigned int tx_tail;
@@ -487,6 +489,7 @@ struct rkcanfd_priv {
 
 	bool tx_enabled;
 	bool irq_suspended;
+	bool timestamp_active;
 	bool tx_retry_enabled;
 	bool tx_retry_pending;
 

-- 
2.53.0



