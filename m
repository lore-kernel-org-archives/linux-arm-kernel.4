Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C23606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcWOLJVG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCoLUGuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=; b=QcWOLJVGVtFdkt
	CkPk/Ns5PMIoXwLsMLNLUt1b9N5e8qfGhR7kt9mNpAt2mInW2eNOK69k62GfIpf/mC/4NuPddtFMi
	uxxeyv1Lt3GsEwLR/v8kr4nNqKT6iTExk2LMcioceleDtExKVQzJLLapObojAsyuQyYwPHsn6jOW4
	rN8V9WBiPJtVZ0UAFEP+zsHmnwGL/3VMDJPunU+oIuto8lXbXu3znzKLAgzbAhIhlaY+1S/SVo8xq
	K8+Lh+MWMTldZGpWL8R5geux5qgq6VlapiYVsxU50V2sZFjw8rW2eDOHxSBLfSKk+kSfMQJA9sdgE
	XCWIGd+Zc1ShLy17mBxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac14-00000006ZP3-0uCx;
	Mon, 07 Dec 2026 16:56:42 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0s-00000006Z9R-2ww7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:39 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb61185057so20489105e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662588; x=1797267388; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=lCoLUGuCpDe9aBnQULIaWOoA8PONfs4B0YfRRw0kNPA8gSEu135afenXmwaZEW1Tvz
         4Twr8YRkSbgpUrOMt0Pv1qjUBa09Yyo49m/Cxdhxyv25dU3YymyvFEfg9homUZK+ODEN
         JM0jQ0VEYwV6sgI4aqSDtr9Q4ethf3dx13BIwFfwxtgzwdPDZukbUcmyR8M2WdrXGJEo
         3iIC0PEXXOSjWAqL3CRhk9RPTw866fVkIjOdD6T0Q78zkN15+/3sQ6d8zyv21LsH7QTD
         7P8TzC4gDmMReiZdNeoP+4qhtck5F5lQ3rBjtst44XheSGhSNLgsGuxPGvYtHhaN5+AP
         P2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662588; x=1797267388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=GAckPbpE2mskj71Pz0RhDtuX6fOYvU6wVllqAshyTi0kSo3cLwSEJdBjFncM81pF1q
         EJ/6bwRBH9IjNq616zu3fuQyrhtJ4zO8h1cshx8uDdUmxXOitRsLeSnEevK0VZ0wnQsY
         a7xJ3oYtv9e6Jwe2nlTRiONpncdNl84l5Nz9fpJWkilS19PGqSbA6jyou8S8FCwudbby
         rt91QwkobPgQyTaeUpcE6dnz7wsNDFNPmyAmn8+gxtjLxosxCKqeCuGmcFYykF4g1TCr
         lgCXjdycqY6KUZZO1kY7frapIjMYee/qvAH+v5k0JGM1kZI3aJwrmqPbKxC6J2QyPtvJ
         dFfQ==
X-Forwarded-Encrypted: i=1; AL+hErF1MDkSpBHa7gjeXB7KHAa9a32LHsx7ZkwTHSpf3Y0Bjx2ezUzCcQmq7jHt5Ayc9kl7sU3KxZJMmrtF4FLJG/sj@lists.infradead.org
X-Gm-Message-State: APuU4Z+rbgVWf3/UdmFGYmaEHM2/OSQkjChiv+fi9yg2ivR8Mar8z84H
	AWGtYvTNKA2yYUXvu0onb/ogD9XkDQjYstlQTgU9ltDnk0ImNyBh1Yrc
X-Gm-Gg: AZFdTZcGAQUrR5FifdH5ugl3MnZg2ZgrWoouDJ8oqVns3OISeBqY+vSNeUfxK6ORVYj
	G1+ScHyLoJGAifGjvQPQOcuCTZuTvuJlxNdxtNFMdS05TOGYGoWgAkcEunSHB95I18dIEt87nl2
	BV5vpE4gKD1dwcbK9mTVHaXveU7Ttx94VH1gm80sSL/jIszrgHVzhd2IopfHHaa1AXdzqkxp+pm
	kUS2MjYk2D9WzQmIwKjt688Aj1TbCJsAK2vTRVzSN86JmEtRNje6GN3csGHpnUlc3RsOMOQjLsv
	vbBmqU2ktXA7AXzOtw+VgQGa60bjvjRZ0grz0q514KM0fnS9KltNMp5HhNTfrU3WFm9m0ZI8TOj
	/6x+4asu9zdxQaK4ufcSUrj6xaqtt12JVQlJY6YGrZyBpJiDI3y3lXD9CJJ7Cktfc0PewRfcTTR
	4kq8o1lElb40Pl2+02g7D/B3V4a0Vm6P1DsQSk2dHpPSPQ8rEv/jUZ46kGcDSqg8L3I8HlWbj8m
	qsqt7nlAQFzL0I7sTpm+vt2l6IEoNCaVB5ys7pDiHiEt6QdlDGG6q8tOHXCH5F4j8JaCaJOZXOG
	RpA+YGrhbzA2HRtnA6fCJHhPGJTlLuzz2saUpY2ESKY/KdEsIXCTmrZUJObd7dJV+UkWgCrL
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr222911545e9.4.1796662588220;
        Mon, 07 Dec 2026 08:56:28 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:27 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:56 +0300
Subject: [PATCH 08/19] clk: mediatek: Add MT6895 pericfg_ao clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-8-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085630_819750_2ED98399 
X-CRM114-Status: GOOD (  18.64  )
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

Add the driver for the MT6895 pericfg_ao clock gates. Unlike the
pericfg_ao of other recent MediaTek SoCs, each gate group has no
separate set and clear registers: a single register gates the clocks
whose bits are set.

The vendor driver parents the gates of the second USB port to the muxes
of the first one, usb_sel and ssusb_xhci_sel. Parent them to usb_1p_sel
and ssusb_xhci_1p_sel instead: the second port does not release its sys
clock domain from reset while usb_1p_sel is gated, nor its xhci clock
domain while ssusb_xhci_1p_sel is gated, whatever the state of usb_sel
and ssusb_xhci_sel.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile             |   2 +-
 drivers/clk/mediatek/clk-mt6895-peri_ao.c | 107 ++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 9a280915976f..06db20ffaac2 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-peri_ao.c b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
new file mode 100644
index 000000000000..4b0e86e118f1
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
@@ -0,0 +1,107 @@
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
+static const struct mtk_gate_regs perao0_cg_regs = {
+	.set_ofs = 0x3c,
+	.clr_ofs = 0x3c,
+	.sta_ofs = 0x3c,
+};
+
+static const struct mtk_gate_regs perao1_cg_regs = {
+	.set_ofs = 0x40,
+	.clr_ofs = 0x40,
+	.sta_ofs = 0x40,
+};
+
+#define GATE_PERAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_PERAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate perao_clks[] = {
+	/* PERAO0 */
+	GATE_PERAO0(CLK_PERI_AO_UART0, "peri_ao_uart0", "uart_sel", 0),
+	GATE_PERAO0(CLK_PERI_AO_UART1, "peri_ao_uart1", "uart_sel", 1),
+	GATE_PERAO0(CLK_PERI_AO_UART2, "peri_ao_uart2", "uart_sel", 2),
+	GATE_PERAO0(CLK_PERI_AO_PWM_HCLK, "peri_ao_pwm_hclk",
+		    "peri_axi_sel", 8),
+	GATE_PERAO0(CLK_PERI_AO_PWM_BCLK, "peri_ao_pwm_bclk", "pwm_sel", 9),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK1, "peri_ao_pwm_fbclk1",
+		    "pwm_sel", 10),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK2, "peri_ao_pwm_fbclk2",
+		    "pwm_sel", 11),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK3, "peri_ao_pwm_fbclk3",
+		    "pwm_sel", 12),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK4, "peri_ao_pwm_fbclk4",
+		    "pwm_sel", 13),
+	GATE_PERAO0(CLK_PERI_AO_BTIF, "peri_ao_btif", "peri_axi_sel", 14),
+	GATE_PERAO0(CLK_PERI_AO_DISP, "peri_ao_disp", "disp_pwm_sel", 15),
+	GATE_PERAO0(CLK_PERI_AO_DISP_H, "peri_ao_disp_h", "disp_pwm_sel", 16),
+	GATE_PERAO0(CLK_PERI_AO_SPI0_BCLK, "peri_ao_spi0_bclk", "spi_sel", 17),
+	GATE_PERAO0(CLK_PERI_AO_SPI1_BCLK, "peri_ao_spi1_bclk", "spi_sel", 18),
+	GATE_PERAO0(CLK_PERI_AO_SPI2_BCLK, "peri_ao_spi2_bclk", "spi_sel", 19),
+	GATE_PERAO0(CLK_PERI_AO_SPI3_BCLK, "peri_ao_spi3_bclk", "spi_sel", 20),
+	GATE_PERAO0(CLK_PERI_AO_SPI4_BCLK, "peri_ao_spi4_bclk", "spi_sel", 21),
+	GATE_PERAO0(CLK_PERI_AO_SPI5_BCLK, "peri_ao_spi5_bclk", "spi_sel", 22),
+	GATE_PERAO0(CLK_PERI_AO_SPI6_BCLK, "peri_ao_spi6_bclk", "spi_sel", 23),
+	GATE_PERAO0(CLK_PERI_AO_SPI7_BCLK, "peri_ao_spi7_bclk", "spi_sel", 24),
+	/* PERAO1 */
+	GATE_PERAO1(CLK_PERI_AO_DMA_BCLK, "peri_ao_dma_bclk",
+		    "peri_axi_sel", 5),
+	GATE_PERAO1(CLK_PERI_AO_USB_FRMC, "peri_ao_usb_frmc",
+		    "univpll_192m_d4", 8),
+	GATE_PERAO1(CLK_PERI_AO_USB_SYS, "peri_ao_usb_sys", "usb_sel", 10),
+	GATE_PERAO1(CLK_PERI_AO_USB_XHCI, "peri_ao_usb_xhci",
+		    "ssusb_xhci_sel", 11),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_FRMC, "peri_ao_usb1p_frmc",
+		    "univpll_192m_d4", 15),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_SYS, "peri_ao_usb1p_sys",
+		    "usb_1p_sel", 17),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_XHCI, "peri_ao_usb1p_xhci",
+		    "ssusb_xhci_1p_sel", 18),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1, "peri_ao_msdc1", "msdc30_1_sel", 21),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1_HCLK, "peri_ao_msdc1_hclk",
+		    "peri_axi_sel", 22),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2, "peri_ao_msdc2", "msdc30_2_sel", 23),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2_HCLK, "peri_ao_msdc2_hclk",
+		    "peri_axi_sel", 24),
+};
+
+static const struct mtk_clk_desc perao_desc = {
+	.clks = perao_clks,
+	.num_clks = ARRAY_SIZE(perao_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_peri_ao[] = {
+	{ .compatible = "mediatek,mt6895-pericfg-ao", .data = &perao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_peri_ao);
+
+static struct platform_driver clk_mt6895_peri_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-peri_ao",
+		.of_match_table = of_match_clk_mt6895_peri_ao,
+	},
+};
+module_platform_driver(clk_mt6895_peri_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 peripheral clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


