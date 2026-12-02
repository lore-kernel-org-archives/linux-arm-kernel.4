Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343B4606A691
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jk+coEoI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lx2Nz7o1K00XflQc3vovXsCnhMfConqpu1PoUWYYTAE=; b=Jk+coEoIkgD0gx
	J8/lMENIDdwfRm/mM4SejV/Xv1xceMcOqxOmpT+Z3FxAlKdYxAXhB1nA/lMI0jGs7WL8NypdeBlF/
	zJlW+OXBPreqOFcilaipRrJblZAo45s9zNeHhbaFqvlX3Er+xcjDIDjhZFzMmWwpl+x8ThjYjpdAz
	dC+pQ2rG+yFTqYUbOjkNPQJ7t6n7IGz0hdxaZSCbTTl1hohBIAMM9/Q8vkV9aW1kaaexz5Sq6XjPM
	PQSRl0fpLqoqx0FsJJHu2SUDQwg4FiuT+ERPe2p/QyEsVsBH1ziec4U9Avuoh0uaxZlxPl9w9/QlG
	Zg0xog/r2myJ+GSL5ZGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYok6-0000000CUYM-3fZc;
	Wed, 02 Dec 2026 18:07:46 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYok4-0000000CUW7-2HCV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 18:07:46 +0000
Received: from [2a04:4540:1404:c8fc:172c:e560:a116:623] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYok1-00BMcl-0M;
	Wed, 02 Dec 2026 19:07:41 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH 2/2] spi: airoha: add support for AN7589
Date: Wed,  2 Dec 2026 19:07:35 +0100
Message-Id: <20261202180735.3591430-3-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202180735.3591430-1-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100744_579682_7DF3E46F 
X-CRM114-Status: GOOD (  16.62  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AN7589 NFI takes a 36 bit DMA address: the upper 4 bits go into a
second register at 0x88. Add match data with the width of the DMA
address, use it for the DMA mask and write the upper register only on
the AN7589, so the EN7581 and EN7523 never touch an offset they do not
document.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/spi/spi-airoha-snfi.c | 51 +++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
index 95bfde7c8e7f..ba2bf11e7f03 100644
--- a/drivers/spi/spi-airoha-snfi.c
+++ b/drivers/spi/spi-airoha-snfi.c
@@ -132,6 +132,8 @@
 #define REG_SPI_NFI_STA				0x0060
 #define REG_SPI_NFI_FIFOSTA			0x0064
 #define REG_SPI_NFI_STRADDR			0x0080
+#define REG_SPI_NFI_STRADDR_2			0x0088
+#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)
 #define REG_SPI_NFI_FDM0L			0x00a0
 #define REG_SPI_NFI_FDM0M			0x00a4
 #define REG_SPI_NFI_FDM7L			0x00d8
@@ -218,13 +220,33 @@ enum airoha_snand_cs {
 	SPI_CHIP_SEL_LOW,
 };
 
+struct airoha_snand_data {
+	u8 dma_addr_bits;
+};
+
 struct airoha_snand_ctrl {
 	struct device *dev;
 	struct regmap *regmap_ctrl;
 	struct regmap *regmap_nfi;
 	struct clk *spi_clk;
+	const struct airoha_snand_data *data;
 };
 
+static int airoha_snand_set_dma_addr(struct airoha_snand_ctrl *as_ctrl,
+				     dma_addr_t dma_addr)
+{
+	int err;
+
+	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
+			   lower_32_bits(dma_addr));
+	if (err || as_ctrl->data->dma_addr_bits <= 32)
+		return err;
+
+	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
+			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
+				       upper_32_bits(dma_addr)));
+}
+
 static int airoha_snand_set_fifo_op(struct airoha_snand_ctrl *as_ctrl,
 				    u8 op_cmd, int op_len)
 {
@@ -647,9 +669,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	if (err)
 		goto error_dma_mode_off;
 
-	/* set dma addr */
-	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
-			   dma_addr);
+	err = airoha_snand_set_dma_addr(as_ctrl, dma_addr);
 	if (err)
 		goto error_dma_unmap;
 
@@ -836,9 +856,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	if (err)
 		goto error_dma_mode_off;
 
-	/* set dma addr */
-	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
-			   dma_addr);
+	err = airoha_snand_set_dma_addr(as_ctrl, dma_addr);
 	if (err)
 		goto error_dma_unmap;
 
@@ -1051,8 +1069,23 @@ static const struct regmap_config spi_nfi_regmap_config = {
 	.max_register	= REG_SPI_NFI_SNF_NFI_CNFG,
 };
 
+static const struct airoha_snand_data airoha_en7581_snand_data = {
+	.dma_addr_bits = 32,
+};
+
+static const struct airoha_snand_data airoha_an7589_snand_data = {
+	.dma_addr_bits = 36,
+};
+
 static const struct of_device_id airoha_snand_ids[] = {
-	{ .compatible	= "airoha,en7581-snand" },
+	{
+		.compatible	= "airoha,an7589-snand",
+		.data		= &airoha_an7589_snand_data,
+	},
+	{
+		.compatible	= "airoha,en7581-snand",
+		.data		= &airoha_en7581_snand_data,
+	},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, airoha_snand_ids);
@@ -1073,6 +1106,7 @@ static int airoha_snand_probe(struct platform_device *pdev)
 
 	as_ctrl = spi_controller_get_devdata(ctrl);
 	as_ctrl->dev = dev;
+	as_ctrl->data = device_get_match_data(dev);
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -1114,7 +1148,8 @@ static int airoha_snand_probe(struct platform_device *pdev)
 		}
 	}
 
-	err = dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
+	err = dma_set_mask(as_ctrl->dev,
+			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
 	if (err)
 		return err;
 
-- 
2.34.1


