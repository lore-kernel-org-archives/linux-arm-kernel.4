Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D62606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wj6Bb4gj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvkjOtnr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=; b=wj6Bb4gjdRPBze
	PeLXhOJFQFvL0RFUtbL2u3CuJDDiTBuxLyOaffOMM8CpAVixNyRMjxwWvQyuBbBxWPDU1QiGXvo3X
	QvAf7Hf+mu30j87Jy79zJvatSZSApWbosJlDwQxtMQagv8L0qJOMGoL4QowRPvTYme2CKgVf6b1XW
	rhNs4E5Itb93tYTG91060P7LGo/vxywoBMO7LEtN+AONUln2vqxaCUGw270v28KhQLo7PHDitCwSq
	r8TJ+Y7q1ZJpQqB5jHc1GutFkyGSZYaAjwwtCH6hpog5PnaOVj5APfJgOC+JsaoCyNmgueUlu/muq
	0WmfgQTz+WsBgNS+UQKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0k-00000006Z0q-3Ljb;
	Mon, 07 Dec 2026 16:56:22 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0h-00000006YsA-4BXg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:21 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1758551f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662576; x=1797267376; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=cvkjOtnrYgNkVbE8iM7fiUBmPK4Hpqmrtoyx6VaoCKSt8c7mxRBU8O/iqARgKOz96s
         LalVkTJSJf/SKU7L+6GR2XoZL8Cq9WyhsD1KycKExgwtBWXE+roYMOk0+si9ZEOTM9lO
         bNWP5tnSKnsEsMYLYGOrRLCoORGWh9AeOmbEJvMjU+SofxfCIqQ3Dfd4DHHCZeU0g4J+
         qu8BNkz11nHa58oFpltsm89VfQRf43TNTjd8GBZiwu+RPt9n39z7XzlnDuyEte5gXffS
         6ypGmt9D/5CNFI2XQSdFXZxN6Hoz3MiavUrIRMQOh4fV4tuxX4pqJdeemNLOSe002y0j
         iO2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662576; x=1797267376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=O1WdREnQAnJT4htTl0BdJs9+lbqKA3Mgn6cySb+SVz1pL6hcMuivs9Lb6tuCIRqE5U
         lqEXK/fX6zhnP0lJXJ5NKqdrbFbBFOsBJCllAM9Dj+kpxNiibTwGTtVN2BeG920M0I5U
         DGSSzOMfvB2NgSuqgu0L+Ehu7O+uDF6Z3gD0LEzsHFZ5qx8Eq36eZulOKk9o0astrcMI
         +cE7YelTGWAiIQdaxpJjzoMiUfZpKVL8O6cvTYgwrMWXdV80nGbNub63OSkzvRSeH/l4
         7oPqBGSD7ncazK2bNe+rC1p13SVqy06/J/nVSnpqTExEDo2SrRhVR1dG42CkL1qWQamc
         3BuA==
X-Forwarded-Encrypted: i=1; AL+hErHNUtIBJ1hbfLM27Efn2peKTQtxWWZ2Tmi6cxS+K4He7Z/mO1FvNawxUj64xwJp7PI1MK1pS/1yp9iFj1DtCdKU@lists.infradead.org
X-Gm-Message-State: AB4q+uEvhTJUHxytahi4okA5VN2OEI2Nvsh4+9YWssi172IU13svK91t
	VFb3o8diUlZbatO8oB7xgQblA0vOjudsnPwQ3sxKnuhgzXj1All4EwiX
X-Gm-Gg: AZFdTZdTvRKfJDdxFZr0OQ+MmVKCi06DZGHcC0w/kFXlmy5Qvp796idlZ0N7nnnYqrc
	eLwsZbEFzr1aCZkBM+r6M3vlUt1wJNj5hOjphsPtbE7v+yzxoPJujUcvGKIKvaKjFIgpczWaXsb
	e/B+EzOuBrCcLNbhP+OSfa2bF8xTupaRWP7V+fYTlzrqWRixZUszKFLnA9v99PsVe8iRpiDxSAq
	etN8/yQFLukF1A7vG5GtWmQDFeU85IVdnSgjo4gb61sYDVHG5v/HASe375iHMNQW9nFlAsQHas1
	v/hynP4RX+J1uQuQp4mOGrLY8z9CReTqezuVgObT9oNzskq5gTx+vjp7owJQTpkZJf7dMXpq6qM
	8ojvM0U6+xG+nRwviog/+cbwAGYFEZVx/i8iUWAkW2dXieebRG73YOXMnas4ULCeNgeELNL3DUc
	Hm1X4PB44tUKXS/Le4wIjLSuMeZ6oC3dhjXzu5Qj2EhDF8CqwnOy6T2VBWSoOXw9Y9oXLqnoBy8
	74tDc7nrUEWRw/Ph2Iw9ZOKQbXlRhzoW2VfwDivctr1p/fRSRrKKow3iPJuq828rplF4+HF+OtS
	D/2lqazUdIcC+f3PYKVmAgobOKwr0Sic5WgCRvtVUhNR1OYzycUx15KzBp0FD+rmSO5zMUZl
X-Received: by 2002:a05:6000:384:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4d1eae4563bmr20661832f8f.45.1796662576268;
        Mon, 07 Dec 2026 08:56:16 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:15 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:53 +0300
Subject: [PATCH 05/19] clk: mediatek: Add MT6895 apmixedsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-5-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085620_156780_28938441 
X-CRM114-Status: GOOD (  17.99  )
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

Add the driver for the MT6895 apmixedsys PLLs. univpll, mmpll, tvdpll
and imgpll are shared with other masters and are voted through the
hardware voter.

MFD_SYSCON is selected because the hardware voter is looked up as a
syscon.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                 |  10 +++
 drivers/clk/mediatek/Makefile                |   1 +
 drivers/clk/mediatek/clk-mt6895-apmixedsys.c | 128 +++++++++++++++++++++++++++
 3 files changed, 139 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index def289c1d8c1..8ea40f08a24f 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -373,6 +373,16 @@ config COMMON_CLK_MT6797_VENCSYS
 	help
 	  This driver supports MediaTek MT6797 vencsys clocks.
 
+config COMMON_CLK_MT6895
+	tristate "Clock driver for MediaTek MT6895"
+	depends on ARM64 || COMPILE_TEST
+	select COMMON_CLK_MEDIATEK
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARCH_MEDIATEK
+	help
+	  This driver supports MediaTek MT6895 basic clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index a0bba466bb93..5e66dae32a41 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-apmixedsys.c b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
new file mode 100644
index 000000000000..753650e17fda
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+/* PLL voting registers in the hardware voter */
+static const struct mtk_pll_hwv_regs pll_hwv_regs = {
+	.set_ofs = 0x190,
+	.clr_ofs = 0x194,
+	.done_ofs = 0x140c,
+	.set_sta_ofs = 0x1464,
+	.clr_sta_ofs = 0x1468,
+};
+
+#define PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		 _tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		 _pcw_reg, _pcw_shift, _ops, _hwv_regs, _hwv_bit) {	\
+		.id = _id,						\
+		.name = _name,						\
+		.reg = _reg,						\
+		.pwr_reg = _pwr_reg,					\
+		.en_mask = _en_mask,					\
+		.flags = _flags,					\
+		.rst_bar_mask = _rst_bar_mask,				\
+		.fmax = MT6895_PLL_FMAX,				\
+		.fmin = MT6895_PLL_FMIN,				\
+		.pcwbits = _pcwbits,					\
+		.pcwibits = MT6895_INTEGER_BITS,			\
+		.pd_reg = _pd_reg,					\
+		.pd_shift = _pd_shift,					\
+		.tuner_reg = _tuner_reg,				\
+		.tuner_en_reg = _tuner_en_reg,				\
+		.tuner_en_bit = _tuner_en_bit,				\
+		.pcw_reg = _pcw_reg,					\
+		.pcw_shift = _pcw_shift,				\
+		.ops = _ops,						\
+		.hwv_regs = _hwv_regs,					\
+		.hwv_bit = _hwv_bit,					\
+	}
+
+#define PLL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+	    _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+	    _tuner_reg, _tuner_en_reg, _tuner_en_bit,			\
+	    _pcw_reg, _pcw_shift)					\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, NULL, NULL, 0)
+
+#define PLL_HWV(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		_rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		_tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		_pcw_reg, _pcw_shift, _hwv_bit)				\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, &mtk_pll_hwv_ops,	\
+			 &pll_hwv_regs, _hwv_bit)
+
+static const struct mtk_pll_data plls[] = {
+	PLL(CLK_APMIXED_ARMPLL_LL, "armpll_ll", 0x208, 0x214, 0, PLL_AO, BIT(0),
+	    22, 0x20c, 24, 0, 0, 0, 0x20c, 0),
+	PLL(CLK_APMIXED_ARMPLL_BL, "armpll_bl", 0x218, 0x224, 0, PLL_AO, BIT(0),
+	    22, 0x21c, 24, 0, 0, 0, 0x21c, 0),
+	PLL(CLK_APMIXED_ARMPLL_B, "armpll_b", 0x228, 0x234, 0, PLL_AO, BIT(0),
+	    22, 0x22c, 24, 0, 0, 0, 0x22c, 0),
+	PLL(CLK_APMIXED_CCIPLL, "ccipll", 0x238, 0x244, 0, PLL_AO, BIT(0),
+	    22, 0x23c, 24, 0, 0, 0, 0x23c, 0),
+	PLL(CLK_APMIXED_MAINPLL, "mainpll", 0x350, 0x35c, 0xff000000,
+	    HAVE_RST_BAR | PLL_AO, BIT(23), 22, 0x354, 24, 0, 0, 0, 0x354, 0),
+	PLL_HWV(CLK_APMIXED_UNIVPLL, "univpll", 0x308, 0x314, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x30c, 24, 0, 0, 0, 0x30c, 0, 5),
+	PLL(CLK_APMIXED_MSDCPLL, "msdcpll", 0x360, 0x36c, 0, 0, BIT(0),
+	    22, 0x364, 24, 0, 0, 0, 0x364, 0),
+	PLL_HWV(CLK_APMIXED_MMPLL, "mmpll", 0x3a0, 0x3ac, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x3a4, 24, 0, 0, 0, 0x3a4, 0, 7),
+	PLL(CLK_APMIXED_ADSPPLL, "adsppll", 0x380, 0x38c, 0, 0, BIT(0),
+	    22, 0x384, 24, 0, 0, 0, 0x384, 0),
+	PLL_HWV(CLK_APMIXED_TVDPLL, "tvdpll", 0x248, 0x254, 0, 0, BIT(0),
+		22, 0x24c, 24, 0, 0, 0, 0x24c, 0, 9),
+	PLL(CLK_APMIXED_APLL1, "apll1", 0x328, 0x338, 0, 0, BIT(0), 32,
+	    0x32c, 24, 0x40, 0xc, 0, 0x330, 0),
+	PLL(CLK_APMIXED_APLL2, "apll2", 0x33c, 0x34c, 0, 0, BIT(0), 32,
+	    0x340, 24, 0x44, 0xc, 5, 0x344, 0),
+	PLL(CLK_APMIXED_MPLL, "mpll", 0x390, 0x39c, 0, PLL_AO, BIT(0),
+	    22, 0x394, 24, 0, 0, 0, 0x394, 0),
+	PLL_HWV(CLK_APMIXED_IMGPLL, "imgpll", 0x370, 0x37c, 0, 0, BIT(0),
+		22, 0x374, 24, 0, 0, 0, 0x374, 0, 13),
+};
+
+static const struct mtk_clk_desc apmixed_desc = {
+	.plls = plls,
+	.num_plls = ARRAY_SIZE(plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_apmixed[] = {
+	{ .compatible = "mediatek,mt6895-apmixedsys", .data = &apmixed_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_apmixed);
+
+static struct platform_driver clk_mt6895_apmixed_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-apmixed",
+		.of_match_table = of_match_clk_mt6895_apmixed,
+	},
+};
+module_platform_driver(clk_mt6895_apmixed_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 apmixedsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


