Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD689606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MFT0uKDz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZdkOEqE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=; b=MFT0uKDzt3fygX
	G7MgTaMQRvwsUHyt0u9hb8NmZYDTkt4JjRU1USiypZ6oXGLz//iXoqQUMkpOa/Hdl/gi7roFcB7KA
	tzi+P1F5Z0MtruTx/pJPti2abHvJT+Uce/sc+zuJYw46nPivRGq4Ir7SIk//PcVAhAHaKWIMFxBlu
	uobXWtUSbT9H16p7IuQHwbgAP1hO0nOnRywXqXi/XBDUeBatyOHPDQxlmRo7zPSD8oyySk7gW61Xw
	Thl605JIYdZhczqjlObxf8MFdUjDHbIUyVY++RIZnsPXXFzdN0jmGT3thV4N8Vpnboq9wPgPzMoPS
	HLtK32yH5pOMwybqI1pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac27-00000006ab8-13Az;
	Mon, 07 Dec 2026 16:57:47 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1b-00000006ZxJ-3ii6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:27 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a358881793so2097917f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662632; x=1797267432; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=LZdkOEqEaeI74yb2xM/fe+Fdi72Kw4tW5/lH/ldMdvcBxKixQyJd48XxhxQmDbQWSq
         rXYzTRE5XVWIe5OhmzLFUKDY7Lw6Q5KshVoAe9qBdCLOBgxLKKqvkDmghB4lXe3QOW8l
         XztZhP6JOs9or3TdMP44QYnIjVnxqJQ1B2tk/VaPMVp9pryA5vtuonp+7b3VaziGIiS8
         IBrv08ZowFu2KaRoh+d3uVGS4tz484HUQW/hRIyZ4lTJcnzHOesB4IAt8vdxENGx7IgX
         kkvONeAHadVh09G+kLAloe1AUDMIuNlxyrpk3VWhqbdVSH4eVuuOsXm7YhbwP6B2wk0x
         daUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662632; x=1797267432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=gsCh+vfmdZleftu/rAlMaZVFQ0zQFWrP3RP+FYKyZrhHp852v54YfTGklcfRrGuAzE
         I0i8iLmPMF3s5Z84RQKaHQhdTvONFJf+7hiXb95p/HaEjNUqQFdjdmQ0YY8NJQrOVG0G
         h8yrEk8NR5xVRqchIyR4EsAkSCfZqcyXiCPM1W5FKsewaC7KHUakoOT7iiwwqDNVaKyA
         OJ0jW76dYpDMOtsNV+8OGhRbAQXBZzYQ7QYfs/flGYEYBAod+KASBgzoRScMBB3iLBHs
         UJr9Xs1Ly6MJDKm4lp6+603ZTdSLQ8GSDg1oOmC1YDpjK/t5VLuGjXAPjaGPSDD6rLaz
         nkgg==
X-Forwarded-Encrypted: i=1; AL+hErEXN3yu/siLVUWUDfdFE76StyA4TCG9GJKRtdiXGJPJGEg8hITbt+sRGVzLX+R72ivrq6HDRYUU1V+l4TsR9wEj@lists.infradead.org
X-Gm-Message-State: AB4q+uGj9RZYtGGBpbFJRo+cQC88pUSC9gKGywb7dW2SGRnYwVTerwR2
	IIw8Bxb82rUkzriJQZA4FZRZRX+yMYPYpQOxGzwVpR3BhSY9BxVvoBLL
X-Gm-Gg: AZFdTZcsBfuBc1dZW97OynMHHZHtflhUyj2GZWel3vvx1o6/VyqlWmVoJY60wD8+mHH
	TPsPEBCDTbhf0m9bxOP8CYDyJbAfJY33aJjk7Jot5RABCVnxTWitjJqh/jcofBYCF3KpNRNAYOO
	K6125k5XsjOlZVFiZJAQJLRbHfbTWS1lMkrbKuuINDBzJrkTkXMwbXx/IvFbonieyzbQ6C9wd6a
	OuPGf14lyD68hvW5hZ1BNq7vWiDjCNcOUBw2rHMCBzB9WKTjn28tLrC2g1qLXVwkIyDFgvGT03F
	jo8hRValhh5Chy+UlwuKLKb+4Q849r+e31R8PQywFldsnY+UyP0dJuGVeYk6jZH0HFVFBqTZP5x
	/nD0mO6p1I3DerGKlh4W7f+wD1T7x+R/UtsPReEleANT1uaRr9ueJ5/qWjUcXLELvwJpGGvDJoA
	2sI/g+HrCOfQ1FFmriIpb7QhZ8G35Y3bGUkubXvv4LPoQMvAL0OQcUDZTA9qbug6tMS0abdTCF9
	CLukM8vBAYb3v5btMhqE7Rys18kV94uDE/U/+hEIH0mkElJJHZipUZxOy9hkusRxfs1jlxXziQu
	MIso3YCIODA1LqE4dICFMUrnST7OHGdqtqHKx3GCtv/Uyd74X/GWBQtm/ciCgQsEblIV/e7h
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id ffacd0b85a97d-4d1e291e0a9mr23043837f8f.7.1796662631752;
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:07 +0300
Subject: [PATCH 19/19] clk: mediatek: Add MT6895 vencsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-19-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085716_212499_723157C9 
X-CRM114-Status: GOOD (  17.92  )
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

Add support for the clock gates of the two MT6895 video encoder blocks,
vencsys and vencsys_c1. These gates enable their clock when the bit is
set. The gate registers can only be accessed while the VEN power domain
of the block is on, so use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |  7 +++
 drivers/clk/mediatek/Makefile          |  1 +
 drivers/clk/mediatek/clk-mt6895-venc.c | 80 ++++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f451d5a713af..9e2488b23b97 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -446,6 +446,13 @@ config COMMON_CLK_MT6895_VDECSYS
 	help
 	  This driver supports MediaTek MT6895 video decoder clocks.
 
+config COMMON_CLK_MT6895_VENCSYS
+	tristate "Clock driver for MediaTek MT6895 vencsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video encoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 504f1be13768..23976df49b5e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -46,6 +46,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VENCSYS) += clk-mt6895-venc.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-venc.c b/drivers/clk/mediatek/clk-mt6895-venc.c
new file mode 100644
index 000000000000..1639993423c6
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-venc.c
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs venc_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_VENC(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &venc_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate venc_clks[] = {
+	GATE_VENC(CLK_VEN1_CKE0_LARB, "ven1_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN1_CKE1_VENC, "ven1_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN1_CKE2_JPGENC, "ven1_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN1_CKE3_JPGDEC, "ven1_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN1_CKE4_JPGDEC_C1, "ven1_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN1_CKE5_GALS, "ven1_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN1_CKE6_GALS_SRAM, "ven1_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_gate venc_c1_clks[] = {
+	GATE_VENC(CLK_VEN2_CKE0_LARB, "ven2_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN2_CKE1_VENC, "ven2_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN2_CKE2_JPGENC, "ven2_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN2_CKE3_JPGDEC, "ven2_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN2_CKE4_JPGDEC_C1, "ven2_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN2_CKE5_GALS, "ven2_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN2_CKE6_GALS_SRAM, "ven2_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_clk_desc venc_desc = {
+	.clks = venc_clks,
+	.num_clks = ARRAY_SIZE(venc_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc venc_c1_desc = {
+	.clks = venc_c1_clks,
+	.num_clks = ARRAY_SIZE(venc_c1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_venc[] = {
+	{ .compatible = "mediatek,mt6895-vencsys", .data = &venc_desc },
+	{ .compatible = "mediatek,mt6895-vencsys-c1", .data = &venc_c1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_venc);
+
+static struct platform_driver clk_mt6895_venc_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-venc",
+		.of_match_table = of_match_clk_mt6895_venc,
+	},
+};
+module_platform_driver(clk_mt6895_venc_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vencsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


