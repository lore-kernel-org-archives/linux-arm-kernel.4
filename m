Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F76606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtBf61+o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW74Cs4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PvbsBjVn2phHCB549Wnl5aZ+o/RzgZmsHJ/foMB+pUk=; b=jtBf61+olcphfh134dSl2fBH89
	MIVtYouD8GYMkSfg07s6/w7a9Ns4VB5DX/YdS+pJs/+J6tPHt+mbNqPJpZkYYG5pE6XGU2+HIjQqq
	u8vLc4CEVHtw+QzFKsI9/huIG8Gy6h1jr3sWoz/YIiDzg8+PKwSGGyonKXnVccX7COUknziWz/R/l
	jBFi1SC6dHYPKODfI4zSFtTk6ux0IgQsZyPbaTaVqW25I9I7uY1zJ0y5I6KNfkG/5ShWgmp3y8UNo
	htWoxPhYJ3+2J6eVQmZ2tpLbYnFY3kb/HuM5XxYZnkEqeLS1MiJk/OYMfPuQduX9S9fS5pokqQRKt
	Oc/FOiTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPpV-0000000DsgI-07c8;
	Wed, 23 Dec 2026 17:08:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPpT-0000000Dsg1-0eq2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 17:08:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B20C61E73;
	Wed, 23 Dec 2026 17:08:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BA11F000D9;
	Wed, 23 Dec 2026 17:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045722;
	bh=PvbsBjVn2phHCB549Wnl5aZ+o/RzgZmsHJ/foMB+pUk=;
	h=From:To:Cc:Subject:Date;
	b=cW74Cs4IDNko9QvqibTI/I/adP9KDX+4ydRzazXJP4Ti7/4YVle7UIUwe45B4nbCF
	 G7GzvgWqOlUUvLXZObLt/IMyhsJ90Y6l0n5Iryw/36Gqje5XNGI/w3lC5CB+UvYN5G
	 G/bggRfFSWCwDPVji9SW+LIGaNkC3/dWhAT8NaFFeqYRPWdqo02oTKiG9J4Dh0NJQP
	 b9yGAbJehFR3nHYHGNztHMmDNWYCT1cTPV/IxeGDlOh7JYXGdeJVkKe8Sn/KxgaNRi
	 BYBmy+7jio/K7VI/nTwJ5oHaLRayfFnRETZ2y+XLZzqn0+mR8k0tM8Z2vK+wuEzDgk
	 3s1HXfLj5SJOQ==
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
Subject: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX underflow handling
Date: Thu, 24 Dec 2026 01:08:30 +0800
Message-ID: <20261223170835.89622-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This v2 series fixes four DMA threshold-mode and TX underflow handling
bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
frame and cut-through / threshold DMA support.

Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
underflow threshold bumping, which depends on the serialization) have
been moved out to a separate net-next series with the lock rename split
into its own patch.

Changes since v1:
- Move v1 Patches 5-6 to a separate net-next series (splitting the lock
  rename from the dwmac-sun8i serialization per Maxime's review).
- Carry Maxime's Reviewed-by tags on Patches 1-3 and tighten commit
  messages across the series.
- Patch 2: Note in the commit body that the following threshold-
  comparison fix is needed alongside the encoding swap for exact tc
  boundary values.
- Patch 3: Note in the commit body that threshold mode requires
  snps,force_thresh_dma_mode (unused in in-tree Allwinner DTs) and that
  the default tc = 64 changes from 128/96 B to 64/64 B.
- Patch 4: On enhanced-descriptor cores, defer
  stmmac_enable_dma_transmission() via a per-queue tx_q->tx_resume flag
  and schedule TX NAPI after updating the threshold, sampling and
  clearing tx_q->tx_resume before the cleaning loop in
  stmmac_tx_clean() so enh_desc_get_tx_status()'s TX FIFO flush
  completes before TX DMA resumes. Drop Maxime's Reviewed-by tag due to
  the code changes.
- Link to v1:
  https://lore.kernel.org/r/20261214173815.1457826-1-wens@kernel.org

Testing summary (on netdev/net main):
- Rockchip RK3328 (ROC-RK3328-CC, arm64, DWMAC1000, 1 Gbps): verified
  default store-and-forward mode and snps,force_thresh_dma_mode (2 live
  TX underflows with zero stalls and zero TCP timeouts).
- Allwinner A20 (Banana Pi M1+, arm32, sun7i-dwmac / DWMAC1000 without
  HW DMA feature register, ring mode, 1 Gbps): verified default SF mode
  and snps,force_thresh_dma_mode (Patch 1 disabling tx-checksumming,
  32 MiB SHA-256 TCP, 2,422 live TX underflows stepping q0_tx_threshold
  128 -> 320, zero stmmac_tx_err() calls or resets).
- Allwinner H3 (Banana Pi M2+, arm32) and H616/H618 (Orange Pi Zero 2 /
  Zero 3, arm64, dwmac-sun8i): verified Patch 1 disabling
  tx-checksumming, Patches 2-3 RX/TX threshold register encoding and
  comparisons across tc = 32..512, and Patch 4 together with the
  follow-up net-next sun8i underflow series.

Thanks
ChenYu

Arun Iyengar (1):
  net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

Chen-Yu Tsai (3):
  net: stmmac: Disable TX checksum offload in forced threshold DMA mode
  net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
  net: stmmac: Resume TX DMA after underflow in
    stmmac_bump_dma_threshold()

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 21 +++++-----
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 49 ++++++++++++++++++++---
 3 files changed, 55 insertions(+), 16 deletions(-)

-- 
2.53.0

