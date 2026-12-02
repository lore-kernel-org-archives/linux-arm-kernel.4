Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B7A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 06:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dtPHTXnS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3xR+SP0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=; b=dtPHTXnS3NNcT3
	v0cConSwhqUBVsbE9aODk4TUnXOE4VmqXt1PPiJwpJBNEIWJEJKCLTh0kBb3OTV25/FIsTvV3yWqi
	va0M9UIoif1W/xgc5SsUkA7M4MqKBxKoMyC7ceGjOX8zgnTBpfSmHEJCsgQzSGu/iKe5xzMJ/prh7
	7rkuqGozl294vBF1HMUE/laEVZEtSSA9xRyu53prOSJQfbFubFQc9w1Cj9WSJU+a87PS6V84rpd3K
	KjOOADtzop70YOgIRTSJdetYUitmGJZkQDtnTA8ia7WfCYwXYRQsiXFY1hIYI6VAUhXQT/4SUDvi2
	6yoYhuAlnxH0s9e3b+4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn7-0000000ANv6-2f9B;
	Wed, 02 Dec 2026 06:26:09 +0000
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn5-0000000ANtF-3dJw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 06:26:09 +0000
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-4cde045b023so3090656fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 22:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192767; x=1796797567; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=G3xR+SP0EPYS++eQ0ZVJtzsKx2gbMLJJg3Fyta6V1oUluhr8U0csRRr/vGdfQHGVfp
         n/y3uE6e5exb4I7TEBTNMtGjXLpmj5y0c7rlipF9GwK7YDT9GjrNYRdVJs+ND+Y3Q9Ra
         FrKP/I58QC0TI55pTdewKB9XLRyy1AR79Iw4rPZzeFSMqLOV0vy2G8fGF/9DIhqp6/nw
         zPuV4T2UZSRuJbB6RSBL4qqrFd8AqvVq1wmkufPvJKLL4PrVy1vZhEnyNIq8dl13S2w1
         S3i7PaxTo5RznPtiJgyWKQ8y/WA7bEscR5yGzgYw0ODQo95Pzs9KUntjVxsHGKvPj984
         3xzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192767; x=1796797567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=irUfGDaR8Xg4ei2l0q8+qcfCbocq+qRushogrlRfmTTVjs1ZGP1Lc7SXPYo6wgPf3z
         2U+X7f4d7xtwBOcg6a/FiFqidmGuCXUxiqZes1LQSL4EXDBwtPlldQY/B/uvtBn/I7wW
         iJknLeCbpaVV81yEOVJcjMzjFSNVb1QGcku3b5uoUHzuUMY5+D88zTjqXV1vXukv264B
         rZMOpI1PQzcrmUVcMmhK+6rRLeghVD/WmKJZaFOqO9h3wuoQ41VjFs2GhHkuaXJkiWP9
         92qGzcUAoOHu0I3DNE8XNbPye+LgFOef9+eeR0vofRrnwOj/vWR9OCT7Cgy4Epuw3sbd
         Gm+Q==
X-Forwarded-Encrypted: i=1; AL+hErH/qcmY5x33K/S94p4EIm9q9s9zSc9sUUCxKXkW5eMrcmWdww3LbZamlHdNM4OoA8HKXTYukJTPyJIcd4WmQ7Ak@lists.infradead.org
X-Gm-Message-State: APuU4Z/iMIZqzeC9gKHbkcOZsvX95CzGKOJ9JP6QJ8a3LrbwD6vSJhcd
	gBkdIIqSsjTpeupVo5pl0xXg/98AiENQu1kIsLhND+GRZSpSln8RbygA
X-Gm-Gg: AZFdTZd3mJaWXjw2OrIUzXYh9OGL5/vrMlGqyEUdnOa8Z1LaV2dBKs6k9rsA64w7hz1
	0QBG47wPEpwottXy2P8ngTg60hFf3SPaVUtmMT4Fe3TeIumihbcrOoBBXhs5anb9UuH0uug7i0K
	XYW2SqBLlZKEF4gSzsTcBv+GCkU7K9gnYk7hIwGNwf8GV16O+d5ynC945EPT8Auc0QiakfZS0dO
	T25Ms5aYqFPeiE4eKxh3eILcVJjERAWHZm5et+7/bM1uWuRb+WyVpzAfsrtjU9fbzZfA/p3eVwh
	6aOqOEAewA9Q/2N4bTMHY8/3RJTmWdnzuLdX2MXRUvD3LXzw+vwlC0FFMEZgBAxojfH2ITUigho
	eQGFzlzt+w+ON+fM65h8K/4WJLidYOqjfJ70KXUyRLfRpqVsNYUwOBFOR3GyN+2GDK/k7UrHhCZ
	9+PnTfSsQyTZgXppnIE0O7Vu39y66EPniDXBGIKtOf6H9Ryp79/YZnVaG3Tx34CysUrXtDf5up7
	YBi6yhZfX5EdWC4ocRanIU6VxIPiKDWmy2ZX1pt6kuiap9jShvjN2hLSqovryGxhVw2bPa/JXdl
	sG50vSxJ/5I82Q93p/RR06zGSOExv4YNCp7hEGfznJJl5gD7C60rMwl3pQszsiJw4TzMLNttwuM
	5xBnbvR6GZPqQQwFKzs0/d8f7o/RKLIeoDAPAvTmlO/2NwUqB206y63QVCSlj0NLvfn8M24Phxa
	IoPZ4mkSE2Dx2Sjx9PVyAR3xgxkAwoI0ihpFJi9MswaNhIlsm2dXM/9w==
X-Received: by 2002:a05:6871:5d18:b0:4d3:7b1a:88ce with SMTP id 586e51a60fabf-4d37b1a9334mr12575696fac.54.1796192766704;
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:44 -0700
Subject: [PATCH net-next v3 3/4] net: stmmac: add common RXALL handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-3-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_222607_929751_E6016C28 
X-CRM114-Status: GOOD (  16.24  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow a MAC to distinguish complete frames with wire errors from
descriptors that must always be discarded. When rx-all is enabled,
deliver the former without trusting their checksum or counting them
as good packets. Keep counting the errors in either mode.

Apply the same policy to page-pool and zero-copy RX. Advertise rx-all
only when the MAC supplies the receive-mode callback; leave it off by
default.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 52 ++++++++++++++++-------
 3 files changed, 40 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 706feb7bcbed..ab959ee3a5dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -360,6 +360,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 9ea76de030e4..81c8ac3756a7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,8 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Program the MAC receive mode for NETIF_F_RXALL. */
+	void (*set_rx_all)(struct stmmac_priv *priv, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 70157efc2255..8102a72c52c5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5646,10 +5646,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb_record_rx_queue(skb, queue);
 	napi_gro_receive(&ch->rxtx_napi, skb);
 
-	u64_stats_update_begin(&rxq_stats->napi_syncp);
-	u64_stats_inc(&rxq_stats->napi.rx_packets);
-	u64_stats_add(&rxq_stats->napi.rx_bytes, len);
-	u64_stats_update_end(&rxq_stats->napi_syncp);
+	if (likely(!(status & rx_error_frame))) {
+		u64_stats_update_begin(&rxq_stats->napi_syncp);
+		u64_stats_inc(&rxq_stats->napi.rx_packets);
+		u64_stats_add(&rxq_stats->napi.rx_bytes, len);
+		u64_stats_update_end(&rxq_stats->napi_syncp);
+	}
 }
 
 static bool stmmac_rx_refill_zc(struct stmmac_priv *priv, u32 queue, u32 budget)
@@ -5707,6 +5709,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
 	return (struct stmmac_xdp_buff *)xdp;
 }
 
+static bool stmmac_rx_discard(struct stmmac_priv *priv, int status, u32 *rx_errors)
+{
+	if (likely(!(status & (discard_frame | rx_error_frame))))
+		return false;
+
+	if (status & discard_frame) {
+		if (!priv->hwts_rx_en)
+			(*rx_errors)++;
+		return true;
+	}
+
+	(*rx_errors)++;
+	return !(READ_ONCE(priv->dev->features) & NETIF_F_RXALL);
+}
+
 static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
@@ -5797,11 +5814,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		if (unlikely(error)) {
 			xsk_buff_free(buf->xdp);
@@ -5995,11 +6009,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		/* We do not support SG in XDP mode */
 		if (unlikely(!error && (status & rx_not_ls) &&
@@ -6161,8 +6172,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
 		skb_record_rx_queue(skb, queue);
 		napi_gro_receive(&ch->rx_napi, skb);
-		rx_packets++;
-		rx_bytes += len;
+		if (likely(!(status & rx_error_frame))) {
+			rx_packets++;
+			rx_bytes += len;
+		}
 next:
 		in_progress = false;
 		skb = NULL;
@@ -6462,6 +6475,11 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev) &&
+	    priv->hw->mac->set_rx_all)
+		priv->hw->mac->set_rx_all(priv, features & NETIF_F_RXALL);
+
 	if (features & NETIF_F_HW_VLAN_CTAG_RX)
 		priv->hw->hw_vlan_en = true;
 	else
@@ -8276,6 +8294,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


