Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89320608A20D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XFvE5HR0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bb4Aj8y2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vb+WHsXdbjEOvlEDFLBZIS3ZwCqRDzxsYELeJWIXk60=; b=XFvE5HR0S0yCbZJFH0VH/JIU0l
	WELxvaRHvo0/x251iUrcZlOWuQScZxPhIChEGc1aaKtLaBKVeraCVfsJd1hwfJhQS0HOnFcLNJ+hM
	N699vep1M42ul9aGQ4TBdjGSx369/PlWsjzEnIyuq5J6TxValicUvF8bGaYKx9oChleDd/0Y543k4
	KyqHtCs1MeiyvkZQNIo7JuMBrL67TjATCPKpoO7OHocl0OjX3rBg0ziIHh4nhSgFSNpZ7WGQ0We7Q
	tyMmN4Grj+65IssKOeMoLG2Pmc3fuJFfuTP6PtXMGN0L00+NeAv7j2/ItakYuSuBWuERIGLPjBN/x
	CsJSsvMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiRN-000000091ma-0g06;
	Mon, 21 Dec 2026 18:48:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiRL-000000091mS-3HF8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:48:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 494D54492D;
	Mon, 21 Dec 2026 18:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C568A1F000D9;
	Mon, 21 Dec 2026 18:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878935;
	bh=vb+WHsXdbjEOvlEDFLBZIS3ZwCqRDzxsYELeJWIXk60=;
	h=From:To:Cc:Subject:Date;
	b=Bb4Aj8y25KJqLqhbhfnMMF3zeiPOt35nnowoQpPy76zQSqBGFivisxBrhWiG4dGAi
	 4qyI3M+yuR1Np8k2BU3ZrOSLkUX95eFpn/76tTLtuN8w/LU7mgUT3ZmdeFQmgM3k3F
	 tuNMDIBY2Df30zf4CcadqtM9FWNp1hLEEiwh3rIIiByBjpKAliGUEUJA+hyefsToEt
	 H1hiNhykGV4AVZkMgH2h7SVy0IBUR3FKK2v/l22MbIQ2o67rPnTfC03RmyS3TXZfcP
	 PprXmqrUFZ/KvFY8aLuArHy9ub8UJT8B1/cUK7CX3GKYf+4GV6N+bSChjY4YIIBxeu
	 DWxhcUPmISfoA==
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
Subject: [PATCH net v3 0/2] net: stmmac: Fix normal descriptor and 8 KiB DMA buffer sizes
Date: Tue, 22 Dec 2026 02:48:32 +0800
Message-ID: <20261221184837.3003136-1-wens@kernel.org>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is v3 of the two standalone fixes ensuring stmmac RX DMA buffer
sizes fit within their descriptor bitfields and satisfy the 4/8/16-byte
DMA bus-width alignment requirement across all DWMAC cores.

Patch 1 leaves BUF_SIZE_2KiB (2048) untouched so enhanced-descriptor,
GMAC4, and XGMAC cores are unaffected, defines a new macro for the
16-byte-aligned 11-bit RX buffer size limit (2032 bytes) used in
stmmac_setup_dma_desc() (without calling stmmac_set_bfsize()) and
ndesc_init_rx_desc(), removes the broken RBS2 programming in
ndesc_rx_set_on_ring(), and replaces BUF_SIZE_2KiB - 1 with
FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047) in
norm_set_tx_desc_len_on_ring().

Patch 2 (code unchanged from v2) aligns BUF_SIZE_8KiB to 8176
(8192 - 16), keeping enhanced ring-mode dual-buffer 16 KiB RX within
BUF_SIZE_16KiB (2 * 8176 = 16352 <= 16368), and caps dma_buf_sz to
BUF_SIZE_8KiB for enhanced descriptors in chain mode.

Changes since v2:
- Patch 1: Leave BUF_SIZE_2KiB at 2048 and introduce NDESC_RX_BUF_MAX
  (= ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16)) for normal
  descriptors so enhanced-descriptor, GMAC4, and XGMAC cores do not
  bump MTU 2007..2022 from order-0 to order-1 allocations (addresses
  Sashiko Low finding, per discussion with Maxime).
- Patch 1: Retitle to "net: stmmac: Explicitly limit normal descriptor
  buffer sizes", correct the first Fixes tag to 48febf7e6476, and drop
  Maxime's and Lorenzo's Reviewed-by tags due to the code changes.
- Patch 2: No code changes; capitalize subject, add Fixes tag for
  b2f3a481c4cd, carry Maxime's and Lorenzo's Reviewed-by tags, and note
  that the enhanced chain-mode cap also lowers dma_buf_sz from 16368
  (order-3) to 8176 (order-2) for existing MTU 8163..9000 (addresses
  Sashiko Low finding).
- Both patches: Fold runtime reproduction symptoms (H616, RK3328,
  RK3568, and T527 silent payload corruption / page-pool leak) from
  the v2 netdev-bot+sinfo reply directly into the commit messages,
  clarify discovery/validation details, and add Cc: stable@vger.kernel.org.
- Link to v2:
  https://lore.kernel.org/r/20261213112607.477267-1-wens@kernel.org

Changes since v1:
- Patch 1: Remove broken RBS2 programming in ndesc_rx_set_on_ring(),
  cap dma_buf_sz for normal descriptors in stmmac_setup_dma_desc(),
  keep norm_set_tx_desc_len_on_ring() at
  FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047), and document the
  2033..2044 B single-descriptor RX trade-off.
- Patch 2: Cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in
  chain mode in stmmac_setup_dma_desc(), note the dual-buffer 16 KiB
  fit (2 * 8176 <= 16368), and document the 8177..8188 B chain-mode RX
  trade-off.
- Tighten commit-message wording on 64/128-bit alignment behavior to
  match the cited DWMAC 3.x manuals directly.
- Link to v1:
  https://lore.kernel.org/r/20261208145335.2357050-1-wens@kernel.org

Testing:
- Standalone testing (Patch 1 + Patch 2 on net):
  - Rockchip RK3328 (ROC-RK3328-CC, DWMAC1000 v3.50a, ring mode, normal
    descriptors): verified RDES1 = 0x800007f0 (RBS1 = 2032, RBS2 = 0,
    RDES3 = 0) at MTU 2022, clean ring-mode TX across 2028..2036 B
    Ethernet frames, byte-exact RX up to 2032 B (w/ FCS) and clean
    rx_length drops above 2032 B with zero DMA/MMC errors.
  - Allwinner H616 (Orange Pi Zero 2, dwmac-sun8i, chain mode, normal
    descriptors): verified RDES1 = 0x010007f0 (2032 B) at MTU 2022,
    lossless RX up to 2032 B (w/ FCS) and clean rx_length drops above
    2032 B.
  - Allwinner T527 (Orange Pi 4A, DWMAC4/5 v5.20a) and Rockchip RK3568
    (ROCK 3A, DWMAC4/5 v5.10a): verified RBSZ = 1536 at MTU 1500,
    RBSZ = 2048 at MTU 2020 (BUF_SIZE_2KiB unchanged), RBSZ = 8176 at
    MTU 4096/6000, and RBSZ = 16368 at MTU 8162; byte-exact UDP RX
    across 8172..8194 B Ethernet frames (zero 4-byte page-pool splice)
    and 32 MiB SHA-256 TCP at MTU 9000 with zero MMC/DMA errors.
- Full-stack jumbo-frame testing on Allwinner H3 (arm32), H616, T527,
  A733 (Radxa Cubie A7A, DWMAC4/5 v5.30a: RBSZ 1536/2048/8176/16368,
  90/90 byte-exact UDP echo up to 9014 B, 32 MiB bidir SHA-256 TCP at
  974.3/989.1 Mbps, and 802.1Q VLAN-100 at 989.0/990.9 Mbps, zero
  errors), and Rockchip RK3328 and RK3568, plus out-of-tree
  allmodconfig and allyesconfig W=1 builds and C=1 sparse checks on arm
  and arm64. Enhanced descriptors were compile-tested only.

Thanks
ChenYu

Chen-Yu Tsai (2):
  net: stmmac: Explicitly limit normal descriptor buffer sizes
  net: stmmac: Align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor
    field

 drivers/net/ethernet/stmicro/stmmac/common.h  |  2 +-
 drivers/net/ethernet/stmicro/stmmac/descs.h   |  4 ++++
 .../net/ethernet/stmicro/stmmac/descs_com.h   | 12 ++---------
 .../net/ethernet/stmicro/stmmac/norm_desc.c   |  4 ++--
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 24 +++++++++++++++++------
 5 files changed, 27 insertions(+), 19 deletions(-)

-- 
2.53.0

