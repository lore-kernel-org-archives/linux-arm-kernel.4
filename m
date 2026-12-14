Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529EB606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t7NZeEBz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzDZNPh8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/9H0t38gFpinyUqIuavP4EsD35MVjLXpz7lh6lvn3kE=; b=t7NZeEBzd2CvKa
	qK52qvG/MONkHkMmjeK3FEKq4ZPSNfW0b7acaCk+2INbCfa1qe7VRXqGcPkhm/tqL6i3E1zgxuldW
	obBs+1as6pzEdE89Gcx4R/qapnDgQZbPCGFRSy5bOCq4ZiaHXDs1ZVpO1cCQVJhaDumcSuHek4qe7
	RKxPhPuoY4YVJsvfJ1ruaWwgMDpFCYuEzQJVlbCceN5fETSza+mVdVM2HniKOqOv2XaAVIMNK+98Y
	7H3xEFQW8Rvt6ZTQUu7/G1OTJrYaTSN6XgAaNzcnWbitkxRm0Ot/3nHKRkycj2XINi0Y5cvblki6S
	aG//BHGXLTLLlI5ND+ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0M-00000008OX1-1Uyw;
	Mon, 14 Dec 2026 17:38:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0I-00000008OV0-0D8A
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:38:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 676A643BED;
	Mon, 14 Dec 2026 17:38:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADF01F00936;
	Mon, 14 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269905;
	bh=/9H0t38gFpinyUqIuavP4EsD35MVjLXpz7lh6lvn3kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzDZNPh81LTrWf6MfNlxCnW5cKewm5sAGP/gGKhPOpCA+/D0l+SxoWA2hFfqCVKAn
	 g73/QwXzvjAKBJ8ryDI0WGJ55/EgnaJfcYjZznzb6mfnlsAWbV4c8qSEliL2Kno1MH
	 x3OpTAhqmrZx8gAGdERcA2zm2LHH+fCfUr6wqPUvxaByfVbYUVZb/BBjdNJkFd5lfI
	 pMhygPctrfN5KbrXB60IajD51512SnQQ+Gd/z0cdqDPzUDYHF/Z0mfRm7BglmtC1iX
	 NVFATbJ+Jq3Pt1oiWDV86hgAoj6bArkA+8KAqfb4xpe8nrUslzGScbKmfg9I55zFIz
	 amyOVH5Ysu9Fg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net 1/6] net: stmmac: Disable TX checksum offload in forced threshold DMA mode
Date: Tue, 15 Dec 2026 01:38:09 +0800
Message-ID: <20261214173815.1457826-2-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214173815.1457826-1-wens@kernel.org>
References: <20261214173815.1457826-1-wens@kernel.org>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In stmmac_hw_init(), clearing priv->plat->tx_coe when
priv->plat->force_thresh_dma_mode is set currently lives inside the
`if (priv->hw_cap_support)` branch. On MAC cores without a hardware DMA
capability register (such as dwmac-sun8i), platform code sets
priv->plat->tx_coe = true and stmmac_get_hw_feature() returns an error
(-EINVAL when .get_hw_feature is not implemented, or -EOPNOTSUPP when
the register reads zero), so stmmac_get_hw_features() returns 0 and TX
checksum offload remains enabled even though hardware cannot compute TX
checksums in threshold DMA mode. Booting an Allwinner H618 board with
snps,force_thresh_dma_mode broke all outbound TCP/UDP traffic (including
SSH) due to invalid TX checksums while ICMP still worked.

Move the force_thresh_dma_mode check outside the
`if (priv->hw_cap_support)` block so TX checksum offload is always
disabled in forced threshold DMA mode regardless of whether the core
exposes a hardware DMA capability register.

Triggered at runtime while testing snps,force_thresh_dma_mode on
Allwinner H618 (Orange Pi Zero 3, dwmac-sun8i); drafted with
Antigravity (AI coding assistant) under the author's direction and
review, compile-tested with W=1 C=1 on arm and arm64, and
hardware-tested on Allwinner H616.

Fixes: a8df35d45800 ("stmmac: hardware TX COE doesn't work when force_thresh_dma_mode is set")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..c40a4484c6c2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7604,11 +7604,7 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
 					ilog2(priv->hw->multicast_filter_bins);
 		}
 
-		/* TXCOE doesn't work in thresh DMA mode */
-		if (priv->plat->force_thresh_dma_mode)
-			priv->plat->tx_coe = false;
-		else
-			priv->plat->tx_coe = priv->dma_cap.tx_coe;
+		priv->plat->tx_coe = priv->dma_cap.tx_coe;
 
 		/* In case of GMAC4 rx_coe is from HW cap register. */
 		priv->plat->rx_coe = priv->dma_cap.rx_coe;
@@ -7623,6 +7619,10 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
 		dev_info(priv->device, "No HW DMA feature register supported\n");
 	}
 
+	/* TXCOE doesn't work in thresh DMA mode */
+	if (priv->plat->force_thresh_dma_mode)
+		priv->plat->tx_coe = false;
+
 	if (priv->plat->rx_coe) {
 		priv->hw->rx_csum = priv->plat->rx_coe;
 		dev_info(priv->device, "RX Checksum Offload Engine supported\n");
-- 
2.53.0


