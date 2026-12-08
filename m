Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A3E606A697
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rAlIiiFH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYWzTCCt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QOBnQ7YD3WsMveWwGaWTFZewcRCg7LHrBUPbbKItjXM=; b=rAlIiiFHjicpWC
	NAo76Gotp/Ij8DyRHjYhMtFLZkGKunT3vb/vZnYsykPXmcpuoMvR6lhAa9zy4BVcS9yCU5NOJ1mQU
	fpKd8IfQNJUrJbt+P8EnJcTB/tjFxglDXcK+k8VP4Rb9CJQzumnguCyP7N/A8efsXrzu3/FVlidmK
	UmN80+CKySeY6uw7871PD1TXs7Kp3jAWqmSMkvlLlATvLVcFebGkdGNKCICrm+8GW4hZUyYIMq9hY
	2cDbBaaR/R+lOnCHVUYLhWEipP/dd+qxfBGIxTuPkUW7CWAa4AoMPiP/7QlKVvrvp1AbTUG5Gx/JZ
	FceL9hwTYXDDd9FRZDBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawZk-00000009IZg-0G9Y;
	Tue, 08 Dec 2026 14:54:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawZf-00000009IYM-1rcu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:53:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCE016260C;
	Tue,  8 Dec 2026 14:53:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512141F00936;
	Tue,  8 Dec 2026 14:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741626;
	bh=QOBnQ7YD3WsMveWwGaWTFZewcRCg7LHrBUPbbKItjXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYWzTCCtc3Q3uprFgmQkZrEsr7lBYoPDhFBMpb0AgtCi3T2AB20fpEU0eLQPF8NbS
	 /kUUApLohUsXOXLQg7oUHkxUHPWf6O4O57J+mpKo3Kov1IfWahcm5kSNavBBDNMvQD
	 rJRSd9z/Eep0R9zJGyKWmylVLO+3/e77m6TfOegkmjsLd+C3BJqj0ILWB2nngUneGI
	 VhuumAearMMaankLxWL5pOHUOIgPfxtHZoQ7N2KBAw44kRQLKe/SfNn/wkytVOd5ho
	 bA74nkXzyQwch0UakPe8V/PYgbk1+fwrUAw6FNYe9y+RKwfDAR2jGt8+Y/EpSzFtC4
	 jsPnR1DtIXhnw==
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
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor field
Date: Tue,  8 Dec 2026 22:53:33 +0800
Message-ID: <20261208145335.2357050-2-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208145335.2357050-1-wens@kernel.org>
References: <20261208145335.2357050-1-wens@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
64-, or 128-bit buses); otherwise hardware behavior is undefined.

Because stmmac_set_bfsize() is shared across all cores (including 64-
and 128-bit AXI GMAC4 and XGMAC cores where the low bits of
DMA_CH_RX_CONTROL.RBSZ are hardwired to 0), BUF_SIZE_2KiB must be
16-byte aligned just like DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096),
and BUF_SIZE_16KiB (16368).

Previously, BUF_SIZE_8KiB was reduced from 8192 to 8188 (13-bit field,
4-byte aligned) in commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size
> 8191") along with dropping the - 1 workarounds for enhanced
descriptors, and BUF_SIZE_16KiB was reduced from 16384 to 16368 (14-bit
field, 16-byte aligned) in commit 8605131747e7 ("net: stmmac: 16KB
buffer must be 16 byte aligned"). However, BUF_SIZE_2KiB is still
defined as 2048. As a result:

- chain_mode.c and ring_mode.c set bmax = BUF_SIZE_2KiB (2048) for
  normal descriptors, which overflows the 11-bit TDES1_BUFFER1_SIZE_MASK
  to 0 in norm_set_tx_desc_len_on_chain().
- ndesc_init_rx_desc() and ndesc_rx_set_on_ring() work around the
  overflow with BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX
  buffer size (and a 1-byte buffer2 when bfsize == BUF_SIZE_2KiB).
- norm_set_tx_desc_len_on_ring() likewise caps buffer1 at
  BUF_SIZE_2KiB - 1 (2047).

As Arun Iyengar measured on an Allwinner H616 (Orange Pi Zero2) [2],
even with 2047 programmed into a normal RX descriptor, the RX DMA only
fills 2044 bytes per buffer: a 2044-byte frame (including FCS) is
received in a single descriptor, while a 2045-byte frame spills into a
second descriptor.

Change BUF_SIZE_2KiB from 2048 to 2032 (2048 - 16) so it fits in the
11-bit normal descriptor size field and satisfies 4-, 8-, and 16-byte
bus width alignment across all cores, matching BUF_SIZE_16KiB, and drop
the now-unnecessary - 1 workarounds in ndesc_init_rx_desc(),
ndesc_rx_set_on_ring(), and norm_set_tx_desc_len_on_ring().

This patch was inspired by Arun Iyengar's recent patches. The author
found the referenced manuals and reviewed the bus width alignment
requirement; the patch and commit message were drafted with Antigravity
(AI coding assistant) under the author's direction and review,
compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
Allwinner H616 (Orange Pi Zero 2, chain mode) and Rockchip RK3328
(ROC-RK3328-CC, ring mode).

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
    https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac
[2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
    https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17@gmail.com

Fixes: 286a83721720 ("stmmac: add CHAINED descriptor mode support (V4)")
Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX descriptor")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/common.h    |  2 +-
 drivers/net/ethernet/stmicro/stmmac/descs_com.h | 10 ++++++----
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  2 +-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..947eac0170aa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -535,7 +535,7 @@ struct dma_features {
 #define BUF_SIZE_16KiB 16368
 #define BUF_SIZE_8KiB 8188
 #define BUF_SIZE_4KiB 4096
-#define BUF_SIZE_2KiB 2048
+#define BUF_SIZE_2KiB 2032
 
 /* Power Down and WOL */
 #define PMT_NOT_SUPPORTED 0
diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
index 9d1a94a4fa49..2aca5d6af109 100644
--- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
+++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
@@ -57,10 +57,10 @@ static inline void enh_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
 /* Normal descriptors */
 static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int bfsize)
 {
-	if (bfsize >= BUF_SIZE_2KiB) {
+	if (bfsize > BUF_SIZE_2KiB) {
 		int bfsize2;
 
-		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
+		bfsize2 = min(bfsize - BUF_SIZE_2KiB, BUF_SIZE_2KiB);
 		p->des1 |= cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
 						  bfsize2));
 	}
@@ -77,10 +77,12 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
 		p->des1 &= cpu_to_le32(~TDES1_END_RING);
 }
 
-/* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
+/* The maximum buffer 1 size is BUF_SIZE_2KiB, limited by the mask and
+ * bus width alignment.
+ */
 static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
 {
-	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
+	unsigned int buffer1_max_length = BUF_SIZE_2KiB;
 
 	if (unlikely(len > buffer1_max_length)) {
 		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
index d19bf7ca4db3..624290cafa68 100644
--- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
@@ -115,7 +115,7 @@ static void ndesc_init_rx_desc(struct dma_desc *p, int disable_rx_ic,
 
 	p->des0 |= cpu_to_le32(RDES0_OWN);
 
-	bfsize1 = min(bfsize, BUF_SIZE_2KiB - 1);
+	bfsize1 = min(bfsize, BUF_SIZE_2KiB);
 	p->des1 |= cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
 
 	if (descriptor_mode == STMMAC_CHAIN_MODE)
-- 
2.53.0


