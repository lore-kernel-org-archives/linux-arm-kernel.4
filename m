Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69464606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cqIKhxei;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyhcPuqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=; b=cqIKhxeiUa3P9/
	+rIKJW1Lg3phg3nLRI991Yju8gFjly6J5iiAeXcRhyWKtr4AS2JLQXZxcIkeRk1gPYqf59WtwngBA
	4ADDnUBKbOnexlT3ZOAJl8kQhlv47l+3VQvlmsGGhhwB1TB3cNV4Sa8Tuy/s/kTB+DsP38ZxP+T+n
	K50yawfZ36fhDTigXR5i6ZN9SNKX2ivqKlZhB0eDh3baInf1riXPNsVa4bUVhOvc6qGwDDSBW4lNj
	LfCisZZIDiGWtGmWEecq3zirl5l0WN2OCFb3GvnTPbJCaqSgxn01r/tM+dqok7iw2YsLxD86JLmkL
	H7JpJtYhyNAbSum6wpgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJCK-0000000GRUE-0N5N;
	Fri, 04 Dec 2026 02:38:56 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJBS-0000000GRI2-3ck6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:38:33 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-862b76e3c8cso234482a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 18:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351882; x=1796956682; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=OyhcPuqv57/Jdvl+8P5YEeg2F2rHsJ5zSVq68J6vCE7HU2CUxw4Bq4aepQU7o86Bs9
         dGQBfOJB47H74mtMdNb5r8HAge43gnZoHSp0XyWCMqN2khj1u40XqoWf4ecqS/Gv4OOb
         foFrZIBQOSIUreoaoTeOx4HMXyQM5A8LydHFOG9obJw6aEtA67ixK/gGU3llZMJzTz+X
         +wxixCkvIOdFd183vbXWL4kpr6wYPbwdZ3WuK3QvkSvHKk8WhPqounSk20NYYhj06/pj
         aH1COllyNhYzEOv7Y/z7XNRMnui9bn8Aj5r7OCXRE+D4JgyTWcmynPGrAiFD9yw8CNLz
         4VGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351882; x=1796956682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=By4oDLm8FbQQT3Sp+eM5d8IkuEW5INCpT+OYlrApapJnMCAD4rCM2d7X2b8Q3xMOvN
         Mroj9hzqeysAYI6INd8mTg2J94N8BybN8a1dv91RFJTYXEHLhnq9SG5hyO1ipwoS8X5w
         dwKX4E3uM112BIXc3RL2Bx1zA6u2Vx2/CMgTCXvaU3j41nH/4ZIaAkFeu2JIdsgHlqF7
         1jEGIhGIgisAE7wt0hhhe9TYx+m+bhnr/6MMG18tgWcz/B89POQM7WIN8FGCs6uvFGd6
         vNrmzF8+YrBZ0AiZpIxRQBikDjm3390B3WSFmN1e1anWpNGqwMYyQNxh9rHhREiJzigW
         5YrQ==
X-Forwarded-Encrypted: i=1; AL+hErF55BLVsTlUBynKQ4wyFQ/fa1/Ra3c30pAxICMfPTtVg47d/oU24Ojz3mQlVrQStzFxAOnfQD4dz3chvqYgkeem@lists.infradead.org
X-Gm-Message-State: APuU4Z+rZWkTcUlpCDSqxDFM2yRiS5W573tqUmP3zT1L8qdhLviGiVEf
	h1nEB8oeoyQH9ZlsUEBeHSc0VD21t+LYluS653488mPIc1p+iTJQU7FB
X-Gm-Gg: AZFdTZdKxe7RXN/oL3BZt8g9DDGKGSz8EJvwBKznIgYESGmU5zemTqXf+dfMmWAlw4F
	mCM8aLVa1yIDl0zIF5imbk5B/9DbwIGYWLJ54sUXLFzhUp0lB6iW/lHAAFsCPuOTyJDvWg5D0RE
	zLwOQ/H2o0aFVTjLKzGZvFFHfwvdTEH40xoVXbaE2LBObD5p/RkWyMUXAOH820lSiUvwyycgA1i
	zSX1NQ8g7cKU2aytafbx7m0vaXX/3U07OxmxKwbMVX7f3A9xxkxYW8YTrDPMeowsXMb+tbJuRHb
	DmxWKrW1HWDWmvNFH5cKgCDmsOxN2sHA+dZlhUL7zr2LT1sGztz5iQVVnR3sp6AFW6gZeyECB26
	cYTH5zYnqGWZSFWAiqjo3KkdmXqiO1sOSVa9k4OvGveyGQ6jEJiOJs1iQILH4/jknawOxf0uq2u
	TFSvJR5nXUWeSMt+UsL3M9uauJNbkB3o7zhIqA/DQEGSqc+2EWZWp7heIKIkqmRbaeQUPNBy228
	G+5kxSKB8PkC4SOEO5bQ490gSvk0fjJJkKbbZ0uLRjyQSy1dwmSTA1a/++9RnEFkjoVXmrnl3Sa
	RaWUL/xwzsEzlIhnKkXFzPjJmOAg8RdijhJU3L2CHW4OtF4KQRenHU3clHBHixYgAM0LCuvbzxw
	FQfglNKxATBWIYjlZM6Qyq/m1SJs0kAC8j2jfMloKD4QXCz0gtSv6ky6zjzqx6cSJdNN8TlmeCG
	83xU6JYSHqMi5yyRQh9m9VSptHxhtKOjkH2Tap/hEV3SyLDG9C4ehOmrE=
X-Received: by 2002:a05:6830:349a:b0:862:bc33:da97 with SMTP id 46e09a7af769-863f891c591mr761626a34.4.1796351881773;
        Thu, 03 Dec 2026 18:38:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:47 -0700
Subject: [PATCH net-next v4 4/5] net: stmmac: add common RXALL handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-4-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_183806_576236_77D09027 
X-CRM114-Status: GOOD (  15.96  )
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
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 52 ++++++++++++++++-------
 3 files changed, 40 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 08de79107c50..91025ebd1afb 100644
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
index 6849b58ba2f8..5f910df7f765 100644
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
index 99252fb83675..842d6d7f82a4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5652,10 +5652,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5713,6 +5715,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -6001,11 +6015,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6167,8 +6178,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6468,6 +6481,11 @@ static int stmmac_set_features(struct net_device *netdev,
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
@@ -8282,6 +8300,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


