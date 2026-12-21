Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607A8606AB06
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RtDVeCsj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fdbpk6nj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6YpYcnOPQ0XLMFM2ev/7uMg0fB/8w2JF2UYgnozcnL8=; b=RtDVeCsjM+UZ94
	Td87XkXZTwJo6WawM+DWed9MNqwdeq2cJJPa0wtMy19/FT2US2CIR/rGvKNJwIfM2RsOzMRHHRGy1
	7dxl53aXUi64foopkgGJ+Lu/Ka9fgerAU28gR7lnN7NQx9qGD0FaMF6HMxztqNAqYZ+m7Tr7LPvTR
	FkMgViM6NJolimi9DH2bVv5phCxdX1aexof+UKkyaYgmft133vQlcZwhpUQpWk0z+xFn1SUQCXTlC
	RoAqJzeGJ3Zt7jMjHHvfPR7h3DysFv0fUodFROJ9KTejkD1JjJg4TBtgnI3NW5Dq+FBsYN3e7s+m/
	crbXRVNOm6NzLbazBLyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiRU-000000091ob-1PGE;
	Mon, 21 Dec 2026 18:49:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiRR-000000091nq-1nik
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:49:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31B764113B;
	Mon, 21 Dec 2026 18:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854EE1F000DE;
	Mon, 21 Dec 2026 18:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878941;
	bh=6YpYcnOPQ0XLMFM2ev/7uMg0fB/8w2JF2UYgnozcnL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fdbpk6nji+fgdleFamzX0/K6Sm4jRO5f5n/Y0Dwd+l1H1Sprvsd15VpBzbVtMxzXR
	 XjK2Ap5uK0bvuRLzjq2eXUI252CxjsTHrJHd1Z4Plzql3aTNZehect/FElOe67A+JK
	 T4owaSI6wfbIcleddpCfp7RexNy5iHvLXNUjmmFlfa8FxqMXF/d2S5iafwZyCvpB/s
	 yjB+2EZQFGeMB/tJecYnbC3PRAthXK6ELP4FkFIEP2XP7z6rMbsB2I37Gnu+9OHJMM
	 /5ucGYwzVEfuUO9TUkbBYpskVSWmtvKtkNtr/1zVdIU6/c3M2XY5y5akK7nbTqkdxC
	 Nck8l0URyVFAw==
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
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3 2/2] net: stmmac: Align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
Date: Tue, 22 Dec 2026 02:48:34 +0800
Message-ID: <20261221184837.3003136-3-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221184837.3003136-1-wens@kernel.org>
References: <20261221184837.3003136-1-wens@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
128-bit buses) [1]; otherwise hardware behavior is undefined. 8188 is
only 4-byte aligned. On Rockchip RK3568 (DWMAC4/5 v5.10a, 64-bit DMA)
and Allwinner T527 (DWMAC4/5 v5.20a, 64-bit DMA) at MTU 8162, the
hardware end up only writing 8184 bytes, with the last four bytes
spilling into a second descriptor. The last unwritten bytes in the
buffer are stale memory and get passed back to userspace. The actual
last 4 bytes of the packet are lost.

In addition, in enhanced ring-mode 16 KiB RX (where des3 = des2 +
BUF_SIZE_8KiB and RBS1 = RBS2 = BUF_SIZE_8KiB), 2 * 8188 = 16376
exceeded BUF_SIZE_16KiB (16368) and pp_params.max_len by 8 bytes.

Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2048), and keeping dual-
buffer ring-mode RX (2 * 8176 = 16352) within BUF_SIZE_16KiB.

Also cap dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
enhanced descriptors in chain mode, where des3 holds the next-descriptor
pointer and hardware can only write up to BUF_SIZE_8KiB bytes into
buffer 1. Otherwise, lowering BUF_SIZE_8KiB shifts the stmmac_set_bfsize()
8 KiB/16 KiB threshold down to MTU 8151..8162 and allocates 16 KiB
buffers that chain-mode descriptors cannot use. For the existing MTU
8163..9000 range in enhanced chain mode (where stmmac_set_bfsize()
previously already returned BUF_SIZE_16KiB despite chain mode never
using buffer 2), this cap also lowers dma_buf_sz from 16368 to 8176
(reducing page-pool allocation order from 3 to 2 on 4 KiB pages).

Note that until multi-descriptor RX is supported for enhanced descriptors,
frames of 8177..8188 bytes in enhanced chain mode (on 32-bit DMA where
8188 was previously valid) span two descriptors and are dropped by
enh_desc_get_rx_status().

This issue was discovered while auditing the other BUF_SIZE_* definitions
against the DWMAC DMA bus-width alignment requirement; tests and changes
were done using the Antigravity coding agent to verify the issue.
Hardware-tested on Allwinner T527/A733 and Rockchip RK3566/RK3568.
Enhanced descriptors were compile-tested only as I don't have any hardware
that supports it.

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
    https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac

Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
Fixes: b2f3a481c4cd ("net: stmmac: Enable 16KB buffer size")
Cc: stable@vger.kernel.org
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v2:
- No code changes; capitalized subject, added Fixes tag for b2f3a481c4cd,
  and carried Maxime's and Lorenzo's Reviewed-by tags.
- Fold runtime reproduction symptoms (RK3568 and T527 silent RBSZ
  truncation to 8184 B and 4-byte page-pool leak) into commit message.
- Note that the enhanced chain-mode cap also lowers dma_buf_sz from
  16368 (order-3) to 8176 (order-2) for existing MTU 8163..9000
  (addresses Sashiko Low finding).

Changes since v1:
- Cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in chain mode
  in stmmac_setup_dma_desc() (addresses Sashiko finding for MTU
  8151..8162).
- Document the dual-buffer 16 KiB ring-mode fit (2 * 8176 <= 16368) and
  the 8177..8188 B chain-mode drop trade-off.

Testing details:
- Allwinner T527 (Orange Pi 4A, dwmac-sun55i / DWMAC4/5 v5.20a):
  reproduced bug and verified fix on unmodified kernels at MTU 4096,
  6000, 8162, and 9000 (DMA_CH0_RX_CONTROL = 0x00083FE1 / RBSZ = 8176
  at MTU 4096/6000, 0x00087FE1 / RBSZ = 16368 at MTU 8162/9000).
- Allwinner A733 (Radxa Cubie A7A, dwmac-sun55i / DWMAC4/5 v5.30a):
  verified RBSZ = 8176 at MTU 6000 and RBSZ = 16368 at MTU 8162/9000,
  90/90 byte-exact UDP echo across 8172..8194 B up to 9014 B, 32 MiB
  bidir SHA-256 TCP (974.3/989.1 Mbps), and 802.1Q VLAN-100
  (989.0/990.9 Mbps) with zero MMC/DMA errors.
- Rockchip RK3568 (ROCK 3A, DWMAC4/5 v5.10a): reproduced bug and
  verified fix on unmodified kernels at MTU 6000/8162 (RBSZ = 8176 and
  16368), byte-exact UDP RX across 8172..8194 B Ethernet frames (zero
  4-byte page-pool splice), and 32 MiB SHA-256 TCP at MTU 9000 with
  zero MMC/DMA errors (also tested on RK3566 Quartz64 Model B on v2).
- Compile-tested with W=1 C=1 (sparse) on arm and arm64 (enhanced
  descriptors were compile-tested only).
---
 drivers/net/ethernet/stmicro/stmmac/common.h      | 2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..da6331ec1003 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -521,7 +521,7 @@ struct dma_features {
 
 /* RX Buffer size must be multiple of 4/8/16 bytes */
 #define BUF_SIZE_16KiB 16368
-#define BUF_SIZE_8KiB 8188
+#define BUF_SIZE_8KiB 8176
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2048
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 3517f1718552..05c8b38c5646 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4136,6 +4136,13 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, unsigned int mtu)
 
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


