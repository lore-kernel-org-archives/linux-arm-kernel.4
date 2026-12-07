Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643B9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gLdn/pbS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VhixcFqK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ShUza7rq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=; b=gLdn/pbSlJIAZd
	hur+HWK/XXzCI8wXlOVQChTMnTuPHECOsUHZyW8Rt7TzHoROggN7E9SVB5kwc36GapDkGmk9Gg0Y9
	eLoVYf9k9wQGPGdmNEgEq9BP4Pq152ddzbFCS7VeP9wacPA/k3b/FLPamCExaAA+R2RdhQbFlfSJz
	0URPkaqO/yJwkDMv8ftlUU6G6pYWxXnW7r+5qJ8b0jFJyFKC/cO791OuVHMXYt7lxKSzsoyUKrlhu
	ghX+KlceeD87Fst3Ptsmn2Vw5v38Mh6qa9/gxuNu5girA4rtCDJe7Xx7G/H9NbxlJaHEWujYA1TNA
	ZgvZTqZAw7yVitI7utcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1c-00000006a0V-2Bdj;
	Mon, 07 Dec 2026 16:57:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1N-00000006Zgx-2xD3
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:57:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=; b=VhixcFqKT5s2eezdkboyD75FFu
	8PvVZOBNimlTusfgIoVjEhsh+1YU5xWE0TXTlbb7NNYjb+HgHdARVJk9tatk4slc3yZAqKu3MsmJo
	/lUPJZQivrC7o8512k5evmPXZ3P4psFoiE94Dytu/LKUH44sRs3iK9dSErxTG9Mazf+n1FUz20hY+
	bxPERIkvETyuvQvEeb9g+ULkqggjC0zuGYKxUWEqeoLlm+WV1TRGE2JLCZlCLTb9BRTcywP7bHUuz
	EwcvIObx1iOfAHcMLEnU5qYb/OiQNkpUsEpUQU47+1XOtCYuoCKTUyAhCoDz/mH3D3btLq4hL0o2K
	YWVn9s0g==;
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1K-0000000Gdi9-3xAx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:00 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2163602f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662616; x=1797267416; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=;
        b=ShUza7rqioZXuy9Go68B+XgfiY1dKG15obGEJPRmlTQ4ZcC0VDpEAWf35Lunn9NaE9
         X9joWAAcvhw55L/0dUz4id0n4laAX3Jg3wKoTZ16MBnIx20wt7+updP41Gxsu4YY29+r
         fWshylb1sCN9dpM2AvPHtVBTwylxapp5SNDSWjggOVtU2+XAIKJSos9vlZ2B9TZZUOCg
         7/pYm5QncLJImcm4UGotx43LMEPJuiUhO5joCKwVDYD2ssGfpV1KDirYyUdmqdZtABcD
         +b6kXEuV15r59bSU5XiPzXhMtvzrptPTgLyOE+5X6nnObDlb98A5OZ5/abzR6lgIU+MU
         GqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662616; x=1797267416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=;
        b=Br0o+kpoBB5pQdHANNObIkIChhKvdRJavhEYtzUdseT2p6sC329wu/dp6J/6/xAK9k
         OjsvfuYtfDPmkfTAR/TpwrKPOKqJVvbrtvsfmb1YCLKcN6Vq9eQuK9vQD3D5JWjbI56T
         EUvQka4YoHGQm88kr79M84YHdvqkWIxEoK/jVwWsub8hf6MDkA/JlDmb1ynmJBl7Bnem
         kSd5d5JCEf3QXQdfPBGh/EfMulnzYQNTGN0tYrnv76pnDUxWTFgnjl0hY22xstqqoIyG
         l8gU65Y1SHElC2EWT8q4bxafgvNh6+FqBZfHHzOtguSfPxAdpu8GESQHGf78gVcRPW92
         xWYw==
X-Forwarded-Encrypted: i=1; AL+hErFCXf38SjknnGRPFbjjkVMDFkBTB2+pjMKLqOie5sipnG44lj5mpMG1YFcscaKfbMl5FDYGfTPF07LzQTqkfXDk@lists.infradead.org
X-Gm-Message-State: AB4q+uHqRXa7PjzAAgPm974cZ4VQN2TJHeI7vvaYstiK71lWRmqdhhbP
	5hCR5MH4jYTDS1HsIIo4lgDyLE4ssvLyrvKVK60KT8BL4qdEUQzN6au6
X-Gm-Gg: AZFdTZdDU+3BopPzpTwcE+sF6BU60sNjsf4kuiJqMC2D6wl8Ycv0Yv9vIHATwObk7SA
	uS54oi3L2sqCHzwBoEWSssqpG+qgP/QYlJtL5ZL69KwGJjR6QQ+Fe+d7qsiPSGd+hIlQpab2O3f
	ztMdBfmiwlU5yJ3OPUQ3lRzpVps4Q23A0qE3tajakcOlDwky+F8MrgnOSVzxni4AjM3xiNQJefE
	d5Qdsuw5oXb/TDxY//MsdL4A7COlPTqfuNnWgP/1cyAQDyzlZt+6ZdWs4pdJ7fZff3eCOLzfjbs
	PJ3HiviikGVK1Q96rKEBaysi93DWA96EU4mE0OwazARV7mww/o7iVGsXn3Scjc7RxGMcy/EmlvC
	v2j8sg4ZR4m6JBqMJKy94eF4mwPrs64JSyXIAJifclLoKQ/dbd2SfBG7uwCYjqnQpkqOOc5erCF
	OKyH0sn67RMwuPHMvWA4ioEazEFBh69EHOyLqFq1b/e9Sh28M/O09dpymlmerEwadTz5zlth9VE
	bMnDjuNALLLclMcxCj5F7hn9pb3cUHctvIiXIrSS583v2JEtxTRm+UXU9ywEElps5GpqZb3dso7
	NgoQuPUu4PlLU3OfDdEaFMAfryz0VV7wTEaREVL7tUVv+CLzrJauDd+dXIfCkYpUwuL/w0ZY
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4d1e2b0796emr22647952f8f.7.1796662616479;
        Mon, 07 Dec 2026 08:56:56 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:56 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:03 +0300
Subject: [PATCH 15/19] clk: mediatek: Add MT6895 imgsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-15-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_165658_927194_B2016858 
X-CRM114-Status: GOOD (  20.24  )
X-Spam-Score: 0.1 (/)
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

Add support for the clock gates of the MT6895 image processing blocks:
imgsys_main, dip_top_dip1, dip_nr_dip1, wpe1_dip1, wpe2_dip1, wpe3_dip1
and ipesys.

The gate registers can only be accessed while the ISP power domain of
the block is on. For dip, wpe and ipe, use runtime PM. Powering
ISP_MAIN off times out unless the larb gates of imgsys_main are open,
and the dip, wpe and ipe blocks are only clocked through its other
gates: like the SMI gates of mmsys and mdpsys, SCPSYS needs them as
subsys clocks, so imgsys_main can not depend on that domain and does
not use runtime PM. Mark the gates CLK_OPS_PARENT_ENABLE, as on MT8196,
so that their state is not read while the block mux is off.

The vendor driver also registers a second clock for some of the gate
bits, only to check the power domain state; leave them out.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 ++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-img.c | 147 ++++++++++++++++++++++++++++++++++
 3 files changed, 155 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 5b299dacd7d1..8821fe6a3e8b 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_IMGSYS
+	tristate "Clock driver for MediaTek MT6895 imgsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 imgsys clocks.
+
 config COMMON_CLK_MT6895_MDPSYS
 	tristate "Clock driver for MediaTek MT6895 mdpsys"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 3446246c874c..27a1834dcb4e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-img.c b/drivers/clk/mediatek/clk-mt6895-img.c
new file mode 100644
index 000000000000..02593dfb4456
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-img.c
@@ -0,0 +1,147 @@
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
+static const struct mtk_gate_regs img_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_IMG(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &img_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate imgsys_main_clks[] = {
+	GATE_IMG(CLK_IMG_LARB9, "img_larb9", "img1_sel", 0),
+	GATE_IMG(CLK_IMG_TRAW0, "img_traw0", "img1_sel", 1),
+	GATE_IMG(CLK_IMG_TRAW1, "img_traw1", "img1_sel", 2),
+	GATE_IMG(CLK_IMG_VCORE_GALS, "img_vcore_gals", "img1_sel", 3),
+	GATE_IMG(CLK_IMG_DIP0, "img_dip0", "img1_sel", 8),
+	GATE_IMG(CLK_IMG_WPE0, "img_wpe0", "img1_sel", 9),
+	GATE_IMG(CLK_IMG_IPE, "img_ipe", "img1_sel", 10),
+	GATE_IMG(CLK_IMG_WPE1, "img_wpe1", "img1_sel", 12),
+	GATE_IMG(CLK_IMG_WPE2, "img_wpe2", "img1_sel", 13),
+	GATE_IMG(CLK_IMG_ADL_LARB, "img_adl_larb", "img1_sel", 14),
+	GATE_IMG(CLK_IMG_ADL_TOP0, "img_adl_top0", "img1_sel", 15),
+	GATE_IMG(CLK_IMG_ADL_TOP1, "img_adl_top1", "img1_sel", 16),
+	GATE_IMG(CLK_IMG_GALS, "img_gals", "img1_sel", 31),
+};
+
+static const struct mtk_gate dip_top_dip1_clks[] = {
+	GATE_IMG(CLK_DIP_TOP_DIP1_LARB10, "dip_dip1_larb10", "img1_sel", 0),
+	GATE_IMG(CLK_DIP_TOP_DIP1_DIP_TOP, "dip_dip1_dip_top", "img1_sel", 1),
+};
+
+static const struct mtk_gate dip_nr_dip1_clks[] = {
+	GATE_IMG(CLK_DIP_NR_DIP1_LARB15, "dip_nr_dip1_larb15", "img1_sel", 0),
+	GATE_IMG(CLK_DIP_NR_DIP1_DIP_NR, "dip_nr_dip1_dip_nr", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe1_dip1_clks[] = {
+	GATE_IMG(CLK_WPE1_DIP1_LARB11, "wpe1_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE1_DIP1_WPE, "wpe1_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe2_dip1_clks[] = {
+	GATE_IMG(CLK_WPE2_DIP1_LARB11, "wpe2_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE2_DIP1_WPE, "wpe2_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe3_dip1_clks[] = {
+	GATE_IMG(CLK_WPE3_DIP1_LARB11, "wpe3_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE3_DIP1_WPE, "wpe3_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate ipesys_clks[] = {
+	GATE_IMG(CLK_IPE_DPE, "ipe_dpe", "ipe_sel", 0),
+	GATE_IMG(CLK_IPE_FDVT, "ipe_fdvt", "ipe_sel", 1),
+	GATE_IMG(CLK_IPE_ME, "ipe_me", "ipe_sel", 2),
+	GATE_IMG(CLK_IPESYS_TOP, "ipesys_top", "ipe_sel", 3),
+	GATE_IMG(CLK_IPE_SMI_LARB12, "ipe_smi_larb12", "ipe_sel", 4),
+};
+
+/*
+ * SCPSYS needs the imgsys_main larb gates to power ISP_MAIN off, and its
+ * dip, wpe and ipe gates to switch ISP_DIP1 and ISP_IPE, so this
+ * controller must not depend on the ISP_MAIN domain.
+ */
+static const struct mtk_clk_desc imgsys_main_desc = {
+	.clks = imgsys_main_clks,
+	.num_clks = ARRAY_SIZE(imgsys_main_clks),
+};
+
+static const struct mtk_clk_desc dip_top_dip1_desc = {
+	.clks = dip_top_dip1_clks,
+	.num_clks = ARRAY_SIZE(dip_top_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc dip_nr_dip1_desc = {
+	.clks = dip_nr_dip1_clks,
+	.num_clks = ARRAY_SIZE(dip_nr_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe1_dip1_desc = {
+	.clks = wpe1_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe1_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe2_dip1_desc = {
+	.clks = wpe2_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe2_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe3_dip1_desc = {
+	.clks = wpe3_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe3_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc ipesys_desc = {
+	.clks = ipesys_clks,
+	.num_clks = ARRAY_SIZE(ipesys_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_img[] = {
+	{ .compatible = "mediatek,mt6895-imgsys-main",
+	  .data = &imgsys_main_desc },
+	{ .compatible = "mediatek,mt6895-dip-top-dip1",
+	  .data = &dip_top_dip1_desc },
+	{ .compatible = "mediatek,mt6895-dip-nr-dip1",
+	  .data = &dip_nr_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe1-dip1", .data = &wpe1_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe2-dip1", .data = &wpe2_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe3-dip1", .data = &wpe3_dip1_desc },
+	{ .compatible = "mediatek,mt6895-ipesys", .data = &ipesys_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_img);
+
+static struct platform_driver clk_mt6895_img_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-img",
+		.of_match_table = of_match_clk_mt6895_img,
+	},
+};
+module_platform_driver(clk_mt6895_img_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 imgsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


