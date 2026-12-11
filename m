Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDFE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RpEawzFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mVcSoqjIXNkETbZGu+NZ7wrwr9Ub3KVXeklg6A9r+2Q=; b=RpEawzFWUwxANM
	KYIG5zBTiYJiCJKXs5zlokvX3E9fg7rv2llXJvM2iy8Kl8SzQI/0/EjNfhXRrpdziOr0bM18BXJ6W
	2Ri44K+KIEee3pVHo7TJU1jCcnSEwqBZ3tPqQxcRZwQd97tM3mpH0CkCxfDN3KYwlVbFR0RxgUKEJ
	siKTFOo97585eH094Kf2cKOTGSoqVkSkyH00xow8zpPP8QrfOE/WdDwvbId5uOYhgiddAp9rc7C8k
	8pfNXjOEk73+aYIgMc7e+wAJiMDAnL/fwejImzqeZKYH5q6EsiqWYdwUU0Jh9LOZzmUzIUjaK7VOl
	8GvR81KcSWQRERtaHIww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqxn-0000000H9Qc-2xbl;
	Fri, 11 Dec 2026 03:06:27 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqxk-0000000H9NP-29jO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 03:06:25 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:15 +0800
Subject: [PATCH v9 03/10] EDAC/aspeed: Put the differences between chips in
 a table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-edac-v9-3-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=4213;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=kvoRZkz68UtEE8WqzTB3tF2ku5TF0xjFDnRmjkLyfmk=;
 b=FOojtFMWM4sjLpnW09hpQQHghQIkQjI0mqsvdKN0DHVelQq6UHQK0B4WP378q22kFEkI/wiur
 VeAp1kmFX6eCsDgbd5FuXf04hSB1wdN/FZcNa3hl5BRGdf9DGJFfdy+
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_190624_558781_C1E59631 
X-CRM114-Status: GOOD (  15.92  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which has its ECC enable and DRAM type bits in
a different register and supports DDR4 and DDR5 instead of DDR3 and
DDR4. With these in a table, it only needs one more entry.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 45 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 10 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index bedfea243ce7..d8e10df5a895 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -8,6 +8,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/spinlock.h>
@@ -29,7 +30,16 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct aspeed_mc {
+	u32 conf_reg;
+	u32 conf_ecc;
+	u32 conf_dram_type;
+	enum mem_type dram_type[2];
+	unsigned long mtype_cap;
+};
+
 struct driver_priv {
+	const struct aspeed_mc *mc;
 	void __iomem *regs;
 	/* serializes register updates */
 	spinlock_t lock;
@@ -196,12 +206,13 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 static int init_csrows(struct mem_ctl_info *mci)
 {
 	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	struct csrow_info *csrow = mci->csrows[0];
 	u32 nr_pages, dram_type;
 	struct dimm_info *dimm;
 	struct device_node *np;
 	struct resource r;
-	u32 reg04;
+	u32 conf;
 	int rc;
 
 	/* retrieve info about physical memory from device tree */
@@ -227,8 +238,8 @@ static int init_csrows(struct mem_ctl_info *mci)
 	nr_pages = resource_size(&r) >> PAGE_SHIFT;
 	csrow->last_page = csrow->first_page + nr_pages - 1;
 
-	reg04 = readl(priv->regs + ASPEED_MCR_CONF);
-	dram_type = (reg04 & ASPEED_MCR_CONF_DRAM_TYPE) ? MEM_DDR4 : MEM_DDR3;
+	conf = readl(priv->regs + mc->conf_reg);
+	dram_type = mc->dram_type[!!(conf & mc->conf_dram_type)];
 
 	dimm = csrow->channels[0]->dimm;
 	dimm->mtype = dram_type;
@@ -244,20 +255,25 @@ static int init_csrows(struct mem_ctl_info *mci)
 
 static int aspeed_probe(struct platform_device *pdev)
 {
+	const struct aspeed_mc *mc;
 	struct edac_mc_layer layers[2];
 	struct driver_priv *priv;
 	struct mem_ctl_info *mci;
 	void __iomem *regs;
-	u32 reg04;
+	u32 conf;
 	int rc;
 
+	mc = of_device_get_match_data(&pdev->dev);
+	if (!mc)
+		return -ENODEV;
+
 	regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
 	/* bail out if ECC mode is not configured */
-	reg04 = readl(regs + ASPEED_MCR_CONF);
-	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
+	conf = readl(regs + mc->conf_reg);
+	if (!(conf & mc->conf_ecc)) {
 		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
 		return -EPERM;
 	}
@@ -277,11 +293,12 @@ static int aspeed_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = mci->pvt_info;
+	priv->mc = mc;
 	priv->regs = regs;
 	spin_lock_init(&priv->lock);
 
 	mci->pdev = &pdev->dev;
-	mci->mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4;
+	mci->mtype_cap = mc->mtype_cap;
 	mci->edac_ctl_cap = EDAC_FLAG_SECDED;
 	mci->edac_cap = EDAC_FLAG_SECDED;
 	mci->scrub_cap = SCRUB_FLAG_HW_SRC;
@@ -337,10 +354,18 @@ static void aspeed_remove(struct platform_device *pdev)
 	edac_mc_free(mci);
 }
 
+static const struct aspeed_mc ast2400_mc = {
+	.conf_reg = ASPEED_MCR_CONF,
+	.conf_ecc = ASPEED_MCR_CONF_ECC,
+	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
+	.dram_type = { MEM_DDR3, MEM_DDR4 },
+	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+};
+
 static const struct of_device_id aspeed_of_match[] = {
-	{ .compatible = "aspeed,ast2400-sdram-edac" },
-	{ .compatible = "aspeed,ast2500-sdram-edac" },
-	{ .compatible = "aspeed,ast2600-sdram-edac" },
+	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_mc },
+	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_mc },
+	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2400_mc },
 	{},
 };
 

-- 
2.34.1


