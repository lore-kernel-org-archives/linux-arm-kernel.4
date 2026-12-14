Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D58606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qFl6O6Fu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAMyyiHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eDX+Qa4hwPSTZg4i8SKLlM+i2dVhiFmg0kF+Nepdpds=; b=qFl6O6Fu8EbT/E
	ztwbhXnw8nkHa3/48XS5fVqiLH6Bidyrnr4SGHqg9hcwP9K8cW9G+6uMVWgiNrVBFWbRrXAVfYFNd
	IadkqBF/gqvsquDifY1TOD0E5LawbIsjCMCsCtXE5y23DYgZGMFWLjV5IzYzvSgQ/3Fcdyezr5gSB
	9rOjlGdUWpcHsTmI1Gc6nPW0bkNrsC5tKczCMmWezhcaDVi1OQ9hf2JuKqrhFx/aM31TIzArRu0p5
	YZxLewC3Pm94dOleJdHP836P5y9+AdvAahD67PVelg4Ki2Uxczbgk/8WxqrK0wjjDu+9HXx6kxIOD
	qhMn4+jzd3zZHE6Oqv7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0M-00000008OXB-1v58;
	Mon, 14 Dec 2026 17:38:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA0L-00000008OWX-3arP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:38:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0EFD62346;
	Mon, 14 Dec 2026 17:38:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B461A1F00936;
	Mon, 14 Dec 2026 17:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269908;
	bh=eDX+Qa4hwPSTZg4i8SKLlM+i2dVhiFmg0kF+Nepdpds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fAMyyiHlQjdtUJB6pUrpMQpBdAAN9A8sTGWwb6SHN5rLxhgx2oaXKOkEGSCsjo/2r
	 2aYl/rwF42ChTCwwygswaONTwlY+kJRDShHX1QXf/6GOqZEvR2eVflQqilAiOWDb8r
	 4J+5YycTHnYDT1r0dWYsf4CeHEouvcE1yEz2/Y4RpsqEIpocbWlglSBAq/eoupH/vH
	 8BaxTBXYP5rL4PVXv98NWR91Rl8WKbtzM8yr/UASX9Mgy1KtOoQgtzEmGkgMCckzNV
	 QZ5z45DrRRV9uKbngsZDNQg9XG9wi98SXm9ZGdig2ZSxKsGBWDhmNyyIpn351cZdh3
	 MNaIw7syYbQIQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	netdev@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net 2/6] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding
Date: Tue, 15 Dec 2026 01:38:10 +0800
Message-ID: <20261214173815.1457826-3-wens@kernel.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

The EMAC RX_CTL1 RX_TH field (bits 5:4) encodes 00 = 64 bytes and
01 = 32 bytes (H616 user manual v1.0, 6.5.10; 10 = 96 and 11 = 128 bytes
as in the driver). The driver has the first two swapped.

The values are only used in RX threshold mode, which stmmac selects only
when the snps,force_thresh_dma_mode property is set. No Allwinner device
tree sets it, so no in-tree board is affected.

Discovered during datasheet and code inspection while working on
dwmac-sun8i jumbo frame support, and hardware-tested on Allwinner
H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
[wens@kernel.org: Added discovery background and hardware test results]
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
  snps,force_thresh_dma_mode before this fix: tc = 31 (< 32) programmed
  EMAC_RX_CTL1 = 0x41D00000 (00 = 64 B instead of 32 B), and tc = 63
  (< 64) programmed EMAC_RX_CTL1 = 0x41D00010 (01 = 32 B instead of
  64 B).
- After this fix (verified together with the following threshold-
  comparison fix) on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
  Pi Zero 3): swept module parameter tc across 32, 64, 96, and 128 and
  verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30) via ethtool -d.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 2ece7ba9dd73..acb7be45255d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD              BIT(1)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
-#define EMAC_RX_TH_32		0
-#define EMAC_RX_TH_64		(0x1 << 4)
+/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
+#define EMAC_RX_TH_32		(0x1 << 4)
+#define EMAC_RX_TH_64		0
 #define EMAC_RX_TH_96		(0x2 << 4)
 #define EMAC_RX_TH_128		(0x3 << 4)
 #define EMAC_RX_DMA_EN  BIT(30)
-- 
2.53.0


