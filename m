Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A63606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vUyfL2oU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJweco4n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=; b=vUyfL2oU9VzFmV
	K90tdffZslTvA/d0ZW7b34v0euPSLaddjaVeJ8C1ZXZnjfauh2gea2H1sVUfbz8Mvhc84gkdkzc04
	fCs3GovwpJFw90jMHGk6YHMZxll+ASLHfTGaXaqtiEE+ySSnElEJxe+8hlA7Ry0UctI7kB0uwtkJS
	88chZG42DeyLyS9b/8piVScNFdyqPjNStnmGQrB/kztGRT6L5khYclzhmfuBVeBn04pc2A4zhvAeo
	RGTzlHUYIQmlUNp2f7Cj2870MbNUnn8w9KsahRud55hJok6rZVeDdzM6YPKeH7lPlx6QKKCdZ4DRe
	PkfX+SuPrZpXFtuu3zvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2d3-00000001As4-1S2t;
	Fri, 11 Dec 2026 15:33:49 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2cw-00000001Aq3-325G
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:33:43 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8012325e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003221; x=1797608021; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=;
        b=kJweco4nlii9JnPrc8mzMLFwcfdh7HuKLSQnTbBp4gu0rxGSt9e+vpfYOz7kN1yDhu
         W6Gyg71TKjPFluIc+GD1iMpEg21w8/8AIMw+mA76wwRhg6Ubgrrx5fleWam37Z2yrtcJ
         1ChuCJv26gmXr0W2Dj/2IjsgC6/FA98uesHxQMqzI16b5p4W5Otrt4dLGLgHHtll9BGF
         9SzCVkEusR83wuxgb9iwf3aCn8jCJVeJjoJBslKwOlxmxF4jG2QUqv0lpc70u0Ji9ObJ
         ymU6XOsihINmq0svvyXbN6slyIboyyYMWtXLCMCgwmgDmJ457Nfg3acLN+hIXDx6pnPE
         umpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003221; x=1797608021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=;
        b=lS6fJMljN+wIhguS+lGxX+Svi9av1qt2FrYzNL8EZvdZmPx1FgtV8xfsh47ruh4IPt
         MdfhJXCFRpW9a2R/WvVK6/LzpR7jl+9djzkvFzzgSCKvoi79JRXMCxpr/wnXiT3yVYEp
         LfJqgC+qQFtWT8/92bdok9mhXRgqLC2lrUDhuLI799ObkU7smVE3FK23vHEY8717v8pr
         3sLWXm5xMzDKLs1/e1gZEKplZmHgxelxorMUFmXt5uqumR4AXFnBf3Q7MhvJDnTPTRCj
         cTKyG9zhDHxBWiHkanvPUIeGY0qlvw5kwQTuTON7IOATWq3oIvIhBO2qLj7aeN1s9ydx
         3O6A==
X-Forwarded-Encrypted: i=1; AL+hErG2AhFfbdvtbpNmRk2eGNWNHlV9Yvk6aTvCQygL6BHvlpDie5ELY9vpEYN2A9r//Z6Vocns2RtP7BxiKpWIhuka@lists.infradead.org
X-Gm-Message-State: APuU4Z8AVO8p64mcWk90hdbZa5c02R304hdztzgynwwOFwILm1RVM4T6
	/77rOq7PlV5LFp79XYQWxwVani33KH3xXxG+Tdt9XylBelhE7+JoEDBh
X-Gm-Gg: AZFdTZcNzrGojMKvuYrG1ILAvigTj4quS5kgg5AETtxTi8Bv9yJUvLODBBO0BLL6zXP
	IIrPAm3AOPPfXZKExISR3XhzI0MfR/zk1Ct4DmHuwUlvM/baogrbsKdloczNX1ZzimzqrjrRhtK
	EIYE+Kywhy+IUB4z3XQdGHgX+uRTYnmhujne1/9wEoLnJ/YckqZdhK4iqHJN/WB/9cuH8yIVaBY
	XaJKdyXlkE2N6yfqSHWY1wfK4OaCgOjY3HqJelx9Rj7Rs3yp1cGvbSY2iDMq55H66KSHdv83SzQ
	++z7eHlKJ4zYHcsK5eRqJtGc3tglcsYtgxG9NgSI7VmboH3Vww79A52KNJGPsSgIlY2P/IHiw4b
	bxxyv/P6Vtko/4jZ0jKY8oz1BwBtol9zUQvL+2QUTgdL+nX4DOmaFo7bRL0E4ppJwsvcz6G52U2
	ffXHUm8RxcswiPTEuSyPKBG+PJHXVMAMWYF0E1dzrB5yI2MRSYuKzn1tm/j1CN97EjItrIjsmap
	MxhB/tcwL/D0duFrg/Ii+7vZZL0eMIMoD/MnAkJOpkEdw9gCHTongPjaseMYtXQXJ3jkjoPb4AH
	kRaYXJmji+2RbPGOExIIch6mmXlA9bdJNR+vdBR62L4g7xGVuven
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr67307305e9.18.1797003220743;
        Fri, 11 Dec 2026 07:33:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6613466f8f.49.2026.12.11.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:33:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Date: Fri, 11 Dec 2026 16:33:36 +0100
Message-ID: <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073342_814734_5BFD9EB4 
X-CRM114-Status: GOOD (  26.86  )
X-Spam-Score: -2.1 (--)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D. The register layout comes from the SigmaStar vendor kernel.

- Each clock is a gate and a mux in a 16-bit register. Register it as a
  composite of the generic mux and gate.
- The gate bit is set to stop the clock.
- Some mux inputs are MPLL outputs divided by a fixed factor inside the
  block. Register them as fixed factor clocks.
- Two or three clocks share each register, so one lock covers all of
  them.

The CPU, bus and memory clocks of the block are not registered. The
boot loader sets them up, and gating them would hang the SoC.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/mstar/Kconfig              |   8 ++
 drivers/clk/mstar/Makefile             |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c | 192 +++++++++++++++++++++++++
 3 files changed, 201 insertions(+)
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c

diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
index b9bcb5e028141..b9e9194263559 100644
--- a/drivers/clk/mstar/Kconfig
+++ b/drivers/clk/mstar/Kconfig
@@ -14,3 +14,11 @@ config MSTAR_MSC313_MPLL
 	help
 	  Support for the MPLL PLL and dividers block present on
 	  MStar/Sigmastar SoCs.
+
+config SSTAR_SSD20XD_CLKGEN
+	bool "SigmaStar SSD20xD CLKGEN driver"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	default ARCH_MSTARV7
+	help
+	  Support for the clock generator of the SigmaStar SSD201 and
+	  SSD202D. It makes the clocks of most peripherals.
diff --git a/drivers/clk/mstar/Makefile b/drivers/clk/mstar/Makefile
index 17d97eedcd366..2e501edc24798 100644
--- a/drivers/clk/mstar/Makefile
+++ b/drivers/clk/mstar/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_MSTAR_MSC313_CPUPLL) += clk-msc313-cpupll.o
 obj-$(CONFIG_MSTAR_MSC313_MPLL) += clk-msc313-mpll.o
+obj-$(CONFIG_SSTAR_SSD20XD_CLKGEN) += clk-ssd20xd-clkgen.o
diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
new file mode 100644
index 0000000000000..d857861601c40
--- /dev/null
+++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SigmaStar SSD20xD clock generator (CLKGEN)
+ *
+ * Each clock is a gate and a mux in a 16-bit register. The mux selects
+ * one of the MPLL outputs or the 12 MHz reference, some of them divided
+ * by a fixed factor inside the block.
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
+
+/* Input clocks, in the order of the binding */
+enum {
+	IN_XTAL,
+	IN_MPLL_432,
+	IN_MPLL_288,
+	IN_MPLL_216,
+	IN_MPLL_172,
+	IN_MPLL_144,
+	IN_MPLL_123,
+	IN_MPLL_86,
+};
+
+/* Fixed dividers of the block */
+enum {
+	DIV_MPLL_288_2,
+	DIV_MPLL_288_4,
+	DIV_MPLL_216_2,
+	DIV_MPLL_216_4,
+	DIV_NUM
+};
+
+struct ssd20xd_div {
+	const char *name;
+	u8 parent;
+	u8 div;
+};
+
+static const struct ssd20xd_div ssd20xd_divs[DIV_NUM] = {
+	[DIV_MPLL_288_2] = { "mpll_288_div2", IN_MPLL_288, 2 },
+	[DIV_MPLL_288_4] = { "mpll_288_div4", IN_MPLL_288, 4 },
+	[DIV_MPLL_216_2] = { "mpll_216_div2", IN_MPLL_216, 2 },
+	[DIV_MPLL_216_4] = { "mpll_216_div4", IN_MPLL_216, 4 },
+};
+
+/* A mux parent: an input clock or a fixed divider */
+#define P_IN(n)		(n)
+#define P_DIV(n)	(0x80 | (n))
+#define P_IS_DIV(p)	((p) & 0x80)
+#define P_IDX(p)	((p) & 0x7f)
+
+#define SSD20XD_MAX_PARENTS	4
+
+struct ssd20xd_clk {
+	const char *name;
+	u16 reg;
+	u8 gate_bit;
+	u8 mux_shift;
+	u8 mux_width;
+	u8 num_parents;
+	/* in mux value order; the values after the last parent are unused */
+	u8 parents[SSD20XD_MAX_PARENTS];
+};
+
+#define SSD20XD_CLK(_id, _name, _reg, _gate, _shift, _width, _parents)	\
+	[_id] = {							\
+		.name = _name,						\
+		.reg = _reg,						\
+		.gate_bit = _gate,					\
+		.mux_shift = _shift,					\
+		.mux_width = _width,					\
+		.num_parents = sizeof((const u8[])_parents),		\
+		.parents = _parents,					\
+	}
+
+#define UART_PARENTS	{ P_IN(IN_MPLL_172), P_DIV(DIV_MPLL_288_2), P_IN(IN_XTAL) }
+#define MSPI_PARENTS	{ P_DIV(DIV_MPLL_216_2), P_DIV(DIV_MPLL_216_4), P_IN(IN_XTAL), \
+			  P_DIV(DIV_MPLL_288_2) }
+#define MIIC_PARENTS	{ P_DIV(DIV_MPLL_288_4), P_DIV(DIV_MPLL_216_4), P_IN(IN_XTAL) }
+#define EMAC_AHB_PARENTS { P_DIV(DIV_MPLL_288_2), P_IN(IN_MPLL_123), P_IN(IN_MPLL_86) }
+
+static const struct ssd20xd_clk ssd20xd_clks[] = {
+	SSD20XD_CLK(SSD20XD_CLK_UART0, "uart0", 0xc4, 0, 2, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_UART1, "uart1", 0xc4, 8, 10, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_UART2, "uart2", 0xc4, 12, 14, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_FUART, "fuart", 0xd0, 0, 2, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI0, "mspi0", 0xcc, 0, 2, 2, MSPI_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI1, "mspi1", 0xcc, 8, 10, 2, MSPI_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC0, "miic0", 0xdc, 0, 2, 2, MIIC_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC1, "miic1", 0xdc, 8, 10, 2, MIIC_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_EMAC_AHB, "emac_ahb", 0x108, 0, 2, 2, EMAC_AHB_PARENTS),
+};
+
+/* Several clocks share one register */
+static DEFINE_SPINLOCK(ssd20xd_clkgen_lock);
+
+static int ssd20xd_clkgen_probe(struct platform_device *pdev)
+{
+	struct clk_hw *div_hws[DIV_NUM];
+	struct clk_hw_onecell_data *data;
+	struct device *dev = &pdev->dev;
+	void __iomem *base;
+	unsigned int i, j;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < DIV_NUM; i++) {
+		const struct ssd20xd_div *d = &ssd20xd_divs[i];
+
+		div_hws[i] = devm_clk_hw_register_fixed_factor_index(dev, d->name, d->parent,
+								     0, 1, d->div);
+		if (IS_ERR(div_hws[i]))
+			return PTR_ERR(div_hws[i]);
+	}
+
+	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(ssd20xd_clks)), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+	data->num = ARRAY_SIZE(ssd20xd_clks);
+
+	for (i = 0; i < ARRAY_SIZE(ssd20xd_clks); i++) {
+		const struct ssd20xd_clk *c = &ssd20xd_clks[i];
+		struct clk_parent_data pdata[SSD20XD_MAX_PARENTS] = {};
+		struct clk_gate *gate;
+		struct clk_mux *mux;
+		struct clk_hw *hw;
+
+		mux = devm_kzalloc(dev, sizeof(*mux), GFP_KERNEL);
+		gate = devm_kzalloc(dev, sizeof(*gate), GFP_KERNEL);
+		if (!mux || !gate)
+			return -ENOMEM;
+
+		for (j = 0; j < c->num_parents; j++) {
+			u8 p = c->parents[j];
+
+			if (P_IS_DIV(p))
+				pdata[j].hw = div_hws[P_IDX(p)];
+			else
+				pdata[j].index = P_IDX(p);
+		}
+
+		mux->reg = base + c->reg;
+		mux->shift = c->mux_shift;
+		mux->mask = GENMASK(c->mux_width - 1, 0);
+		mux->lock = &ssd20xd_clkgen_lock;
+
+		gate->reg = base + c->reg;
+		gate->bit_idx = c->gate_bit;
+		gate->flags = CLK_GATE_SET_TO_DISABLE;
+		gate->lock = &ssd20xd_clkgen_lock;
+
+		hw = devm_clk_hw_register_composite_pdata(dev, c->name, pdata, c->num_parents,
+							  &mux->hw, &clk_mux_ops, NULL, NULL,
+							  &gate->hw, &clk_gate_ops, 0);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw), "failed to register %s\n",
+					     c->name);
+		data->hws[i] = hw;
+	}
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+}
+
+static const struct of_device_id ssd20xd_clkgen_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-clkgen" },
+	{ }
+};
+
+static struct platform_driver ssd20xd_clkgen_driver = {
+	.driver = {
+		.name = "ssd20xd-clkgen",
+		.of_match_table = ssd20xd_clkgen_of_match,
+		.suppress_bind_attrs = true,
+	},
+	.probe = ssd20xd_clkgen_probe,
+};
+builtin_platform_driver(ssd20xd_clkgen_driver);
-- 
2.53.0


