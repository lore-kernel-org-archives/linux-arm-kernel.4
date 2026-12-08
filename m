Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A430606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z9eMWSdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5xKAEGLJLU5iLYzeBtnm1SZR+vr4/ZiHhb5U9mupbzM=; b=z9eMWSdGQJJ5zeUZlLnY6ez82H
	UcTT0bpyXaoyVMhphEA2lhPcX4vyQrY58XZMOq86sq3XpGr+NecPo1Rh3eV8Q6Klbj7V/O2JfWPQS
	14nClAzjXuWLxVtZwBfhzGmFiMDm5AiWVM9TNL6iw9huc+kyoCXHYHWEdxMc6Cl+9TL3hr7ddYmwi
	zyjQV52gKNV0KoRgWaLE/3W8+pfGPBEXldNKAJDOlvsYoo6moAU8l62mjQL4O/Tv3pTecTro9W8N0
	m5qDOleKbVORXXymOX3AEkbmWH2X2LxASf2ECqty2rD0qY8swcprnp2EOellmAhjTbNz8UGiFBHG+
	7iRy/2cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayub-00000009o8N-1uNH;
	Tue, 08 Dec 2026 17:23:33 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayuV-00000009o6r-2Mwu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:23:29 +0000
Received: from [2a04:4540:1401:46fc:cdb8:d0d6:9516:1710] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xayuP-00GHtf-01;
	Tue, 08 Dec 2026 18:23:21 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH] spi: airoha: rename the upper DMA address register
Date: Tue,  8 Dec 2026 18:23:15 +0100
Message-Id: <20261208172315.714522-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_092327_609038_7D88E71E 
X-CRM114-Status: GOOD (  11.26  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Name the register that holds the upper bits of the DMA address
REG_SPI_NFI_STRADDR_HIGH and its field SPI_NFI_STRADDR_HIGH. Split the
combined error and address width check of airoha_snand_set_dma_addr()
into two checks. No functional change.

Suggested-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: John Crispin <john@phrozen.org>
---
Lorenzo reviewed v2 of the AN7589 series [1] after it was applied to
for-7.5 as commit 87992caa3f3b ("spi: airoha: add support for AN7589").
This patch has the two changes he asked for.

[1] https://lore.kernel.org/r/axQVXfr1cDKrTYtx@lore-desk

 drivers/spi/spi-airoha-snfi.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
index aa4b56d1d5cb..46b31112662f 100644
--- a/drivers/spi/spi-airoha-snfi.c
+++ b/drivers/spi/spi-airoha-snfi.c
@@ -132,8 +132,8 @@
 #define REG_SPI_NFI_STA				0x0060
 #define REG_SPI_NFI_FIFOSTA			0x0064
 #define REG_SPI_NFI_STRADDR			0x0080
-#define REG_SPI_NFI_STRADDR_2			0x0088
-#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)
+#define REG_SPI_NFI_STRADDR_HIGH		0x0088
+#define SPI_NFI_STRADDR_HIGH			GENMASK(3, 0)
 #define REG_SPI_NFI_FDM0L			0x00a0
 #define REG_SPI_NFI_FDM0M			0x00a4
 #define REG_SPI_NFI_FDM7L			0x00d8
@@ -239,11 +239,14 @@ static int airoha_snand_set_dma_addr(struct airoha_snand_ctrl *as_ctrl,
 
 	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
 			   lower_32_bits(dma_addr));
-	if (err || as_ctrl->data->dma_addr_bits <= 32)
+	if (err)
 		return err;
 
-	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
-			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
+	if (as_ctrl->data->dma_addr_bits <= 32)
+		return 0;
+
+	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_HIGH,
+			    FIELD_PREP(SPI_NFI_STRADDR_HIGH,
 				       upper_32_bits(dma_addr)));
 }
 

base-commit: eb24b7bb307a3f2d63dba3d89c5758f2fe44ea1f
-- 
2.34.1


