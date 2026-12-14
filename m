Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9B7606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzUH9mi/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsNsasHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=euoDdU0rppNixYMat60bUGwwzZCVb/SXqTAQT/XO4kU=; b=yzUH9mi/vHdgLS
	4LGfvwfb8RKtqO1GFjCR8YV0lAiPYsY8xZiJdaN7j83tWE+wR2CLdiAvMposHkFwXj86JmlJx9KOk
	YdpthxWWEYAr+L0lF0Q/GY56ETzaBsBQQtLepeYkISbOguP+tdmxWEOp6r7Yo5tYMieL0ohVrOG2w
	mpJI/LhSAUuCK7x752FHEMFWvx67MlAyaZJ7cN2yIAQ7p9bUihg9jTOq4h22zHMpJ2W8BKpGSoiiK
	S65+8qtGSCmOt7C7c9B7ho1PtpqUoWtbDPUcpGobXTFF8fNq98+dVCveY9NYqWGDgkF/+jWrytE2t
	Kuwo4nCkW3aWT5cDvo2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0V-00000008OeB-2ipr;
	Mon, 14 Dec 2026 17:38:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0R-00000008Obc-3Um2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:38:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 861A0405A1;
	Mon, 14 Dec 2026 17:38:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743F11F00936;
	Mon, 14 Dec 2026 17:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269915;
	bh=euoDdU0rppNixYMat60bUGwwzZCVb/SXqTAQT/XO4kU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TsNsasHLNhrMIZirH2BeOxb9x/p7XGmeHil/3lbu8U4pIWJktWY3KO4t4rJT1mbQ7
	 LRhgWq8HIziOeuIznuHrnvF3Cd2X+jCEJHxTLMxU2DYx/knjhEa7liqo2YqoKLNvoc
	 m0BMMDv4ihhsGSYRf0z6v5qyRDOmio0B3ORICx/tk1D0/C0iOD9mYg8pEdASxprCoF
	 KPvVDqMbYpJwXI5lNIrIddWSjSI1TKih3YIGsPo17PHqzlQlUbzdFWHLHJ6PV9Oi6+
	 Pjj22Xu2nDK+Pz5LotVRnJ/ZYH53w+A/r+Pbz7/UHOdmOoKkWHQgk04fw3KrrxQrZH
	 XIr7HzPzT9l/Q==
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
Subject: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()
Date: Tue, 15 Dec 2026 01:38:12 +0800
Message-ID: <20261214173815.1457826-5-wens@kernel.org>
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

Per the Synopsys DWMAC manuals (STM32F4 RM0090, Arria 10 TRM) and the
Allwinner H616 User Manual (v1.0, EMAC_TX_DMA_STA bits 2:0), a TX FIFO
underflow transitions the TX DMA engine into the SUSPEND state. After
clearing the underflow status bit, DMA remains suspended until software
issues a transmit poll demand (DMA_XMT_POLL_DEMAND / EMAC_TX_DMA_START).

When a DMA interrupt handler reports tx_hard_error_bump_tc,
stmmac_dma_interrupt() (and stmmac_msi_intr_tx()) only calls
stmmac_bump_dma_threshold(), which updates the TX threshold register
without issuing a poll demand (and returns early without touching
hardware once priv->tx_threshold exceeds 256). Already-queued TX
descriptors can therefore stay stalled until a new packet is
transmitted or the TX watchdog fires.

Call stmmac_enable_dma_transmission() at the end of
stmmac_bump_dma_threshold() (including when the threshold is already at
its maximum) so TX DMA exits SUSPEND.

Discovered by an AI code review agent inspecting the hardware manuals
and driver code, and reproduced at runtime on Rockchip RK3328 with
snps,force_thresh_dma_mode (where a TX underflow during a finite 32 KiB
TCP burst stalled TX DMA in SUSPEND for 208.5 ms until a TCP RTO fired;
with this fix, TX underflows resumed immediately with zero RTO stalls);
drafted with Antigravity (AI coding assistant) under the author's
direction and review, compile-tested with W=1 C=1 on arm and arm64, and
hardware-tested on Allwinner H616/H618 and Rockchip RK3328.

Fixes: a08070acd43a ("stmmac: fix Transmit Underflow error")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details (with snps,force_thresh_dma_mode):
- Live A/B reproduction on Rockchip RK3328 (ROC-RK3328-CC, DWMAC1000,
  1 Gbps) sending finite 32 KiB TCP bursts to Orange Pi 5 Plus (non-
  stmmac peer) with tcp_early_retrans=0 and DRAM contention:
  - Before this fix (unpatched next-20261211 b9e6e52465c9): 1 hardware
    TX underflow (mmc_tx_underflow_error 10 -> 11 at q0_tx_threshold =
    320) froze TX DMA in SUSPEND, causing a 208.5 ms stall on burst 212
    (total 253.9 ms, TcpExtTCPTimeouts 0 -> 1, TcpRetransSegs 26 -> 33).
  - With this fix: 3 hardware TX underflows (mmc_tx_underflow_error
    1 -> 4, q0_tx_threshold 128 -> 320) across 1200 x 32 KiB bursts
    produced 0 stalls (>50 ms), TcpExtTCPTimeouts = 0, and clean fast
    retransmits (TcpExtTCPFastRetrans 1 -> 4).
- Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3,
  dwmac-sun8i): 32 MiB SHA-256-verified TCP transfers triggered
  hardware TX underflows stepping q0_tx_threshold 64 -> 128 -> 192 ->
  256 -> 320 with zero stmmac_tx_err() calls or TX stalls; ftrace on
  H618 confirmed sun8i_dwmac_enable_dma_transmission() running from
  stmmac_bump_dma_threshold() on both the threshold-bump path and the
  > 256 resume-only path.
- Rockchip RK3328 (ROCK Pi E, DWMAC1000): 32 MiB SHA-256-verified TCP
  transfer triggered a hardware TX underflow (mmc_tx_underflow_error =
  1, q0_tx_threshold 64 -> 128, DMA CSR6 0x00002902 -> 0x00006902) with
  zero stalls or errors.
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c40a4484c6c2..89ea9b443260 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2830,7 +2830,7 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 	u32 thresh = priv->tx_threshold[chan];
 
 	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
-		return;
+		goto resume;
 
 	thresh += 64;
 
@@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
 
 	priv->tx_threshold[chan] = thresh;
+
+resume:
+	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
+	 * sun8i EMAC until a transmit poll demand is issued after clearing
+	 * the underflow status bit.
+	 */
+	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
 }
 
 /**
-- 
2.53.0


