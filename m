Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115C1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OZmNPc1/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drlKtPKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=; b=OZmNPc1/c5Gf3i
	Uyotm7w709eZGJY3YqUAsm9F4V4hRmcay+wyw3rOkN3LltnFuQQ/cb+B9j8jDQX7/+1kycxlBZ/5y
	Y/aQz7bO+ExFKh4/o1cF+pm2NVZQN7BFLeIp+vNBqd7rACo5sVzsXRYdBagpX/gb6+lekcCrest8w
	cAxUzetrhhsEKh9EsrisL/gGieUOnzIDFGTnxkcGiyBe4Xhcsjs+uMKZozTNFnOX5Dt8fNOOPGhzK
	tTIDjnWsGtiXT7y/TVndBofiILWjoWxtS0ebDHo7bCTHcST2/PRZKvPbb0R6LLGtjNeref6C8Xhr1
	3OsjCzyIlQt4a1vOOU2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78t-00000005dZ4-2nSu;
	Sun, 20 Dec 2026 02:59:23 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78m-00000005dWu-1PGB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:17 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86448194350so1986392a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735555; x=1798340355; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=drlKtPKnAJzsd1pR9hCJBS8TwGIQqLwp+6D6HqmkdoWkqlICgo1UY4nM0520C7wU37
         dK8eD35MPwAIXJ5vcawPq2A8uZqoW9p0Q5FbvSP6Tucxp5W1v0cS3VQzznvY9kTU4PBo
         BemdMX0KVhbcXuh0wPrWJAoDMa18HFAnnhdrlUwdSOYkleG4WE3j/uiqMkkxudNmFlFy
         8wDn3IC3vAQbNoA4Z8w0qnQ8hnbX3yA5CJDr1HjNLXEWYujEyGc/vi3fImsCon+f2BCG
         EZxuei9zsamk9WMNhdnffMXdJazqUw4tPfEXi3g5GMb5ka184sqfKHtj2CVXeV1nFyKx
         KuMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735555; x=1798340355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=ECD5IJZerk+00Jqkld88jK01S7HvHrjmj5nSDdySXWpSeuowzqQfeMOa/Zy6o+N9VI
         VD/Q8ldXE+LiNvIuaSmGZu987e6CnfbISYVlooHxcF8cbp1XIpBwndkQoqCF2ptjgmaZ
         +IpezCDJiu7p7dOErwk/trTtG/+aRMDIBDXKczi220hRnt/2d2Ah0Egb6Yh1afw56ok0
         RsyDMrVQ9ltE8vHVuHaK9u48I9vx/bGJQfAJfdG5k2C/uIRMC0Bp6vMeSAy9iQcU2Z9/
         r0Mw0+EZpobDjsKcNmcqcRAOtp85dsDCmJbfJx9g5QvcCcPlxHPK3qeZPNd8vA76JbaS
         slHA==
X-Forwarded-Encrypted: i=1; AL+hErFgPnA+kxYuBnDOD8eFQJWPxXgm7M59KRA+4Hq8Ta7Gw33mREl2c6s7280teSsDVyMAt571SJ1KTXNBmaNDRDVq@lists.infradead.org
X-Gm-Message-State: AB4q+uF3s3bIQ/cadGPJ2MQXyMDResDdl+g2Yp2BsW2LiUyb1F41z2g6
	KnDonyI91KVPPpq7QfB0eoW9ouf7l6Vg1n1XGLNG4VStguXhRSngaQjy
X-Gm-Gg: AZFdTZfQq/teYp8D6URCcm4AJhoNLvi4jbhMfvo1ULYbUW9MF7tJbzWuKRXMkgXxLVQ
	ZUJuHYZcAglZnPUW2CnkJ6TCEaKL2xwQq/dXOVaIEGh5TNh1oft0rVoxNK8A9FyPnK1H7zpcm8S
	Fqp8cn2fRSyX1h8prwnljp5jfDitxfQJaMHfAZWvJjZhL5JH0emuBAFWA79SVNTQRP2BtaATfsF
	JBj+SqJJKwVOFFnIQ3SnN/VGo/NCZwqYIP7CEuKXnAkdNmTLj9HzI7eYYm37GRp+w97C5uQqMo5
	/3UwPBYZa/QRrRQzFKrUPvU8u9ukEdePZtBRKkDXWieKAq8XoDgi3SskNuYh8Ac4i9woMBi4ILc
	JKeINxBNLamrNaTPNsunx4eMCLYKyX5TDS1ee+OFCYiTRRSSO7OFQdEI7KdGDdLGVfJYCCPhznG
	DDNOA53UwReJPp6JAGlDzIVs81UfaDbjBzBI6joqizMdWI5QAldeQUoqWdKHxB951XVcCZvpsS/
	ovEJdD/hIAkykYeVz0zu/CPaKfRGdi5g3dGmJkuE4sCPpYRyZW2o6Ba2Orh8Fbg0Hiain0tmk6X
	iK8uw0pDNfueM2HUyftvx0beN/x9xjiA0rxsd2s/LwzpoGATRRF8VPIHItNKiWpVpJLETW9C0Vu
	up8Jii9Nzl9GmzbsXiqQaa/Fy7PoCrEkEwCMOaSM8s2cY5PcGIgdxxZs0lpyFT5F3mEO0QyqAYS
	nfQ6Osx4wLquF8rf5m+g+mVfA8qNNMqjzk0pBcpT7WVqRNFDiA56UEXLufICYvYXMkz4vp8ZQkr
	Lc=
X-Received: by 2002:a05:6830:2684:b0:81d:c548:292f with SMTP id 46e09a7af769-8664ba81cccmr3024451a34.12.1797735555512;
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:01 -0700
Subject: [PATCH net-next v7 6/7] net: stmmac: add common RXALL handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_185916_421426_C488C566 
X-CRM114-Status: GOOD (  16.34  )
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
index 443f45b1a925..2e0444a6e89a 100644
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
index bae4ea8f637a..bc2663ac5588 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -360,6 +360,10 @@ struct stmmac_ops {
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
 			   struct netdev_hw_addr_list *uc,
 			   struct netdev_hw_addr_list *mc);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -457,6 +461,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d36b0fae8025..5506cc2b9718 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5640,7 +5640,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5651,10 +5651,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5720,6 +5722,21 @@ static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
 	return stmmac_rx_status(priv, &priv->xstats, p);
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
@@ -5808,11 +5825,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6005,11 +6019,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6161,7 +6172,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6171,8 +6182,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6494,6 +6507,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8276,6 +8292,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


