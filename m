Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EAC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r23i9AF+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NbX898gCyHc00PkTWOPTIEkmieAjB3q2ydR1icK57rQ=; b=r23i9AF+eXZcIxbULWHal716e8
	E+MHv4Otx2BWJ2/Zmu2VsyUU6UZqtPdvyLGdKt+t2MHuRIwVm5xDnw440ZsU3Xec/akf02b2/fV4Q
	4xeZdGnkLVYEAEVQEpn1EeO+tB6bnbHlLiIgGhdP7M4JRXkcpHhzcTmVfAaGcj2Le1+MtgIHzPRd9
	Q1g4H4cEiLiYanHQMqYtBXTxgUrfaL1CjQf/0qaOCmenOCbGcy7Te/tFJisRbf7sM7f6Qt4IyMBLT
	mFELFl/ydmcfRp1pfHueJE8KdX/ZQxiWUqySB0KJNajMQWrWdabE0lAGljX4T6lyBcP4X603GSjvi
	8YQQ71hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPXM-00000003I0Y-2AjO;
	Sat, 12 Dec 2026 16:01:28 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPXE-00000003Hux-1TIJ;
	Sat, 12 Dec 2026 16:01:23 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNw9-000000005MD-2EpE;
	Sat, 12 Dec 2026 16:01:13 +0000
Date: Sat, 12 Dec 2026 16:01:10 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 6/6] media: synopsys: csi2rx: handle the error interrupts
Message-ID: <6f3023b81339f0fedc9a70ab6eac51201b3071b1.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080121_199503_96127D89 
X-CRM114-Status: GOOD (  21.31  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The receiver reports lost synchronisation, frame boundary and sequence
errors, CRC and ECC results and unknown data types in two clear-on-read
registers with an interrupt line each. The driver masks all of them, so
a link that drops packets, and with them image lines, leaves no trace.

Request the err1 and err2 interrupts where the firmware names them,
unmask the sources while the receiver runs and count each class in
debugfs. The unrecognised data type source stays masked as in the
vendor driver. The masks are written again in the runtime resume, which
resets the block.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- rebased onto the Y8/Y10 support and the D-PHY testclr fix
- v1: https://lore.kernel.org/linux-media/cc10d5865e0685d07305490e25bd425eadd43582.1793702189.git.daniel@makrotopia.org/

 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 122 +++++++++++++++++-
 1 file changed, 117 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a14de5..10634843ad9eb 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -9,7 +9,9 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/debugfs.h>
 #include <linux/delay.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -54,6 +56,18 @@
 
 #define IPI_MEM_FLUSH_AUTO		BIT(8)
 
+#define ERR1_PHY_SOT_SYNC GENMASK(3, 0)
+#define ERR1_FRAME_BOUNDARY GENMASK(7, 4)
+#define ERR1_FRAME_SEQUENCE GENMASK(11, 8)
+#define ERR1_FRAME_DATA GENMASK(15, 12)
+#define ERR1_CRC GENMASK(28, 24)
+
+#define ERR2_PHY_ESCAPE GENMASK(3, 0)
+#define ERR2_PHY_SOT GENMASK(7, 4)
+#define ERR2_ECC_CORRECTED GENMASK(11, 8)
+#define ERR2_DATA_TYPE GENMASK(15, 12)
+#define ERR2_PHY_CODE BIT(24)
+
 enum dw_mipi_csi2rx_regs_index {
 	DW_MIPI_CSI2RX_N_LANES,
 	DW_MIPI_CSI2RX_RESETN,
@@ -100,6 +114,25 @@ struct dw_mipi_csi2rx_format {
 	u8 csi_dt;
 };
 
+struct dw_mipi_csi2rx_error {
+	enum dw_mipi_csi2rx_regs_index reg;
+	u32 mask;
+	const char *name;
+};
+
+static const struct dw_mipi_csi2rx_error dw_mipi_csi2rx_errors[] = {
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_PHY_SOT_SYNC, "phy_sot_sync" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_BOUNDARY, "frame_boundary" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_SEQUENCE, "frame_sequence" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_DATA, "frame_data" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_CRC, "crc" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_ESCAPE, "phy_escape" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_SOT, "phy_sot" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_ECC_CORRECTED, "ecc_corrected" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_DATA_TYPE, "data_type" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_CODE, "phy_code" },
+};
+
 struct dw_mipi_csi2rx_device {
 	struct device *dev;
 
@@ -108,6 +141,9 @@ struct dw_mipi_csi2rx_device {
 	unsigned int clks_num;
 	struct phy *phy;
 	struct reset_control *reset;
+	bool err_irqs;
+	struct dentry *debugfs_dir;
+	unsigned long error_count[ARRAY_SIZE(dw_mipi_csi2rx_errors)];
 
 	const struct dw_mipi_csi2rx_format *formats;
 	unsigned int formats_num;
@@ -353,6 +389,73 @@ static inline u32 dw_mipi_csi2rx_read(struct dw_mipi_csi2rx_device *csi2,
 	return readl(dw_mipi_csi2rx_get_regaddr(csi2, index));
 }
 
+static void dw_mipi_csi2rx_mask_errors(struct dw_mipi_csi2rx_device *csi2,
+				       u32 msk1, u32 msk2)
+{
+	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK1))
+		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK1, msk1);
+
+	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK2))
+		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK2, msk2);
+}
+
+static irqreturn_t dw_mipi_csi2rx_err_isr(int irq, void *ctx)
+{
+	struct dw_mipi_csi2rx_device *csi2 = ctx;
+	const struct dw_mipi_csi2rx_error *error;
+	unsigned int i;
+	u32 err[2];
+
+	err[0] = dw_mipi_csi2rx_read(csi2, DW_MIPI_CSI2RX_ERR1);
+	err[1] = dw_mipi_csi2rx_read(csi2, DW_MIPI_CSI2RX_ERR2);
+	if (!err[0] && !err[1])
+		return IRQ_NONE;
+
+	for (i = 0; i < ARRAY_SIZE(dw_mipi_csi2rx_errors); i++) {
+		error = &dw_mipi_csi2rx_errors[i];
+		if (err[error->reg - DW_MIPI_CSI2RX_ERR1] & error->mask)
+			csi2->error_count[i]++;
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int dw_mipi_csi2rx_request_irqs(struct dw_mipi_csi2rx_device *csi2,
+				       struct platform_device *pdev)
+{
+	static const char *const names[] = { "err1", "err2" };
+	unsigned int i;
+	int irq, ret;
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		irq = platform_get_irq_byname_optional(pdev, names[i]);
+		if (irq == -ENXIO)
+			continue;
+		if (irq < 0)
+			return irq;
+
+		ret = devm_request_irq(&pdev->dev, irq, dw_mipi_csi2rx_err_isr,
+				       0, dev_name(&pdev->dev), csi2);
+		if (ret)
+			return ret;
+
+		csi2->err_irqs = true;
+	}
+
+	return 0;
+}
+
+static void dw_mipi_csi2rx_debugfs_init(struct dw_mipi_csi2rx_device *csi2)
+{
+	unsigned int i;
+
+	csi2->debugfs_dir = debugfs_create_dir(dev_name(csi2->dev), NULL);
+
+	for (i = 0; i < ARRAY_SIZE(dw_mipi_csi2rx_errors); i++)
+		debugfs_create_ulong(dw_mipi_csi2rx_errors[i].name, 0444,
+				     csi2->debugfs_dir, &csi2->error_count[i]);
+}
+
 static const struct dw_mipi_csi2rx_format *
 dw_mipi_csi2rx_find_format(struct dw_mipi_csi2rx_device *csi2, u32 mbus_code)
 {
@@ -435,6 +538,9 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 	if (csi2->drvdata->dphy_deassert_reset)
 		csi2->drvdata->dphy_deassert_reset(csi2);
 
+	if (csi2->err_irqs)
+		dw_mipi_csi2rx_mask_errors(csi2, 0, ERR2_DATA_TYPE);
+
 	dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_RESETN, 1);
 
 	if (csi2->drvdata->ipi_enable)
@@ -449,11 +555,7 @@ static void dw_mipi_csi2rx_stop(struct dw_mipi_csi2rx_device *csi2)
 
 	dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_RESETN, 0);
 
-	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK1))
-		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK1, ~0);
-
-	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK2))
-		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK2, ~0);
+	dw_mipi_csi2rx_mask_errors(csi2, ~0, ~0);
 }
 
 static const struct media_entity_operations dw_mipi_csi2rx_media_ops = {
@@ -1000,6 +1102,10 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(csi2->reset),
 				     "failed to get reset\n");
 
+	ret = dw_mipi_csi2rx_request_irqs(csi2, pdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request irqs\n");
+
 	csi2->formats = formats;
 	csi2->formats_num = ARRAY_SIZE(formats);
 
@@ -1012,6 +1118,8 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret,
 				     "failed to initialize MIPI CSI-2 PHY\n");
 
+	dw_mipi_csi2rx_debugfs_init(csi2);
+
 	ret = dw_mipi_csi2rx_register(csi2);
 	if (ret)
 		goto err_phy_exit;
@@ -1019,6 +1127,7 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 	return 0;
 
 err_phy_exit:
+	debugfs_remove_recursive(csi2->debugfs_dir);
 	phy_exit(csi2->phy);
 
 	return ret;
@@ -1029,6 +1138,7 @@ static void dw_mipi_csi2rx_remove(struct platform_device *pdev)
 	struct dw_mipi_csi2rx_device *csi2 = platform_get_drvdata(pdev);
 
 	dw_mipi_csi2rx_unregister(csi2);
+	debugfs_remove_recursive(csi2->debugfs_dir);
 	phy_exit(csi2->phy);
 }
 
@@ -1056,6 +1166,8 @@ static int dw_mipi_csi2rx_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	dw_mipi_csi2rx_mask_errors(csi2, ~0, ~0);
+
 	return 0;
 }
 
-- 
2.56.1

