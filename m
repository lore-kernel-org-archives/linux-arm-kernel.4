Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47819606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gpe/2pJF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+aJZlNH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+CTnwkvliGFwyf/UH2yJ90RRLFGNOrrHrrTbe0kj3Vs=; b=gpe/2pJF71uZ27
	99VSGPp5VnN6UqG34BjGFtfW/1RYHKleG5QeWUjb8beec4js7Rk7+OoyCS9QyvjMkjJs714Sovmnq
	bxTqLJ/wrkMeV/ywgT5VM6OQSK4GtY+5WEHWYQnmUyB732G8PJQ3JoYgOzZjmdLj+GdkEQu3RnWoE
	NSyomKrbnxeIRSx60Ctx0UFN9DHE8HDccWrmlDQT4y1juj1qOHulKRAwpdW6oaS5U4rLWJBPqvJe7
	4tH6yI39Yx3h5cO2VUF3bjEHoIXgaOXJVYZblyajEhnIRs2uZSNb9w91uj7L3z1f3rMcyQwbmJs4L
	E8hjuH/YJplLnF+IkCnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPpe-0000000DsiT-34Zm;
	Wed, 23 Dec 2026 17:08:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPpc-0000000Dshj-3xhw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 17:08:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93BBD4387A;
	Wed, 23 Dec 2026 17:08:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6561F000E8;
	Wed, 23 Dec 2026 17:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045732;
	bh=+CTnwkvliGFwyf/UH2yJ90RRLFGNOrrHrrTbe0kj3Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+aJZlNHqzscmBYkwOueva8dzHDltdzwAfPh1I5XCPUri95qUs1FuZ76hI0FLYO8N
	 2dtqJONdjUQ67MXnklqpuATCTzEgJo8zlkIUtJJMpDpC3VJQ+XVOzan2KdXQYLt/CL
	 2jT+eATkK2p6HdQTvMcnN7htiSN5oqr9Egd2PXRHHg1GDMQwlCD7e6gQKkyFHKYlg5
	 aj9gnUy+b4jpiJTRcEKxtuh7r+ONIgYCu4ZOg9tcxHCJ4Am/Li+FclJ2k+WD3F7jY8
	 4j+dfykZ8Z4fSTBiUMcDDAeO5w44+31GBxLsIkT+yy1bdcB6wIZlnhDzwx13ynIzZ3
	 9BaKqaLo1puEA==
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
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net v2 3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
Date: Thu, 24 Dec 2026 01:08:33 +0800
Message-ID: <20261223170835.89622-4-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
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

In sun8i_dwmac_dma_operation_mode_rx() and
sun8i_dwmac_dma_operation_mode_tx(), the strict `<` threshold checks
shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
and leave values at or above the maximum threshold (128 RX / 256 TX)
programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

Use `<=` with a final `else` branch for the maximum threshold, matching
dwmac1000_dma.c.

Threshold mode is only used when snps,force_thresh_dma_mode is set in
Devicetree (no in-tree Allwinner Devicetree sets it, so no in-tree board
is affected). For forced-threshold users with the default tc = 64, TX
now programs 64 bytes instead of 128 and RX programs 64 bytes instead of
96.

Discovered by an AI code review agent while working on jumbo frame TX
threshold mode on Allwinner H616, reproduced via ethtool -d register
readback, and hardware-tested on Allwinner H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
  snps,force_thresh_dma_mode before this fix (ethtool -d):
  - Default tc = 64 shifted up to EMAC_TX_CTL1 = 0x40000100 (128 B) and
    EMAC_RX_CTL1 = 0x41D00020 (96 B).
  - tc = 96 shifted up to EMAC_RX_CTL1 = 0x41D00030 (128 B).
  - tc = 128..512 fell off all `<` branches and wrapped EMAC_RX_CTL1 to
    0x41D00000 (64 B).
- After this fix on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
  Pi Zero 3): swept module parameter tc across 32, 64, 96, 128, 192,
  256, and 512 and verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30,
  clamped at 0x30) and EMAC_TX_CTL1[10:8] (0x000/0x100/0x200/0x300,
  clamping at 256 without wraparound) via ethtool -d.
---
 .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 90d0b3822cbd..5936b6af4482 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -553,13 +553,13 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
 	} else {
 		v &= ~EMAC_RX_MD;
 		v &= ~EMAC_RX_TH_MASK;
-		if (mode < 32)
+		if (mode <= 32)
 			v |= EMAC_RX_TH_32;
-		else if (mode < 64)
+		else if (mode <= 64)
 			v |= EMAC_RX_TH_64;
-		else if (mode < 96)
+		else if (mode <= 96)
 			v |= EMAC_RX_TH_96;
-		else if (mode < 128)
+		else
 			v |= EMAC_RX_TH_128;
 	}
 
@@ -589,13 +589,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
 	} else {
 		v &= ~EMAC_TX_MD;
 		v &= ~EMAC_TX_TH_MASK;
-		if (mode < 64)
+		if (mode <= 64)
 			v |= EMAC_TX_TH_64;
-		else if (mode < 128)
+		else if (mode <= 128)
 			v |= EMAC_TX_TH_128;
-		else if (mode < 192)
+		else if (mode <= 192)
 			v |= EMAC_TX_TH_192;
-		else if (mode < 256)
+		else
 			v |= EMAC_TX_TH_256;
 	}
 	writel(v, ioaddr + EMAC_TX_CTL1);
-- 
2.53.0


