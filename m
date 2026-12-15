Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00543606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnwL1FVx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5VZWFKA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=; b=cnwL1FVxhH8OVe
	aQ1ZDA3rA0M9g9TXH0rf1WIOkSWd2evlXGyzCgMeiWKpzWLJpIknCTXZ0oovqaxNTq82R/ISqkkPl
	eIor163hvkB5A/UllOQcWk7+DwxW+8MAYk57PBTcK5j+8NmlMHhUd9xeVSGFX5QZVszmcJaeiU5jh
	fLZ/iNGRK1dqUElJA1WeAGjIS2AFB2FsyBpjmmzLICcVZGSfN7mhctg1rKroZ8GRUcCniZzHb+UBH
	npf8QwCMTgfRprn2H5LbSe0f4s2//MQpzhGKtYnhIOL/jL0MFqN60gitUtM5sIXLMvx77l7JhJ8/G
	DQ2Lybkct8RRkQRLVWzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpX-0000000BPz2-1NxV;
	Tue, 15 Dec 2026 19:04:55 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpN-0000000BPur-0rau
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:47 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-70b875f6f13so709530eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361484; x=1797966284; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=L5VZWFKA8klxYb5gbGBiGLt4/FQcgotoyS0zI85sPisihQ+dyV2zM6pSsBpZr+U2Pu
         RHt0knMnLkJbWiYSSAYzwyfXS55vsbaESA3fPGL97lOeOQRvv3sr2/AQk3DfqyjLc83n
         5q8ufZqoVpGjsz2datf1Fxm6TnJzupEdFO2JZdzF6xy+IFb98t7ByGWosIkyUe+jUWOS
         sLWc2t3HlJJZw5rJX6WduQAQeItTFbB0guaH2w+vXVomz7zW65ivSz+tY0VFIQRCrSs+
         24sLI9FmYLIdfuCPfcCSw+j8I/gzpHV7++54JqFCaeL90JBSb+xJ+3mJpJw8sMOuh47u
         WG6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361484; x=1797966284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=mgHIbt7kBR14w2aHpT48DKG9xAk58k/hw4zouf59I+1qAGVvRyo6vjGv34OEx7uvwS
         tVkpIo0BIoU+TsNuiSciUSa/C5UB8nj/Xvt+93d/ccZTRO2RNAeM9hTdFFxPkh5fHr6f
         U6oUpDcxMKYfp++2mBAEY0lEij/iSfNOMe7uTvpFnrb5GAa2jh+1n5rynYMD9twvioUk
         EPwII/6tlS8BWxwz0n49wWEtI+Q00IZF70YXBrVe4B2dyE859a845OaWmTEvEwARNQG+
         fIuIuZrgtorM7vla9oVwANG3TaxZIN7MgVYvh7gP2eJ3SiNiMbv5twLIA/dUJ3BpPmIA
         vcUg==
X-Forwarded-Encrypted: i=1; AL+hErFa1CllLQGx9S+88WQNytAhrGuP7Z+zQmFuj+R7soy+Ajc1xEMI6Jl35xkva95KPq6+/URhMcVBO3HNEIgC3DpP@lists.infradead.org
X-Gm-Message-State: AB4q+uHwYhIu5g2lbjeqj7QnMdSaLGjFfIW5yKIM0A5Cc6GpLKaj0gh+
	xRQ1nwOtx05h1Cloi6/vbQ3Ea+RUIo9lylqJBPQKNgZbcn9MUMfIpZgZ
X-Gm-Gg: AZFdTZclsw1fVf4Kb8Sr2xGAO4rnrb3rR8e+znao/faepxATSc1In9P1YTUhrBbrz7O
	DgD3TB5kD1ou0n/xMMLHNs8bZFABRyFhP7CjTiPQvOH9goRZ7cewrOxlRBqPSTmdphqvn5H4Ue8
	iUhOF5wElXbtgMZVCHylVrZDf2UOoBHKLpyXYuXGou8YQgFYhOVfXqNfu2jk9rIwBRzVGsS/JsJ
	VSi7hyEm/y6CU2FAxJ6x9SymcB7uZ0lliQOhUkerS/3owV6OJFisEzWUgrhNvrT35cEEV7Rf6W4
	DSJTKi5u3wS/qpZZq1zsX2whmoZeZIEN6kXvqrhw/IWgK5pD9NlB5hrJAFJ65DyA56Bi9So4BzC
	dWx+QPGtiTxgctIESE9lPsDhoGshEEbCnT4aJzECePpN/qddG2DzbYfOoQzS2eyPZ/+0HVI5+yI
	aIUf03SdDfLS7+VPjnZpdYeBv/jmgBMpOWff3eyd2az4TN1ATsui3acI6MBHvQCuCCbvJ4VFaXQ
	DXjavSYQ7+UA7Gs3Aoo0VY2l6VZzLmd3qDys4KClDJNIwKsIE+x5vPDAUPnXiKArv3JyZARZ8UZ
	Mq0KVi5VdsFw2UP319/AFFWED3q90PtKOEoMcvRvuRZKHY7ES4DHjM/kGNlTwiNyok9txZOjFon
	SM5vtd+/JkVgKKtUR/e/OvALiNqQjx4VZCaab0iIWyo21KQp7PvsB05H+mFrBWrju1IJztWueB6
	XgysP6uSYev2RklZa+NXlOfhSEknTRvo0j7GpzAwmi5tZb+7CkBEefMF58assRf4y25cjmMn2Lh
	JOY
X-Received: by 2002:a05:6820:c3ca:b0:71b:d05d:6a3a with SMTP id 006d021491bc7-71f5c9e1338mr38657eaf.1.1797361484005;
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:34 -0700
Subject: [PATCH net-next v6 6/7] net: stmmac: add common RXALL handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-6-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_110445_394828_9A5E4EC8 
X-CRM114-Status: GOOD (  17.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  6 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 54 +++++++++++++++--------
 3 files changed, 44 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 3ccd84fad2f9..e6b630713a47 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -372,6 +372,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 7ee5a25e36ba..1698cba1bd8a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,10 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -451,6 +455,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 66de29f9d590..fa17ede76917 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5643,7 +5643,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5654,10 +5654,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5715,6 +5717,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -5803,11 +5820,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6000,11 +6014,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6156,7 +6167,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6166,8 +6177,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6482,6 +6495,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8267,6 +8283,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


