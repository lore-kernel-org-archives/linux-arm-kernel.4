Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96133606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IBm3ehA0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUTx8FbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=muHJmKU5x2K+q9fmZIJukve6ebUli9zMDosFUvN7zbE=; b=IBm3ehA0iF6qRR
	kYrc+qPXIYv7pNiI7LC+tQAf2DDrvzRp0cNisEbvqnt36LlBQxdEbAG/juHfVjpKrq50BT/hh3TtZ
	0oh2oXdlt8g+WTYzU66GjTc/qMyn0mKUDyDLPr/enAwzSMfeaThtj4PCrxTofSNwiLQZpmgrI9mX6
	a1PWtt1WkGyiAFDGBIz+QvwIlN0SgSU/EX/GzGc+VaWET2pBR4UsQpVoGtaH0JDSBpz4T/rEY7T6H
	zhOxoHDLy+6xanQU9qlQsMRHsf06408r8xNtSDpZWMfgVfhbugChAIn4XLNnUFBbEwy4xXzceerlJ
	Sn53qAvfIY30frHYXdXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchis-00000004huU-06LC;
	Sun, 13 Dec 2026 11:26:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchij-00000004hoM-0faV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:26:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E49DC410E4;
	Sun, 13 Dec 2026 11:26:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2711F00936;
	Sun, 13 Dec 2026 11:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161184;
	bh=muHJmKU5x2K+q9fmZIJukve6ebUli9zMDosFUvN7zbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUTx8FbYzLS/bPQbzq4Nwy2pWWOJ+bfxISkI3pEmkzhzX6zm8Ap2/n1tAa3YoWqGJ
	 WIUB9DKJHUFA6XQwP+bBF7YPExPRxg/Ul+QHn41RdHgDi5jA0SwO3kuOCS6ILQ4XCi
	 7jYwRNI7UI/j6ynNDG+GXHEe/UsbmWzkejPrPsghfY+LNY8kSxKNcGmUsxww4LlIs9
	 uaum5ehEg4VoafmC+9XdDXDKf/bTv58bRvHHxivbsn6Jsa91mLCIJIbtE1VNcUszw9
	 a9fBDSKgKHrrb12pz/7A8p5Nqv3be4sNhiuhN8UfxLf9+cnxU6lX2r/Zsy5wImBRuw
	 MsQILqmrkGzMg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Arun Iyengar <aiyengar1990@gmail.com>,
	David Laight <david.laight.linux@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net v2 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
Date: Sun, 13 Dec 2026 19:26:06 +0800
Message-ID: <20261213112607.477267-3-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213112607.477267-1-wens@kernel.org>
References: <20261213112607.477267-1-wens@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
of 4 bytes.

However, DesignWare MAC DMA engines require RX buffer sizes to be a
multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
128-bit buses) [1]; otherwise hardware behavior is undefined. Because
BUF_SIZE_8KiB is used as the RX buffer size across DMA descriptors and
registers, 8188 (0x1ffc) is only 4-byte aligned and violates the
alignment requirement on 64- and 128-bit buses. In addition, in
enhanced ring-mode 16 KiB RX (where des3 = des2 + BUF_SIZE_8KiB and
RBS1 = RBS2 = BUF_SIZE_8KiB), 2 * 8188 = 16376 exceeded BUF_SIZE_16KiB
(16368) and pp_params.max_len by 8 bytes.

Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032), and keeping dual-
buffer ring-mode RX (2 * 8176 = 16352) within BUF_SIZE_16KiB.

Also cap dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
enhanced descriptors in chain mode, where des3 holds the next-descriptor
pointer and hardware can only write up to BUF_SIZE_8KiB bytes into
buffer 1. Otherwise, lowering BUF_SIZE_8KiB shifts the stmmac_set_bfsize()
8 KiB/16 KiB threshold down to MTU 8151..8162 and allocates 16 KiB
buffers that chain-mode descriptors cannot use. Note that until
multi-descriptor RX is supported for enhanced descriptors, frames of
8177..8188 bytes in enhanced chain mode (on 32-bit DMA where 8188 was
previously valid) span two descriptors and are dropped by
enh_desc_get_rx_status().

This issue was found while auditing the other BUF_SIZE_* definitions
against the DWMAC DMA bus-width alignment requirement. This patch and
commit message were drafted with Antigravity (AI coding assistant)
under the author's direction and review, compile-tested with W=1 C=1
on arm and arm64, and hardware-tested on DWMAC4/5 cores on Allwinner
T527 and Rockchip RK3566/RK3568 (enhanced descriptors were
compile-tested only).

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
    https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac

Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v1:
- Cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in chain mode
  in stmmac_setup_dma_desc() (addresses Sashiko finding for MTU 8151..8162)
- Document the dual-buffer 16 KiB ring-mode fit (2 * 8176 <= 16368) and
  the 8177..8188 B chain-mode drop trade-off
- Dropped Maxime's Reviewed-by due to code changes in v2
- Testing on DWMAC4/5 SoCs (Allwinner T527, Rockchip RK3566/RK3568);
  moved detailed test notes to footer

Testing details:
- Allwinner T527 (Orange Pi 4A, dwmac-sun55i / DWMAC4/5): verified
  DMA_CH0_RX_CONTROL = 0x00083FE1 (RBSZ = 8176) at MTU 6000.
- Rockchip RK3566 (Quartz64 Model B) and RK3568 (ROCK 3A, DWMAC4/5):
  verified RBSZ = 8176 at MTU 6000.
---
 drivers/net/ethernet/stmicro/stmmac/common.h      | 2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 947eac0170aa..fe47760058d7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -533,7 +533,7 @@ struct dma_features {
 
 /* RX Buffer size must be multiple of 4/8/16 bytes */
 #define BUF_SIZE_16KiB 16368
-#define BUF_SIZE_8KiB 8188
+#define BUF_SIZE_8KiB 8176
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2032
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 428f8759b048..d30b3871fe14 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4201,6 +4201,13 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, unsigned int mtu)
 
 		if (bfsize < BUF_SIZE_16KiB)
 			bfsize = stmmac_set_bfsize(len);
+
+		/* Enhanced descriptors in chain mode only use buffer1,
+		 * which is capped at BUF_SIZE_8KiB.
+		 */
+		if (!dwmac_is_xmac(priv->plat->core_type) &&
+		    priv->descriptor_mode == STMMAC_CHAIN_MODE)
+			bfsize = min(bfsize, BUF_SIZE_8KiB);
 	}
 
 	dma_conf->dma_buf_sz = bfsize;
-- 
2.53.0


