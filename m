Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B6760A3809
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BU5faRXa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g93iHoR8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dq0G1la52+Y8gS+WOEr0D+MK8fWvtwt/iIzQGrIGw9Q=; b=BU5faRXa2XlcUIG9b1MbvIV9bT
	64rWwE1K4IWJ4e7gTN8ceH5ryQCVp5SNWpCCL0rz8IKLZwWO+TqLylyESE9i6m6K+cp+8ZXUPjw3+
	SyCHFYaxtuGuKSvfKDY0GmZwliSvYtNRdgFQpSsmfeslE+vnEIYVMU2aKgMa6UQ85V9i6NokWfnjN
	0z9+7i78NikVC0bl/G9fLrCS5JVtUo3rQe/s4AOXPPw2J0tZx83MkKoXquqVK4A4TT3Xfr8yXWpQd
	l2vezdDW5P81pNDFxDgSOcWLPnRsTbeUn7yY52JDk4BRlw3MElzyvuBu5iddfw+9t1/XSpzC/Gz1Y
	c9vI+qXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNd-0000000CBnC-2s9W;
	Wed, 16 Dec 2026 03:08:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNY-0000000CBdF-0grO;
	Wed, 16 Dec 2026 03:08:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F281C6266A;
	Wed, 16 Dec 2026 03:08:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390511;
	b=ULAtQd3RrVVz0YGmaq2coyvsClLpP+1fXnz3ab/cvTNCaL0c76EVcztWBiwl9et85f0D
	 5sEg3FheEGST7Hmay0pMN8ObfibvR0Lpsxpn4u+l/N1hDVPTgLvA3flvJc8AQ6S8MxZBw
	 D5VxtVUT/45FhmhLMk8HwoNlQmh+uWx/gFS0JTYcB+sye1DXTpyWKUwYPHNm6HawrLwo4
	 xGu73029lwXnMSPqstko3gwP/Ww2TNQiwgeeWC/cQKXHnCqOOaARGGX3mBqSNKvpwGDlh
	 6lCfkyS8vlbcrrYNvWSR4yhyQbvaCtKZO6H5fZiKu9+vcI4zD70ZpV4JAVr+peOv2mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390511;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dq0G1la52+Y8gS+WOEr0D+MK8fWvtwt/iIzQGrIGw9Q=;
	b=LXZAXH1d4tjUoa02JurnAhwCrCZ6pcpR0u+JdSCYqRHzuJGR91+zKpPtIMFIVqZLKpzo
	 XGcCsAku1sqiRNx1cjh42HOvs6ni3WMMphTWiSHQLhH7vjeztz6KkC3f9N3jf+sPpmu3B
	 NhzvCrfMXdENGpLO70CKzx38SGQlynxIcBh65AajXs1FbmO+BndHCo+bzL7xNLyc0jnMF
	 SKEzWWmaHWms2te+3Iil0ZDLUiDjJRahAgKfmWzrM5/jQUZD8cpAZiHRpl/BGoosNk6uO
	 ZBXjmwUupGMZcnQdt3pdNAqidP8sTtYzqiFz7gnjcAaAHxXLkQHInRfsVzaDxzT0ExA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 960621F01570;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390511;
	bh=Dq0G1la52+Y8gS+WOEr0D+MK8fWvtwt/iIzQGrIGw9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g93iHoR87uDbzVxbouzwWcQIbl910PKtpJZqoJqzLwRU9G5gs0k0/dgSmJgaYDso+
	 wA7FCnRBGGatA8OtOwdbdSsdj8T+qiwpZCjPBDaol+6hSMKRsTSWX1+WlyiNhhnybb
	 wiFRwM7sewLtf05jduhhNlaiaBBAQQuOTwdgk/UGCzHN7Yy8QKCb58hGyQhcAG1dvC
	 vSRnIEcqV62tYb0rSUKnRtUkeAlDLwfU6ahqSw2IqleSaH9S3tZaT4IOFTIpQSvMj0
	 4OVqx8VszSItGOgX0N/icYQn4W4hIKqx8AWCfIv+i9o5aC1vOHXpoKOUrMBboEBZgd
	 9TCMQCwqPHYIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86DB154493;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:30 +0000
Subject: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize
 timecounter timestamp conversion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=2925;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=h02i4jEqg4ACzcaFuDxePjWrCsPfqr4gVbmPk28bdBs=;
 b=1J7yKjQYAyPvYa9fCPuFTMBDnQ4oTMsgq2W2uHX5I5YeaA8YFE/fC/oqEMvKsW+7lG5ACCroT
 Ves2cUf/9sdBH0xUrpznifO+UIEpSdgBzr7rlHP7OJfaBlund5neFPO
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

The timestamp worker advances the timecounter with timecounter_read()
while RX, TX completion and error-frame paths use timecounter_cyc2time()
to convert hardware timestamps without holding timestamp_lock.

timecounter_read() updates frac, cycle_last and nsec in separate steps.
A concurrent conversion can observe the new cycle_last with the old
nsec and produce an incorrect timestamp.

Hold timestamp_lock across timecounter_cyc2time(), using the same lock
as timecounter_read() and timecounter_init(). Keep the SKB timestamp
assignment outside the critical section.

TX completion nests timestamp_lock inside tx_lock; no timestamp-lock
holder acquires tx_lock.

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/net/can/rockchip/rockchip_canfd-timestamp.c | 5 ++++-
 drivers/net/can/rockchip/rockchip_canfd.h           | 4 ++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index 7c7b95343aa8..76d522ee972e 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
@@ -15,13 +15,16 @@ static u64 rkcanfd_timestamp_read(struct cyclecounter *cc)
 	return rkcanfd_get_timestamp(priv);
 }
 
-void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
+void rkcanfd_skb_set_timestamp(struct rkcanfd_priv *priv,
 			       struct sk_buff *skb, const u32 timestamp)
 {
 	struct skb_shared_hwtstamps *hwtstamps = skb_hwtstamps(skb);
+	unsigned long flags;
 	u64 ns;
 
+	spin_lock_irqsave(&priv->timestamp_lock, flags);
 	ns = timecounter_cyc2time(&priv->tc, timestamp);
+	spin_unlock_irqrestore(&priv->timestamp_lock, flags);
 
 	hwtstamps->hwtstamp = ns_to_ktime(ns);
 }
diff --git a/drivers/net/can/rockchip/rockchip_canfd.h b/drivers/net/can/rockchip/rockchip_canfd.h
index 9fa0327b3e74..b84ab01eaab4 100644
--- a/drivers/net/can/rockchip/rockchip_canfd.h
+++ b/drivers/net/can/rockchip/rockchip_canfd.h
@@ -477,7 +477,7 @@ struct rkcanfd_priv {
 
 	/* Serialize TX submission/completion with bus-off and restart. */
 	spinlock_t tx_lock;
-	/* Serialize timestamp work with start/stop. */
+	/* Protects tc and timestamp_active. */
 	spinlock_t timestamp_lock;
 	void __iomem *regs;
 	unsigned int tx_head;
@@ -561,7 +561,7 @@ void rkcanfd_ethtool_init(struct rkcanfd_priv *priv);
 
 int rkcanfd_handle_rx_int(struct rkcanfd_priv *priv);
 
-void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
+void rkcanfd_skb_set_timestamp(struct rkcanfd_priv *priv,
 			       struct sk_buff *skb, const u32 timestamp);
 void rkcanfd_timestamp_work_init(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv);

-- 
2.53.0



