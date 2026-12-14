Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319BD606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5NXSr+g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSCN/q8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N+JBS9KnqXnuZwHPQcpBElhg6VGCrtZKHnjllikAjFs=; b=l5NXSr+gLUD9D5
	i1x8+RdMMk/sZ5dM1S+L6feDrjR7GP9RD6vceaGcHsqGUGCNC6jX/tRgOOs6abgv//PbLhoruuGsW
	QX+pZ/t0LhgVLeD2xXheYEJHtBCbIIXuo3fhWxcVy0dqUjQx4ZtWBzr8yBrYdknMBOyAwuI1jM+f3
	Im8dAQn/9qP5HYFZhF1LmX9dEl6QKoxpnT2pHegPWFngPaiXiU3OFXnbYaWcM7lfxT81o3B2a2vy8
	+iMYaiB7qBRW3hblyozJVoZFGWhVrDMgB8LdGojTkbzZlNxtcy4PGWMAmtaEFM8y26XFIsDXf8SvD
	OhGARmiY50yFpjPmY6IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0h-00000008OmL-40GC;
	Mon, 14 Dec 2026 17:38:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0Y-00000008OhI-30OU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:38:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 741EA40555;
	Mon, 14 Dec 2026 17:38:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619B01F01564;
	Mon, 14 Dec 2026 17:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269922;
	bh=N+JBS9KnqXnuZwHPQcpBElhg6VGCrtZKHnjllikAjFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SSCN/q8R7XZKe5YYHJn6y3xSKEMAaVkr69ct9PYobEaLHn/X06AGWtHbgysJbcq3M
	 m+2eKS9KyheebrMEHPMMgiCydDz93Uulb7A5E3kbAAg7EoDE5FETf4JJiyqxsE/G0b
	 OBMfPGSy1iJEsyd67jkl33nwYVqjDW15Seyo6lFbsr7rZqbfLJoToQmcAf9+xDlUXs
	 w56AO3TqfXyB8KgC7iS8Q4e9DW+rzp6cMnwTeULWzKN4cYJ91NWB1y8L73/+KooIQv
	 m9YSNZMe4grlSB2xS2n31yoBgfbf1P9+F5CNnFrPmLpyWfMd6v4BueCCLCADEyott1
	 T4+qgb4elfkkw==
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
Subject: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow
Date: Tue, 15 Dec 2026 01:38:14 +0800
Message-ID: <20261214173815.1457826-7-wens@kernel.org>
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

In sun8i_dwmac_dma_interrupt(), EMAC_TX_UNDERFLOW_INT returned
tx_hard_error instead of tx_hard_error_bump_tc (unlike dwmac_lib.c).
When operating in TX threshold mode, a TX FIFO underflow therefore
caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
without ever bumping priv->tx_threshold, leaving TX stuck at the initial
64-byte threshold and repeatedly underflowing on multi-descriptor
frames. In addition, EMAC_TX_UNDERFLOW_INT was left masked in
EMAC_INT_EN, so underflows without a coalesced TX completion interrupt
were not serviced promptly.

Enable EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and return
tx_hard_error_bump_tc on EMAC_TX_UNDERFLOW_INT (without masking a
concurrent EMAC_TX_TIMEOUT_INT hard error).

Triggered during jumbo frame TX threshold-mode testing on Allwinner
H616 and identified by a coding agent audit; drafted with Antigravity
(AI coding assistant) under the author's direction and review,
compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
Allwinner H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3) booted
  with snps,force_thresh_dma_mode: verified EMAC_INT_EN = 0x00000111,
  hardware TX underflows stepping q0_tx_threshold from 64 -> 128 ->
  192 -> 256 -> 320 (clamping EMAC_TX_CTL1 = 0x40000300) during 32 MiB
  SHA-256-verified TCP transfers, and zero stmmac_tx_err() calls or TX
  stalls.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 7c9ef7bb759f..a6ef64f0be0a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
 static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
 				 struct stmmac_dma_cfg *dma_cfg)
 {
-	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
+	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
+	       ioaddr + EMAC_INT_EN);
 	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
 }
 
@@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
 	if (v & EMAC_TX_BUF_UA_INT)
 		x->tx_process_stopped_irq++;
 
-	if (v & EMAC_TX_TIMEOUT_INT)
-		ret |= tx_hard_error;
-
 	if (v & EMAC_TX_UNDERFLOW_INT) {
-		ret |= tx_hard_error;
+		ret |= tx_hard_error_bump_tc;
 		x->tx_undeflow_irq++;
 	}
 
+	if (v & EMAC_TX_TIMEOUT_INT) {
+		ret &= ~tx_hard_error_bump_tc;
+		ret |= tx_hard_error;
+	}
+
 	if (v & EMAC_TX_EARLY_INT)
 		x->tx_early_irq++;
 
-- 
2.53.0


