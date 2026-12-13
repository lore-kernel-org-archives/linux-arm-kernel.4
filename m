Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3FB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VjMYAwQE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GusHw+40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cLWrRlobzlbwIFmeeAmrVNN2SMrd+FCCgDV5fEfxsBE=; b=VjMYAwQEJU+VIfveQVuQwjr6FP
	r6CmyrBBuBRlhXYSJ+kbkklvJrhkQ/RLjQRG56EHHYMHaYiYu2blmdlrlC9/ZsDCjhd3+eH8nvi96
	NrQbyBji1jdfaHd2REhVaE4IuXqqsy46P48H0yDUtRohAWx+FsdPgOO3g9q4wdxIaMIcFJO9R+1Z6
	z+cHJIHcTaCI0W2foFL+D+/9Jbubfs8mt0NKZoYC63Y+sQiLq2lKgztUsvheOEMAg9/0dm7cVmdNX
	CxHrN+gqounQy1B4wxlTerZYAJXzKLcmZCmdAQa3CR+VLmT56z9cyA8RoYtd/BYqnA7KIxHq51l+h
	SzF6QRyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchih-00000004hnC-32VU;
	Sun, 13 Dec 2026 11:26:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchid-00000004hku-2tLn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:26:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DC41410E4;
	Sun, 13 Dec 2026 11:26:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AB71F00936;
	Sun, 13 Dec 2026 11:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161179;
	bh=cLWrRlobzlbwIFmeeAmrVNN2SMrd+FCCgDV5fEfxsBE=;
	h=From:To:Cc:Subject:Date;
	b=GusHw+40JWYH0ujeFpQ6QmqSx8G8aBZpikcEawQs33NkbjhZniHKSB10O4OMpgYq+
	 PNiW+b+4SPn72MKSgfDxlIf5hKTF2ZJdS7oLlaP1EvDfod+rxDt0Wi42Si+hKb5C7q
	 mgtyJxSgv+xpSGVrMVYoxVAtRScZx9O/WQDOLrLwcHSA2or9TxjC4B6FZQJYmQWmhn
	 NxClTBxzlUEpc8vj+YUxmyjfuHIdUCJCFUyJeMzuGumTcRF+G/BQ0++HUtb9hlJREG
	 UdXuiZuF2ZteGKOFSeWFsP3PcwgxDE98euB4QFVeHJKLs/n12G8qYDFGxsHKgmu5Cx
	 9xIh/y7clGHcA==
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
Subject: [PATCH net v2 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
Date: Sun, 13 Dec 2026 19:26:04 +0800
Message-ID: <20261213112607.477267-1-wens@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is v2 of the two standalone fixes aligning BUF_SIZE_2KiB and
BUF_SIZE_8KiB to 16 bytes so RX buffer sizes fit within their respective
descriptor fields and satisfy the 4/8/16-byte DMA bus-width alignment
requirement across all DWMAC cores.

Patch 1 aligns BUF_SIZE_2KiB to 2032 (2048 - 16), drops the unaligned
2047 workaround in ndesc_init_rx_desc(), removes the broken RBS2
programming in ndesc_rx_set_on_ring() (where RDES3 never has a valid
buffer 2 address for normal descriptors), caps dma_buf_sz to
BUF_SIZE_2KiB for normal descriptors, and keeps ring-mode TX buffer 1
at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047).

Patch 2 aligns BUF_SIZE_8KiB to 8176 (8192 - 16) (also ensuring
enhanced ring-mode dual-buffer 16 KiB RX stays within BUF_SIZE_16KiB:
2 * 8176 = 16352 <= 16368) and caps dma_buf_sz to BUF_SIZE_8KiB for
enhanced descriptors in chain mode so MTU 8151..8162 does not allocate
unused 16 KiB buffers.

Changes since v1:
- Patch 1: remove broken RBS2 programming in ndesc_rx_set_on_ring() and
  cap dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
  stmmac_setup_dma_desc() (fixes Sashiko critical finding on ring-mode
  RX DMA to uninitialized RDES3).
- Patch 1: keep norm_set_tx_desc_len_on_ring() at
  FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047) instead of BUF_SIZE_2KiB
  (fixes Sashiko finding on ring-mode TX spilling 2033..2047 B buffers
  into uninitialized TDES3).
- Patch 1: drop inaccurate chain_mode.c/ring_mode.c TX overflow claim
  from the commit message, clarify that ring-mode RX buffer 2 for normal
  descriptors was already broken, and document the 2033..2044 B
  single-descriptor RX trade-off.
- Patch 2: cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in
  chain mode in stmmac_setup_dma_desc(), note the dual-buffer 16 KiB
  fit (2 * 8176 <= 16368), and document the 8177..8188 B chain-mode RX
  trade-off.
- Tighten commit-message wording on 64/128-bit alignment behavior to
  match the cited DWMAC 3.x manuals directly.
- Drop Maxime's Reviewed-by tags due to the code changes in v2.
- Leave macro naming/style cleanups (per David Laight's comments) for a
  possible follow-up outside these fixes; BUF_SIZE_4KiB (4096) does not
  need to be changed as it is already 16-byte aligned and is an
  intermediate step rather than a descriptor bitfield limit.
- Link to v1: https://lore.kernel.org/r/20261208145335.2357050-1-wens@kernel.org

Further plans:
These two patches remain prerequisites for follow-up net-next work
adding full multi-descriptor RX/TX jumbo frame support (and FIFO
fallback handling) for normal- and enhanced-descriptor cores (including
dwmac-sun8i), along with a few smaller standalone fixes. Note that the
dev->mtu live-reopen fix and James Hilliard's RX checksum capability fix
mentioned in v1 have since been applied. See the v1 cover letter above
for the full background and overlap discussion.

Testing:
- Standalone testing with only these two patches (plus the now-merged
  dev->mtu reopen fix):
  - Rockchip RK3328 (ROCK Pi E, DWMAC1000 v3.50a, ring mode, normal
    descriptors): verified RDES1 = 0x800007f0 (RBS1 = 2032, RBS2 = 0,
    RDES3 = 0) across MTU 2000..2022, byte-exact ring-mode TX across
    2028..2036 B Ethernet frames, clean RX pass up to 2032 B (w/ FCS)
    and clean rx_length drops above 2032 B with zero DMA/IOMMU errors.
  - Allwinner H616 (Orange Pi Zero 2, dwmac-sun8i, chain mode, normal
    descriptors): verified RDES1 = 0x010007f0 (2032 B) at MTU 2022,
    lossless RX up to 2032 B (w/ FCS) with clean rx_length drops above
    2032 B, and byte-exact TX up to dwmac-sun8i's default 2048 B TX
    frame limit (2044 B Ethernet + 4 B FCS).
  - Rockchip RK3566 (Quartz64 Model B, DWMAC4/5): verified RX UDP across
    MTU 1500/2000/2020/6000/8155/9000, TX UDP at MTU 6000/8155, and
    bidirectional 32 MiB SHA-256 TCP at MTU 9000.
- Full-stack testing on additional SoCs (Allwinner H6/H618/T527,
  Rockchip RK3399/RK3568, Amlogic S905D3) and W=1 C=1 compile checks on
  arm and arm64. Enhanced descriptors were compile-tested only.


Thanks
ChenYu


Chen-Yu Tsai (2):
  net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor
    field
  net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor
    field

 drivers/net/ethernet/stmicro/stmmac/common.h  |  4 +--
 .../net/ethernet/stmicro/stmmac/descs_com.h   | 12 ++------
 .../net/ethernet/stmicro/stmmac/norm_desc.c   |  4 +--
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 28 +++++++++++++++----
 4 files changed, 28 insertions(+), 20 deletions(-)

-- 
2.53.0


