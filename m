Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E2F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+CLbM4h;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WPeKSL18
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H4sCXIZsjnl309VXCJhf13XsXpGG7G1LG2iEuQtZrfY=; b=z+CLbM4hq1tae9
	hX+4pf16MwroG9vR5NRh5uzSneuIohemjnth+TO0kmSNFPiu9R7XTm+GzgAqPHJoD49P7SmkB/S2l
	4A3SbuIcVCSmhTR5KttYjQR/he+2t8PZxa0YUDpKBoWH3SbkydSG6e5EA8hNAaWJMqjyw2c4Mo21r
	UKPx+fWezEWRKjeUIqyiTNM6w9E++jOEeF2cka19somMp5Gdb5XsPrGSFCSFbK99UnThcoxH201mU
	JpBCj9lSvc6GFf7d/yynDW3T+51EkwoOzk8GZpsntPqpBP6qKAdLs18qfsbWksdmCA2LgOuRn3dTM
	KCYdKRjGGGTRBJi7yzTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqm-0000000DVco-2lJA;
	Thu, 10 Dec 2026 00:17:32 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqX-0000000DVHt-1Uw1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:17:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=H4sCXIZsjnl309VXCJhf13XsXpGG7G1LG2iEuQtZrfY=; b=WPeKSL18pWYPlLYPAcdDXfRFck
	4D9uTFBjzLUycVRbdWm1R0peWjXcvMyDaH6CuP5F3yDzBbn1ZSC99niY7TyRRA/YD2XOahF5hddXW
	zLPm6Xf+oLtLlzXM6X0krAdicYKNj7fVJAPuFch0/1tGpFT1QXMFujVS3ura19uMUztRgSxjH4V9j
	XQs+NeXhDuYOsnUzUEXisxni06rnLip3hsWPMoRjMu+QB+DSZiqsTRhzD1kzLwJig/BzWJXyb1595
	XbPJJ1fsW4QPPjj4xI/XshD+mJxhtIH8w27sCPgcURqgTVUKjifbBsW/6lmqucKj46BMZTk2M+CRj
	ruZyiDGw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRqP-0008OS-25;
	Thu, 10 Dec 2026 00:17:10 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>,
	linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v18 4/6] ACPI: LPSS: extract shared LPSS private register context helpers
Date: Thu, 10 Dec 2026 08:11:53 +0800
Message-Id: <20261210001155.12001-5-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261210001155.12001-1-fourdollars@debian.org>
References: <20261210001155.12001-1-fourdollars@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: fourdollars
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161717_610946_B64E774D 
X-CRM114-Status: GOOD (  19.15  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the Intel Lynxpoint / Wildcat Point / Baytrail / Braswell LPSS
private register reset definitions, register count, and save/restore
helpers out of drivers/acpi/x86/lpss.c into a shared header
include/linux/platform_data/x86/lpss.h.

This allows PCI-mode LPSS drivers such as spi-pxa2xx-pci to reuse the
same reset deassertion and private register context save/restore logic
across system sleep without duplicating the definitions or loops.

Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 drivers/acpi/x86/lpss.c                | 44 +++++--------------
 include/linux/platform_data/x86/lpss.h | 60 ++++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 34 deletions(-)
 create mode 100644 include/linux/platform_data/x86/lpss.h

diff --git a/drivers/acpi/x86/lpss.c b/drivers/acpi/x86/lpss.c
index 0171eef00484..e7aa333643e9 100644
--- a/drivers/acpi/x86/lpss.c
+++ b/drivers/acpi/x86/lpss.c
@@ -17,6 +17,7 @@
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/platform_data/x86/clk-lpss.h>
+#include <linux/platform_data/x86/lpss.h>
 #include <linux/platform_data/x86/pmc_atom.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -40,9 +41,6 @@
 
 /* Offsets relative to LPSS_PRIVATE_OFFSET */
 #define LPSS_CLK_DIVIDER_DEF_MASK	(BIT(1) | BIT(16))
-#define LPSS_RESETS			0x04
-#define LPSS_RESETS_RESET_FUNC		BIT(0)
-#define LPSS_RESETS_RESET_APB		BIT(1)
 #define LPSS_GENERAL			0x08
 #define LPSS_GENERAL_LTR_MODE_SW	BIT(2)
 #define LPSS_GENERAL_UART_RTS_OVRD	BIT(3)
@@ -58,8 +56,6 @@
 #define LPSS_TX_INT			0x20
 #define LPSS_TX_INT_MASK		BIT(1)
 
-#define LPSS_PRV_REG_COUNT		9
-
 /* LPSS Flags */
 #define LPSS_CLK			BIT(0)
 #define LPSS_CLK_GATE			BIT(1)
@@ -144,15 +140,9 @@ static void lpss_uart_setup(struct lpss_private_data *pdata)
 	}
 }
 
-static void lpss_deassert_reset(struct lpss_private_data *pdata)
+static void acpi_lpss_deassert_reset(struct lpss_private_data *pdata)
 {
-	unsigned int offset;
-	u32 val;
-
-	offset = pdata->dev_desc->prv_offset + LPSS_RESETS;
-	val = readl(pdata->mmio_base + offset);
-	val |= LPSS_RESETS_RESET_APB | LPSS_RESETS_RESET_FUNC;
-	writel(val, pdata->mmio_base + offset);
+	lpss_deassert_reset(pdata->mmio_base + pdata->dev_desc->prv_offset);
 }
 
 /*
@@ -189,7 +179,7 @@ static void byt_i2c_setup(struct lpss_private_data *pdata)
 			pmc_atom_d3_mask &= ~(BIT_LPSS2_F1_I2C1 << (uid - 1));
 	}
 
-	lpss_deassert_reset(pdata);
+	acpi_lpss_deassert_reset(pdata);
 
 	if (readl(pdata->mmio_base + pdata->dev_desc->prv_offset))
 		pdata->fixed_clk_rate = 133000000;
@@ -333,7 +323,7 @@ static const struct lpss_device_desc bsw_spi_dev_desc = {
 	.flags = LPSS_CLK | LPSS_CLK_GATE | LPSS_CLK_DIVIDER | LPSS_SAVE_CTX
 			| LPSS_NO_D3_DELAY,
 	.prv_offset = 0x400,
-	.setup = lpss_deassert_reset,
+	.setup = acpi_lpss_deassert_reset,
 	.properties = bsw_spi_properties,
 };
 
@@ -816,15 +806,8 @@ static void acpi_lpss_set_ltr(struct device *dev, s32 val)
 static void acpi_lpss_save_ctx(struct device *dev,
 			       struct lpss_private_data *pdata)
 {
-	unsigned int i;
-
-	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
-		unsigned long offset = i * sizeof(u32);
-
-		pdata->prv_reg_ctx[i] = __lpss_reg_read(pdata, offset);
-		dev_dbg(dev, "saving 0x%08x from LPSS reg at offset 0x%02lx\n",
-			pdata->prv_reg_ctx[i], offset);
-	}
+	lpss_save_ctx(dev, pdata->mmio_base + pdata->dev_desc->prv_offset,
+		      pdata->prv_reg_ctx);
 }
 
 /**
@@ -837,15 +820,8 @@ static void acpi_lpss_save_ctx(struct device *dev,
 static void acpi_lpss_restore_ctx(struct device *dev,
 				  struct lpss_private_data *pdata)
 {
-	unsigned int i;
-
-	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
-		unsigned long offset = i * sizeof(u32);
-
-		__lpss_reg_write(pdata->prv_reg_ctx[i], pdata, offset);
-		dev_dbg(dev, "restoring 0x%08x to LPSS reg at offset 0x%02lx\n",
-			pdata->prv_reg_ctx[i], offset);
-	}
+	lpss_restore_ctx(dev, pdata->mmio_base + pdata->dev_desc->prv_offset,
+			 pdata->prv_reg_ctx);
 }
 
 static void acpi_lpss_d3_to_d0_delay(struct lpss_private_data *pdata)
@@ -882,7 +858,7 @@ static int acpi_lpss_activate(struct device *dev)
 	 * recognize the device.
 	 */
 	if (pdata->dev_desc->flags & (LPSS_SAVE_CTX | LPSS_SAVE_CTX_ONCE))
-		lpss_deassert_reset(pdata);
+		acpi_lpss_deassert_reset(pdata);
 
 	if (pdata->dev_desc->flags & LPSS_SAVE_CTX_ONCE)
 		acpi_lpss_save_ctx(dev, pdata);
diff --git a/include/linux/platform_data/x86/lpss.h b/include/linux/platform_data/x86/lpss.h
new file mode 100644
index 000000000000..3bbe26108343
--- /dev/null
+++ b/include/linux/platform_data/x86/lpss.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Intel Low Power Subsystem private register definitions and helpers.
+ *
+ * Copyright (C) 2014-2015, Intel Corporation
+ */
+
+#ifndef __PLATFORM_DATA_X86_LPSS_H
+#define __PLATFORM_DATA_X86_LPSS_H
+
+#include <linux/bits.h>
+#include <linux/dev_printk.h>
+#include <linux/io.h>
+#include <linux/types.h>
+
+/* Offsets relative to LPSS private register base */
+#define LPSS_RESETS			0x04
+#define LPSS_RESETS_RESET_FUNC		BIT(0)
+#define LPSS_RESETS_RESET_APB		BIT(1)
+
+#define LPSS_PRV_REG_COUNT		9
+
+static inline void lpss_deassert_reset(void __iomem *prv_base)
+{
+	u32 val;
+
+	val = readl(prv_base + LPSS_RESETS);
+	val |= LPSS_RESETS_RESET_APB | LPSS_RESETS_RESET_FUNC;
+	writel(val, prv_base + LPSS_RESETS);
+}
+
+static inline void lpss_save_ctx(struct device *dev, void __iomem *prv_base,
+				 u32 *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
+		unsigned long offset = i * sizeof(u32);
+
+		ctx[i] = readl(prv_base + offset);
+		dev_dbg(dev, "saving 0x%08x from LPSS reg at offset 0x%02lx\n",
+			ctx[i], offset);
+	}
+}
+
+static inline void lpss_restore_ctx(struct device *dev, void __iomem *prv_base,
+				    const u32 *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
+		unsigned long offset = i * sizeof(u32);
+
+		writel(ctx[i], prv_base + offset);
+		dev_dbg(dev, "restoring 0x%08x to LPSS reg at offset 0x%02lx\n",
+			ctx[i], offset);
+	}
+}
+
+#endif /* __PLATFORM_DATA_X86_LPSS_H */
-- 
2.39.5


