Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E0A606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n67JnS2z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZa+HbEJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=; b=n67JnS2zaEomVG
	Ez4UX+hmoeRIvdh2LGUYYA1T7s/ps323IEgCB9tG5LbchGo86yjEK/NQHHxfH2iEXBr2bSLAcVVss
	cpzY2soXNvWGiVTS+YkWBrxGmPGVe+QgBYRLaUIB+rqOAc+7rtUSWXaDty/ANSoT41Xc7eQVQAoLY
	2qwQIHD2DpndVPI9SZOYr+1TJg9mQ/TYRO5f8I5aSPDxql0MN66l9b+Mnw7wpcrMRG4SsomHhbr7A
	WRXKOrLqgA453HLKUINWchHmumpg61Yf1JxgW8/y3NSi7RnxIuH+bS+useBeOs0xMVSofxEwYFrHo
	O38fG7BxSUiyh4n8jdTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1N-00000006ZiV-2kDP;
	Mon, 07 Dec 2026 16:57:01 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0z-00000006ZCt-28lh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:43 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3087579f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662592; x=1797267392; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=sZa+HbEJTaptGSVw10oKOJ9ooM5W0IS061msiO2WH9gQCfIPZYJJd2l6gyX+UaeOMo
         TesMCKLZO4CziepTxcdcGdDZ6ZLk+D2K92AQVmv8CZSPw+Ijd9KM9xeBIj+BPJeFwNQ+
         d4ZB5AbdxCCdfW3WWuvEfpBKwtYnP+CmwVG84vingmiswfKc+lsjxr4pPDcLQP6JFKIj
         9P/dj/Y72XCyNh5Zz7AjWCSJvnapy5gfWez+0k144Zst6gs5syULPmEtXlc8En3a3yii
         /pW7gj86c2AbVbUAyHLKBCVqD5i1AZttEz1N7tZ49gxi8gAUeFXcz9OlriexZyZV8MoC
         KN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662592; x=1797267392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=Vp9FO4RXBDme4LrViQq9opnJ5QrST7ualzX8LvdCiD+pFzV6utm/s4tYD91LZ6I0zE
         nED1/PLYyb16NmHGaJt+C2Xr1ERjCLn3ZQ3S8Hp5u5LkeIacxXbeHHzjcJMEsVW6vFps
         40lNZPOY+wbjOxuCjVcYvxHnMazuC0vd61uOSsp1ejwOPTgjw9Sf8edGEa8yYWeDR81o
         2W/C6BOr7WYk2JXoXm3HyNfJU6HedTeFpbkKsYRX8E+oT636ec41aJf9U0w9pJ+ngMVl
         FiIG14h0uujmRD7gC+NmXqthPHSfxzNrvDDXy40E9mEFYcwefa6qEV4IhQW68xdjZLo0
         alTw==
X-Forwarded-Encrypted: i=1; AL+hErG9SPqW81X+zVsQupifvoF7HtZvNAGM99rqAUggYj7wB2jDI3Wjayxy/gwRkzLf6E+1FGm9Ypp6JdKAVoiTaur0@lists.infradead.org
X-Gm-Message-State: AB4q+uHSzsoyTZ8F+mzvBCJGKP9ukX/9xCiqR7kY33Tv9vlbVNyC1BL4
	jmMgjHQlqMu9iDYbaRlaGkw4VdF/GQWG+SJ8zApptg5cTrRlT/u7WVAK
X-Gm-Gg: AZFdTZf0F91Rd4sd2yMbTyAj7c8j2EO4Ucf6KbIUDuPV3wV97J63DKSkDlQizG4UT1m
	wNME/tJWPxfNQTNYhnH8iWfmHRUKlVsID148nM6dw5JAPQvkMWk/EU+d9nuy8yCZJjXGCqs8E2G
	6q8M3r14IlJTWk5FpR5Pn+aHyjQRMqVmqYqO3RhLAJl/WwXN95j54Yg0l8y3xT1ytp2PqJaIdhM
	aCqC8+6PvySoorEaBCKi34uh+iLVJ5EF2vDFgy+GW4Ne0A8A6qQ5EDatN6r1mJCL9V8q1hWZdzX
	DVVh7QVUA+gUpUwIoyXdddmZnrn+T94GCxM1WDYAkZyDo0JK651v/u+aTBOyhw9d0J6c+7Gy/ep
	WiRtAOfqVA+YVx4Ge3IYKc65CcIvEnmElw3J5/JWh4haRSrBS3laoJxnZaN76KBY4FBsX7BAAj0
	gQ9znu1s9DbQnXZJH4Tp29aF07UFw9kXSE9ViuKhYYTRKwNFeza+Ncoagg+twGhvztHM0/wnU8h
	3mzlcnB4tez/qUN/7KK9th5865Pbvog7aW3S3Ezt4e5U3DQ1cOZa3zLJuNmC6fU1uw4sj+sWKwC
	KZJ8mT/tk9yE5aF6vAo2w4pyxqLMdgOQH1O2T8v3LqqcKyA4cLU7R93j84B5IHnbdGoRJW+Cfc7
	GO9WlkajSIBAoyZDqcw==
X-Received: by 2002:a05:6000:4513:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4d1ea1d26c8mr15595727f8f.30.1796662592221;
        Mon, 07 Dec 2026 08:56:32 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:57 +0300
Subject: [PATCH 09/19] clk: mediatek: Add MT6895 I2C wrapper clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-9-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085638_106613_492DCBAF 
X-CRM114-Status: GOOD (  17.62  )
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

Add the driver for the clock gates of the three MT6895 I2C wrappers.
As on the other SoCs, their registers can only be accessed while the
I2C clock is running, so the gates enable their parent around every
operation.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                   |  7 +++
 drivers/clk/mediatek/Makefile                  |  1 +
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c | 80 ++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8ea40f08a24f..84838e1f8c68 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_IMP_IIC_WRAP
+	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 I2C clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 06db20ffaac2..c902531fae24 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
new file mode 100644
index 000000000000..ec9b8f8ff5cf
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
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
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+/* The wrapper registers are only accessible while i2c_sel is running. */
+#define GATE_IMP(_id, _name, _shift)					\
+	GATE_MTK_FLAGS(_id, _name, "i2c_sel", &imp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate impc_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C5, "impc_i2c5", 0),
+	GATE_IMP(CLK_IMPC_I2C6, "impc_i2c6", 1),
+};
+
+static const struct mtk_gate imps_clks[] = {
+	GATE_IMP(CLK_IMPS_I2C1, "imps_i2c1", 0),
+	GATE_IMP(CLK_IMPS_I2C2, "imps_i2c2", 1),
+	GATE_IMP(CLK_IMPS_I2C3, "imps_i2c3", 2),
+	GATE_IMP(CLK_IMPS_I2C4, "imps_i2c4", 3),
+	GATE_IMP(CLK_IMPS_I2C7, "imps_i2c7", 4),
+	GATE_IMP(CLK_IMPS_I2C8, "imps_i2c8", 5),
+	GATE_IMP(CLK_IMPS_I2C9, "imps_i2c9", 6),
+};
+
+static const struct mtk_gate impw_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, "impw_i2c0", 0),
+};
+
+static const struct mtk_clk_desc impc_desc = {
+	.clks = impc_clks,
+	.num_clks = ARRAY_SIZE(impc_clks),
+};
+
+static const struct mtk_clk_desc imps_desc = {
+	.clks = imps_clks,
+	.num_clks = ARRAY_SIZE(imps_clks),
+};
+
+static const struct mtk_clk_desc impw_desc = {
+	.clks = impw_clks,
+	.num_clks = ARRAY_SIZE(impw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_imp_iic_wrap[] = {
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-c", .data = &impc_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-s", .data = &imps_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-w", .data = &impw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_imp_iic_wrap);
+
+static struct platform_driver clk_mt6895_imp_iic_wrap_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-imp_iic_wrap",
+		.of_match_table = of_match_clk_mt6895_imp_iic_wrap,
+	},
+};
+module_platform_driver(clk_mt6895_imp_iic_wrap_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 I2C wrapper clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


