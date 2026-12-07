Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36949606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aEmYKZHz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tii51bTp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=; b=aEmYKZHzMI7mPp
	+UZYquDpYGiOkDsBE/RY63NOUU5tm8qxb5QZN+wqE7l9hgKQh0jfEjkPBRArA+911O0oniLpRtAUi
	pFgolEXF1NB3cRwF+yxBNQAFiCI58wsBsXiv1JMRvUs7j0wVpr8rdFf6lbuKqdYnWCswSRXqGoDN3
	ET3IF+Ph/QCzRTPrARJqqWmrJsIdjMpaXg3N/kQwnORazUqARackaxYeoSkpib42za5xk45l3jmSW
	e93/in6rTZjBzY4ZhWS0uBC4APZe6pL6rTpyQ8NfcKQcIlbEUQhp6xUVw8vPXBJmgD2mtwY214g0O
	WJ9QylmTtuEzeopQaLaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1w-00000006aMT-0bLE;
	Mon, 07 Dec 2026 16:57:36 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1S-00000006Zn8-00KU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:13 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so25704045e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662624; x=1797267424; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=Tii51bTpT4NSLMm+NdyFN3jWn8M2V+UUA57AEzeH1W8uNnMq4voIHwe6x4jVCK+HmO
         uNhs95Nah1Q/M/ppqtDi9125Y8SuDBjfKkkhFPskLo/Mf8LWLSCTjopuLZ5U8Y7IpAiN
         uD5ziXPlYFacQQGMLq2qyI6Lm4YnS83OeuVmJmd7rCvvKIXGTfNfDJrtO5pCTYV19Pmx
         wT/GbEEAZq5hbooV64NjMfliRcJVbg9v4dyJt+9mFMBXDJB0hP7TmCuwzIJew6paLsOy
         8W/gk84OcJ06h9Sfm/gosn5N2eded+mD99kFd4ya66tZbhexAEeBeoYOaKb9GQbXIVyQ
         8YTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662624; x=1797267424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=ehvL89W11icGnBHhY/YmjGOj+j3r8AeIKZMWL+1t1+WIlGIgEZVUD7iujv9w6I9m/m
         BHJZArRn/Jqwpsx+kXSC7PGf5yeS94o380nEYCYpsfu0cNHxsoErLTzOk1Sgl9K54UdY
         +3Vk1i7Ge4Hb+7MhiHvzxnLSlkzWkRUAvUXSzEk8QMASJbvIpVBBuZHf6Iw+spPHQYwA
         W0wAIaAofuPa8TngteTgDAc8WaxPMcwdPF+ptGEbCBMmNifuRdF9EY/ebCuDwTGfXEpC
         7xAk48QWq4GYUf7ldm4FmVsgQGNrcTRT1M+DXX7TUdPjrqAN0XQW0Gym3s5KkzOtGvc5
         iT/A==
X-Forwarded-Encrypted: i=1; AL+hErE07h4DF6zDljt7evx4xgAG7obSGp/KwSJ0eWjIamLHNZTfGvRox5WsPihR1yua7TzTOAvZWntmM2rIL0mZs3Uq@lists.infradead.org
X-Gm-Message-State: APuU4Z/c5irJMDZu4ku4g6ebs1JieVaYLuFtOwGdEBcIIUF7OVzTBJrt
	lIDi/yzCIvxc8EghemDt4leIuAsS1pZtTRIkha0fAyt8vigjHLCUOzr2
X-Gm-Gg: AZFdTZcNKgUaSz+ArAutYCwSg69YSGOGIWN36mzUD0EcXt+2ksWPdanHzfgoajsIGlv
	XBOK4tLZxSHTQ5QArqwyOBVHUQv69JAM/3aQ8ZhjadMnVKYoAWyjbAkhobJHk++rRPzUnJc/9KV
	VjOjGjsc2EXpeg2U8r//71+czq+mJvx0nCmE83hx6JYguZpao/bmMQulySk9Dhc4T1k1GhpK895
	uJOWrSQrsHhkMB5JZ5YxHTdVh6XTAIFqEVsLiholXOK+Ty4KKf8aJ9ShI3fZgF77JidmgkpM/5A
	RBB9cvEA8WZPb6V25GDOhXwLrmd9G+TTpGBxrXzxxD48F8wMAeJ3fQiLupP294lFaYtarTLNZtW
	lghcrkC7wz1Tajl/lYBjkq/SFCQKPa94VmQ/GLqBK/XHVdBc1kOCxQ7frhyHd/SfL6GNapOSBVh
	1ejQ+nmEno+EvRmYB8xSZXrq5i1l36Oaxhkl7Tm2ckYP3LEIZ4siJj13ms59QSfJZI4c1r5s2zP
	bQDrBxxO1RnnyB+UpgULHiJQLpf4S2KNOhm2HsE4stawkQWVVEIshPIxfZsqDN1CGejBAMNtQva
	Gk5ytsZvU2of6s1YwbwFRLbRT8an7aW3WWHxWRNdw0uqanVXP4KxRn/vamH6xUo6bYTbzCZQBw=
	=
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr4786125e9.7.1796662624173;
        Mon, 07 Dec 2026 08:57:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:05 +0300
Subject: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085706_450415_DCE3BF83 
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

Add support for the clock gates of the MT6895 camera control unit
(CCU). The block is in the CAM_MAIN power domain, and SCPSYS needs its
larb gate as a subsys clock to switch that domain, as the vendor driver
does, so the controller can not depend on it and does not use runtime
PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 +++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-ccu.c | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 86a9b5d6253d..3cc889706693 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_CAMSYS
 	help
 	  This driver supports MediaTek MT6895 camsys clocks.
 
+config COMMON_CLK_MT6895_CCUSYS
+	tristate "Clock driver for MediaTek MT6895 ccusys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 ccusys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1acc505fe9ff..f30346fb5a39 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CCUSYS) += clk-mt6895-ccu.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek/clk-mt6895-ccu.c
new file mode 100644
index 000000000000..21c83c7afb79
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
@@ -0,0 +1,59 @@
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
+static const struct mtk_gate_regs ccu_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CCU(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate ccu_clks[] = {
+	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
+	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
+	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
+	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
+};
+
+/*
+ * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
+ * controller must not depend on that domain.
+ */
+static const struct mtk_clk_desc ccu_desc = {
+	.clks = ccu_clks,
+	.num_clks = ARRAY_SIZE(ccu_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_ccu[] = {
+	{ .compatible = "mediatek,mt6895-ccusys", .data = &ccu_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ccu);
+
+static struct platform_driver clk_mt6895_ccu_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ccu",
+		.of_match_table = of_match_clk_mt6895_ccu,
+	},
+};
+module_platform_driver(clk_mt6895_ccu_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 ccusys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


