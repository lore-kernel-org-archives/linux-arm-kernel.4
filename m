Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED17D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xRhwDTra;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h36p8/Lj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=; b=xRhwDTrabMl8VC
	boQAI2SuaW30PNKCg7zhHMPJH6tEah71SYGFvlpMU6ZPfdvxFSQohRORNz4jpgfcEE+zP8/3s7qKt
	bA4fgVaazGE4TyaCWIWXdYEDVe6VAEubmosbITUF2HnDQPY6HgRAySTjKzBFQo1fuuBMF+Sjxc6SH
	he/w9dFLqzoIcrd1uoK7t2nIK5FyCOnV9hfYhpOdBwkFlgRN5o72N7NC8Ny9YNUGLh4urtBYd1bou
	Vs9sEuetDY3wrBQkNJpO0AY17a6WvizKZgkrpyJtyPlyBajDMjtUsehRChXvJIlN9tVPeFtECqwHy
	ZYW4xzBdK4K+Sv69kLHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1f-00000006a2z-0zyQ;
	Mon, 07 Dec 2026 16:57:19 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac14-00000006ZN2-16d8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:03 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-490d59c3edaso16872f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662600; x=1797267400; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=h36p8/Lj9V3PydjUbVv7cxmPeV+X0K+yzuGe4GNGjdgEg/s6jclcuoDSLXOYmfIpG6
         Q6Mf9I7XytYyYpYuRJK3XciZjV8Gy2mIcCCYfa961qxt8vvGlsDLtRaMHG1aKVqsTtn/
         obsWfLgawP9jse7EHGJbCBveJmjGTDBcad3JlbzZVTqFEZDoUt4GMHU/xQuj254KX/gr
         VtO/UAkPdMHsw+rUUzfZzQxDJ3IQX0aDTC2u8RgppxAMmuHBmVvXtreNK4kYBFWA/mTD
         P1rDCkn9gQMPhvkP3p6MaL0b/Cv1l88YYyVv0ELdQ0Dmk9zEPJ45doJTCDSN0Xl67HgG
         6R9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662600; x=1797267400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=dilVS/Ksbl7KbpABcfcSHg9dIQHf1eLs4pW7gThxypEnwMwKsGulrY4E5SaA25/REG
         dXau9z4WkoYbpbwboJjWp/Lu9DlaSsDvsxePtScsRgJDGtrxA8T4jI2+QyPHTsdJOw2h
         i3BtBz4bHVEKOH20vgog2AzdNnadMv7fYzeOhO74a++PQoYgogWbk19iFHkfDXPl5thf
         8DdUoBfZGfSKjDNTNeZQ3jkKbMKmnRs1ISg/qXmS2Z3agr/WWFet/tg01pCbAv5ZIYlF
         ci8ykJSNtBj++kwpHgUb0PYx/qnfM6LyrRlKznSHuPUSht0VARoxXFB/DKAPaeaHEGdd
         /dbA==
X-Forwarded-Encrypted: i=1; AL+hErFuCnguoNmwBz7IDvrZv7jpti7DFRaSfA2WgPIUKgPPz1aT5msBzuVTruQSuso9gIKKyK1Uq9lVuFojrc/YGFCz@lists.infradead.org
X-Gm-Message-State: AB4q+uGekAVPSkyMtIOUqrIZE365z9QOQgJZvASykEr/fOMOF09SVPCn
	tsnN9NoBb4DmUUKyMYmcYB2bXuqh5jZ0mEMJLnxZBN5mC1tJvVEoorHJ
X-Gm-Gg: AZFdTZdNOaLBaLcQYfTgO3fkNOEYca/nc8RHUcn833LDsvj8fQfi3RCpItC971pCrBJ
	2YswNNHWv8BXck4+4cfFNz5BqDTYJwdyYPGMeCEK8dAwny+eUALYjPofYpvLDVo88lg4irBbWp1
	g85oMsIcpDCIEL0BwFrhBiWtuP4EeJzHRvha/Xg69pl4WWKixogA28W5TA5BKear8nclUDIw6e/
	SSdv5oPGauQoEuRMxzU6uuW0CzH90yPzWaDX7SQNZAM6zNsXzX7dugtuUKOycfZy2SgDCjp6QO4
	aTreJhaXNVm0rjr+mUh0vKksrIkiw5zJQ6SN1BplFMKB7azI5FChDvTqZIQYdCNaTGhGNVECWM0
	lCwckDlbuUZUexevpAY/jJdyIa4Ef4VW1rJRBXdNIocmyIcRaebZFaDKmMCSvKkUeNbmY8ZBvO6
	lfjtKvcOxhc5ueUydNXoJzUMLAGury9ts5D96D2LVjgPXIjIFqsVol29/qgNcdZR0Vriu+1HFrl
	NqGm7sUpfiU9ocNIacw1V6iCWcz5Q1gd9wJc61soQAWgikeOtxwDVYTKn1fiqRiGZgxmdmVkngC
	92dpxgu60EGOp3dkCK6a4WJ9YuJCJdWKRqUZl8hUoAvwqGUSKkTXTr5hJgTYvxq7inzSARPXEhX
	T4CbcUqytBfgDQaDMCw==
X-Received: by 2002:a05:6000:5c6:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4dd80ec148amr85075f8f.6.1796662600310;
        Mon, 07 Dec 2026 08:56:40 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:39 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:59 +0300
Subject: [PATCH 11/19] clk: mediatek: Add MT6895 GPU PLL clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085642_371622_6C27A341 
X-CRM114-Status: GOOD (  19.10  )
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

Add the driver for the two MT6895 GPU PLLs, mfgpll and mfgscpll. Each
is in a small controller of its own outside of apmixedsys. They are
the second parents of the GPU muxes mfg_sel_0_sel and mfg_sel_1_sel in
topckgen.

On MT8196 the GPU PLLs can only be accessed with the mfg_eb clock on,
so it is their parent since commit 19024c9980c3 ("clk: mediatek: Add
mfg_eb as parent to mt8196 mfgpll clocks"). MT6895 has no such clock:
the vendor kernel accesses these PLLs without enabling any other clock
first, and their registers read fine with no other clock enabled on
xaga, so they keep the default clk26m parent.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 ++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-mfg.c | 73 +++++++++++++++++++++++++++++++++++
 3 files changed, 81 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 84838e1f8c68..e16542cdef75 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MFGCFG
+	tristate "Clock driver for MediaTek MT6895 mfgcfg"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mfgcfg clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 2cd1f94b0510..c437368c7b30 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mfg.c b/drivers/clk/mediatek/clk-mt6895-mfg.c
new file mode 100644
index 000000000000..44606b2e864d
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mfg.c
@@ -0,0 +1,73 @@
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
+#define MFG_PLL(_id, _name) {					\
+		.id = _id,					\
+		.name = _name,					\
+		.reg = 0x008,					\
+		.pwr_reg = 0x014,				\
+		.fmax = MT6895_PLL_FMAX,			\
+		.fmin = MT6895_PLL_FMIN,			\
+		.pcwbits = 22,					\
+		.pcwibits = MT6895_INTEGER_BITS,		\
+		.pd_reg = 0x00c,				\
+		.pd_shift = 24,					\
+		.pcw_reg = 0x00c,				\
+		.pcw_shift = 0,					\
+	}
+
+static const struct mtk_pll_data mfgpll_plls[] = {
+	MFG_PLL(CLK_MFG_AO_MFGPLL, "mfgpll"),
+};
+
+static const struct mtk_pll_data mfgscpll_plls[] = {
+	MFG_PLL(CLK_MFGSC_AO_MFGSCPLL, "mfgscpll"),
+};
+
+static const struct mtk_clk_desc mfgpll_desc = {
+	.plls = mfgpll_plls,
+	.num_plls = ARRAY_SIZE(mfgpll_plls),
+};
+
+static const struct mtk_clk_desc mfgscpll_desc = {
+	.plls = mfgscpll_plls,
+	.num_plls = ARRAY_SIZE(mfgscpll_plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mfg[] = {
+	{ .compatible = "mediatek,mt6895-mfgpll-pll-ctrl",
+	  .data = &mfgpll_desc },
+	{ .compatible = "mediatek,mt6895-mfgscpll-pll-ctrl",
+	  .data = &mfgscpll_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mfg);
+
+static struct platform_driver clk_mt6895_mfg_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mfg",
+		.of_match_table = of_match_clk_mt6895_mfg,
+	},
+};
+module_platform_driver(clk_mt6895_mfg_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 GPU PLL clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


