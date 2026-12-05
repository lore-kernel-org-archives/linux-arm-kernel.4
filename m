Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98D9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VqICfhwk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KykZrW7t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=; b=VqICfhwkL+MsHg
	1zeg0EmGWBSt1EWNn2Q5S4gkXS7NN8rx7YfG+iAFB5W0j5bTezMNIAHzrkDFJIJGanYGbMzyVcGhb
	H2biByEaNTaA5trFXiePqCXrucHa4QS4Iu/HEtli6sWiFYz9BTftrr93Gg0OqoKZUOBzbBfOls6X5
	3oQB3fcG7vVk6q4Uqxh4mz6bK39DqtRiEXzRdLDGv3R0Ol2QJZu9TYCknQzj3svuHHQi9QbpJQ/Ta
	bo1jixDf4Dp99kZQQ3V89OSItwlGgAjdIpu2JLlyN38G25IW+vdZc81Kl360ia3xSKxD75QvTREBf
	iYZdXop1qz6xiVc06Umw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTy-00000002hnX-2XWH;
	Sat, 05 Dec 2026 17:23:34 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTq-00000002hdH-0mSI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:32 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1125096a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491405; x=1797096205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=KykZrW7tXJsRSQT+kAK6RFHDVbUIBT+CcDoyILPdwndPERoZFnBNGZSUCOGukquf3P
         JZIO/HWLznrtxbJDAropt4ccGC8YQ9XSORWkzoOlxBRbKOgE4KNdFDt2NVjPOEgKCBBi
         5G9Y7tvzcdmiFdwstzfWvLuWjhJakZnbdoH7Q9WDVvQJOmhRRbwBzRnZO6VVgcLhHf1L
         GoTGpFYXI4Yev5Q2mI6f/kBZOyW5NCPe9tviaasm4AG/ojFRtgiVNEQ4hDO/suK0WPba
         M0RRT8cKzDW/Yc//PSkIuzRkYPxZGhQ5sJj2UfiQZcPdiIoK0CWhlcPqK0gn6hyWiZex
         vwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491405; x=1797096205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=Q9IhvK9Yz37bu+lCExDXcvihNC20/UOd/lfMxa2PxfwbXwEDeY7anSZtdWr7D6eVRy
         RIUK31vnlTqJEVv2YMDo1UXWUZL+yXyKouBonE3kvYMyy0fsysBxTkY6gDgZwGe2nDIS
         dFkKZTH8BU2Vq6M/Ocyx4JTneWp/+ccVIcna8TKC/k2G9lKCcTesmfth3AkUv23j0YH8
         fjAk6FGGdkvZNquC+AqU2rSzPprvwBTxscnLcAtojAeWzQrVo2MwI/gVfbWQbx12fqap
         Dt1lhGigCwrkp27SSbsu0bYGK0RcHHMyNp8JfmHzTVAXDd8E2iItyGMT26DQm6V4HuLf
         zr0g==
X-Forwarded-Encrypted: i=1; AL+hErFRteTY8eoJnguP4n4QDY4amT/Cb4iVNBTgFwo/RlSpFE6zWuP7QaJwF7aRXm3IA5RL5fiFHPWrZx3QeudkcHNn@lists.infradead.org
X-Gm-Message-State: AB4q+uHhXQn4AjUW0a0nzTPcXp84QB6As1yHOycF7ccmE6wUu5L/TgLq
	LOmMtYYahNMIdiWHxQiLVEnrCcFyRvIOLs27Ll5epHn/oQbm9bqlHrLv
X-Gm-Gg: AZFdTZdXwndp13EfAf6oF0/HudtGB1rz/dF3OSEGZBbJWIIyopmjnFZ3BvDkroI12IJ
	edpCZ7aeh5Ak6PSB5fAAvvYsl94Pg5yRCtTOhdrvU7fri8l/cG0vWAzMbokPGQPpWpvhCvKXKfP
	nFZlR1goVimC+OaT8PHrJzOF3rmgwFGhfRddY86rOtHzbWb75Pdb3YBxfyRwoKtKlgGnppucAnF
	iFhI21n4P3xbP7CdD/XQrcY7P2WyvcoqWsvPWp/rRrRMnzpVE5Wqm8pTYx0qYzDAd9jAX2Fd0xq
	LeDWSr5Zw3yAuygkQ/uqS4WCCRCB7jNjzv3QVIIdm5QgE1hYBCSEidxQPqXQv0vRy2y3feHI9C/
	/JMgUAH4TR4oV5rruGG10omXPnaKQqj73k3G3GtVxvZ4rgTO9zpygjFKlSVHi58E/ciwbkAN5Wx
	vGgkhxdc7r42SO0a3FUghpcf7nzknNAeowlLZm/K6t+317i5G10NtaXrYMWYhvGo4ClTrOGOl/A
	kS+H5DZkN3RV79j6byWRClJic69yfgqPB1WSHLup85a6+10tZljCzY6TGpDCqSLT+PSYqEKJKRV
	f1KruW772x3ySskzYo4uiYZqd1q3+ytOoaOfpxcXsDvOhjL+Y7Pm4LsZ9uZQy4NSykkr57eJ+dy
	gz0Vk8NPOcj9kOZrBUEoKxumE25G8h8ljqRmRQM+kCKd0
X-Received: by 2002:a17:90b:4fc1:b0:3b5:32db:124 with SMTP id 98e67ed59e1d1-3b5e0549415mr5599828a91.9.1796491405488;
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x support
Date: Sun,  6 Dec 2026 01:21:52 +0800
Message-ID: <20261205172152.3142989-14-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092326_326039_02D9A0D0 
X-CRM114-Status: GOOD (  19.00  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to port 6 of the embedded switch. It has no
MDIO_CFG to force the link with, so use the MAC operations of MT7628.

Add support for the RT305x SoCs.

Build tested only, as no RT305x hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 +++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  8 +++-
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index d442c33ee8..e71607feed 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -997,7 +997,7 @@ static void rt5350_mac_link_up(struct phylink_config *config,
 {
 }
 
-/* MT76x8 (rt5350-eth) does not expose any MAC control registers */
+/* RT305x and MT76x8 (rt5350-eth) do not expose any MAC control registers */
 static const struct phylink_mac_ops rt5350_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt5350_mac_link_down,
@@ -1050,7 +1050,7 @@ static void rt2880_mac_link_up(struct phylink_config *config,
 		RT_MDIO_RX_SKEW | RT_MDIO_TX_SKEW, val, RT_MDIO_CFG(mac->id));
 }
 
-/* RT2880 family GMACs force the link through MDIO_CFG */
+/* RT2880 family RGMII GMACs force the link through MDIO_CFG */
 static const struct phylink_mac_ops rt2880_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt2880_mac_link_down,
@@ -3673,7 +3673,7 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 	val &= ~0xffff;
 
 	/* take frames up to 2 KB, the RX buffer size */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880)) {
+	if (eth->soc->rt_jumbo) {
 		val &= ~RT_GDMA_JMB_LEN;
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
@@ -4293,7 +4293,8 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
 		RT_FE_GLO_CFG);
 
-	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
+	if (eth->soc->pse_fq_cfg)
+		mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
 	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
 		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
@@ -5140,10 +5141,10 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 			  mac->phylink_config.supported_interfaces);
 	}
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
-		mac_ops = &rt5350_phylink_ops;
-	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880 | MTK_RGMII))
 		mac_ops = &rt2880_phylink_ops;
+	else if (mtk_is_ralink(eth))
+		mac_ops = &rt5350_phylink_ops;
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_2P5GPHY) &&
 	    id == MTK_GMAC2_ID)
@@ -5191,6 +5192,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH - MTK_RX_ETH_HLEN;
+	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880) &&
+		 !eth->soc->rt_jumbo)
+		eth->netdev[id]->max_mtu = ETH_DATA_LEN;
 	else
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN;
 
@@ -5851,6 +5855,7 @@ static const struct mtk_soc_data rt2880_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data = {
 	},
 };
 
+static const struct mtk_soc_data rt3050_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT305X_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT3883,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.version = 1,
+	.tx = {
+		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = RT_INT_TX_DLY,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+	.rx = {
+		.desc_size = sizeof(struct mtk_rx_dma),
+		.irq_done_mask = RT_INT_RX_DLY,
+		.dma_l4_valid = RX_DMA_L4_VALID_PDMA,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5876,6 +5905,7 @@ static const struct mtk_soc_data rt3883_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT3883_PSE_FQ_256Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5928,6 +5958,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
 	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
+	{ .compatible = "ralink,rt3050-eth", .data = &rt3050_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index fbcdcbd849..716dac1536 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1180,6 +1180,8 @@ enum mkt_eth_capabilities {
 
 #define RT3883_CAPS  (MTK_RGMII | MTK_SHARED_INT | MTK_SOC_RT2880)
 
+#define RT305X_CAPS  (MTK_SHARED_INT | MTK_SOC_RT2880)
+
 struct mtk_tx_dma_desc_info {
 	dma_addr_t	addr;
 	u32		size;
@@ -1257,7 +1259,10 @@ struct mtk_reg_map {
  * @foe_entry_size		Foe table entry size.
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
- * @pse_fq_cfg			PSE free queue config of the RT2880 family.
+ * @pse_fq_cfg			PSE free queue config of the RT2880 family,
+ *				0 keeps the reset value.
+ * @rt_jumbo			Bool indicating that the RT2880 family GDMA
+ *				has a jumbo frame limit.
  * @desc_size			Tx/Rx DMA descriptor size.
  * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
@@ -1279,6 +1284,7 @@ struct mtk_soc_data {
 	bool		has_accounting;
 	bool		disable_pll_modes;
 	u32		pse_fq_cfg;
+	bool		rt_jumbo;
 	struct {
 		u32	desc_size;
 		u32	irq_done_mask;
-- 
2.53.0


