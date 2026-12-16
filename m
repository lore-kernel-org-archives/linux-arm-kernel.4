Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FA2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vKPFAl1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFytyRJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=; b=4vKPFAl1636wkb
	otMW6Ouo6s4Yh26lS80JbDWv/lKxniQ3fGmxMK9/VwYDZwizFC3CB63S5adz6Um0eH+s/D3Zg1RW6
	d6+/FnZ0tCGWtLpTf+8IJKWbUGYPNibD2kgT8NY5n8JrRAfr1Moq0YyedAHvEUwiHNgFe9G1u2E6E
	vcv0gwLKgemyN7mdFgZjAqlGi023GI3/buKPwtVkgV+dEWDf6hb2cevz/j1d2vqTgKRk7dVLw/zMJ
	lKoVQhKdn8L04BNocYnx+FRWtWeje/9TcwR0DSSie2vu1sBlskDa7f/6NUCv/5fHbs/HHL5ayC3G5
	gNS2d3ThcGdUXsW8EyZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCe-0000000D73i-0YM5;
	Wed, 16 Dec 2026 09:21:40 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCY-0000000D71t-11JZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:21:35 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1120518f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412892; x=1798017692; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=;
        b=sFytyRJLMtMAWnaNA7tzwidHTctzEZEZN2g6/w9/54qcs4zcuHWaFMX9X09QFBZWr+
         PxgxjPJS5u51h1tAilwP0q/p0fiSD6bWwj1IURrJ2bNaL6xBFvsK36lb/R7mjzgd8uha
         7aKXI7C0rPUAZWfVG5YFJR8Sn1mRfGmDbdFMOXW7bVKoRhEUfOry3QUDKXuuYrsBF+48
         QorTIiyyu7TjZ3XIkJXIMfjIFbjAev9hcVW8n8Rq3oJPojPIludUpFngRrpqfnTizWKr
         uiN917H5LRmZ6LodPhw3LsogVWeYxFUDs6kmxUGOhcVmh4hkcGl4TMSRPYGbrischzMb
         VSQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412892; x=1798017692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=;
        b=eiyT6N1n4yUPbovougX5fL9VUMXzrfuaV45smwJegh8qnRMxrRe1AfMm323U3KXmc9
         V+JK2q4eoruYCUQ5X8LpB7KwscDKTV/oGUHn4bQkR5aZLopqptM6euVQq2+Cj1xZyXQC
         JZO23vG4IBiKqJNw5/F8TqQdK7hdcfglr7leJgSk8vgbUxejFEpumhicPipLV0zUW0Ha
         7RwtNTJAHLM/2EfRZXdJxfoDRQxjt0FbbqvcWQx8sj/5hyfYKe8z+ptNAqrs08MriLYa
         Pn0o7dYbV5AqQWb4M27KIW9IFhXYJbnEgd6bpFcjh/wXL44RPDlANph5LP9oMnUDEA6/
         yboA==
X-Forwarded-Encrypted: i=1; AL+hErHObQ1snDFG8ka2CSKdnR66UiNhRuGOprnvD+eXfB1cHqbqjCgT9ZLCfHj4pWah1de/PagABWwZMnAWsCDQZTsa@lists.infradead.org
X-Gm-Message-State: AB4q+uHkqRFbsnJJtKjgWBXIh+Iu6Owq1NItBH/JspLxcgRJFBfqdZR+
	9mcxt5jmFh+bnpsakAXJ8tIpPW4WefO+s2ZntsgRIrBfZsTSX49DrU0Q
X-Gm-Gg: AZFdTZctqp5RmRXzRdYAY/XoS/09dLMSSkVa54L+XhUeNu7QqffXXafQFdc8vzH2KfZ
	MmTi0XAxRKnSzv+BYskNIC/54JSwmxIzJOZmPEtEhYyL1bd5LfRzAr3Ln2R6lGmOQ4cIN+SuYfA
	acqEe1+bjuEfoW07/YsiOGYacDMJnk/Kq8n+ZoM+0m3eKXWimPiypBxCwXdElEYY8RoxAO9h4D4
	LyUJk+9pOF63pDwXQMUFPvTpyg+7VlCdmEzRYkhhDxu/Q4cHSr3WdNRfCD4x6iSsrytmNp+MCpt
	ZtgV6Zzni7jb8cOPrhCfNs2Jhs4g5ymjwpmkZDkKeVBFC4W741CNZ0xCQho0c73nOXBh92QarsD
	4cNx6aKNMQRjF5sNSeLylCvB/sVzjqPqtRwrR1zNVLS5RbWqAbm3QoQzG4/lDyFBfEdjFambjfB
	yjRzrVNOWommqcXNDNNC1+XfiJ/ucqsqBzh9wWQaCDa4TJOP/BawKGvifzEwZrJTd5yfz1Xz7F2
	Ny7bq7IWIxUvGYMfrd1XVnaGTLbTWg7LYc6yDfaV2figybC5SSg5FUuoE3J6V+rLkMoe8DqdXqp
	xezWkCLBlVfiN5uVkMiVNB8/fIktDwmxNZ5iX90NkyRSitmYCujOCRF9eWDphxV1FYUcTVxLmpU
	=
X-Received: by 2002:a05:6000:4201:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4ea7f57559dmr2728042f8f.36.1797412892295;
        Wed, 16 Dec 2026 01:21:32 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Date: Wed, 16 Dec 2026 10:21:27 +0100
Message-ID: <20261216092127.1096401-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012134_348280_D8B06B28 
X-CRM114-Status: GOOD (  34.08  )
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
- The clock of the memory-mapped window of the SPI flash controller can
  also select the memory clock. Linux does not describe that clock, so
  it is a parent that is not registered and the clock has no known rate
  while it runs from it. The boot loader selects it, so the clock keeps
  its parent on rate changes.
- Bit 5 of that register must be set, or the clock runs from the 12 MHz
  reference whatever the mux says. Probe sets it.

The CPU, bus and memory clocks of the block are not registered. The
boot loader sets them up, and gating them would hang the SoC.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the clock of the memory-mapped window of the SPI flash
  controller. It keeps the memory clock that the boot loader selects,
  and probe sets the bit that lets the mux drive it.
- Make it tristate, drop suppress_bind_attrs (Uwe).
- Drop <linux/mod_devicetable.h> (Uwe).
- Prefix the driver constants and macros with SSD20XD_ (Uwe), and the
  clock names with clkgen_.
- s/makes/provides/ in the help text (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_flex().
- Report a failed fixed factor registration with dev_err_probe().

 drivers/clk/mstar/Kconfig              |  11 ++
 drivers/clk/mstar/Makefile             |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c | 222 +++++++++++++++++++++++++
 3 files changed, 234 insertions(+)
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c

diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
index b9bcb5e028141..fbf4407f4ea0d 100644
--- a/drivers/clk/mstar/Kconfig
+++ b/drivers/clk/mstar/Kconfig
@@ -14,3 +14,14 @@ config MSTAR_MSC313_MPLL
 	help
 	  Support for the MPLL PLL and dividers block present on
 	  MStar/Sigmastar SoCs.
+
+config SSTAR_SSD20XD_CLKGEN
+	tristate "SigmaStar SSD20xD CLKGEN driver"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	default ARCH_MSTARV7
+	help
+	  Support for the clock generator of the SigmaStar SSD201 and
+	  SSD202D. It provides the clocks of most peripherals.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called clk-ssd20xd-clkgen.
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
index 0000000000000..89409228aaf5a
--- /dev/null
+++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
@@ -0,0 +1,222 @@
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
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
+
+/* Input clocks, in the order of the binding */
+enum {
+	SSD20XD_IN_XTAL,
+	SSD20XD_IN_MPLL_432,
+	SSD20XD_IN_MPLL_288,
+	SSD20XD_IN_MPLL_216,
+	SSD20XD_IN_MPLL_172,
+	SSD20XD_IN_MPLL_144,
+	SSD20XD_IN_MPLL_123,
+	SSD20XD_IN_MPLL_86,
+};
+
+/* Fixed dividers of the block */
+enum {
+	SSD20XD_DIV_MPLL_288_2,
+	SSD20XD_DIV_MPLL_288_4,
+	SSD20XD_DIV_MPLL_216_2,
+	SSD20XD_DIV_MPLL_216_4,
+	SSD20XD_NUM_DIVS
+};
+
+struct ssd20xd_div {
+	const char *name;
+	u8 parent;
+	u8 div;
+};
+
+static const struct ssd20xd_div ssd20xd_divs[SSD20XD_NUM_DIVS] = {
+	[SSD20XD_DIV_MPLL_288_2] = { "clkgen_mpll_288_div2", SSD20XD_IN_MPLL_288, 2 },
+	[SSD20XD_DIV_MPLL_288_4] = { "clkgen_mpll_288_div4", SSD20XD_IN_MPLL_288, 4 },
+	[SSD20XD_DIV_MPLL_216_2] = { "clkgen_mpll_216_div2", SSD20XD_IN_MPLL_216, 2 },
+	[SSD20XD_DIV_MPLL_216_4] = { "clkgen_mpll_216_div4", SSD20XD_IN_MPLL_216, 4 },
+};
+
+/* A mux parent: an input clock, a fixed divider or a clock not registered */
+#define SSD20XD_IN(n)		(SSD20XD_IN_##n)
+#define SSD20XD_DIV(n)		(0x80 | SSD20XD_DIV_##n)
+#define SSD20XD_NONE		0x7f
+#define SSD20XD_IS_DIV(p)	((p) & 0x80)
+#define SSD20XD_IDX(p)		((p) & 0x7f)
+
+#define SSD20XD_MAX_PARENTS	5
+
+/* When bit 5 is clear, the SPI clock runs from the 12 MHz reference */
+#define SSD20XD_SPI_REG		0xc8
+#define SSD20XD_SPI_MUX_EN	BIT(5)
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
+	unsigned long flags;
+};
+
+#define SSD20XD_CLK(_id, _name, _reg, _gate, _shift, _width, _parents, _flags)	\
+	[_id] = {							\
+		.name = _name,						\
+		.reg = _reg,						\
+		.gate_bit = _gate,					\
+		.mux_shift = _shift,					\
+		.mux_width = _width,					\
+		.num_parents = sizeof((const u8[])_parents),		\
+		.parents = _parents,					\
+		.flags = _flags,					\
+	}
+
+#define SSD20XD_UART_PARENTS \
+	{ SSD20XD_IN(MPLL_172), SSD20XD_DIV(MPLL_288_2), SSD20XD_IN(XTAL) }
+#define SSD20XD_MSPI_PARENTS \
+	{ SSD20XD_DIV(MPLL_216_2), SSD20XD_DIV(MPLL_216_4), SSD20XD_IN(XTAL), \
+	  SSD20XD_DIV(MPLL_288_2) }
+#define SSD20XD_MIIC_PARENTS \
+	{ SSD20XD_DIV(MPLL_288_4), SSD20XD_DIV(MPLL_216_4), SSD20XD_IN(XTAL) }
+#define SSD20XD_EMAC_AHB_PARENTS \
+	{ SSD20XD_DIV(MPLL_288_2), SSD20XD_IN(MPLL_123), SSD20XD_IN(MPLL_86) }
+/* The last one is the memory clock, not described in Linux */
+#define SSD20XD_SPI_PARENTS \
+	{ SSD20XD_IN(MPLL_216), SSD20XD_DIV(MPLL_216_2), SSD20XD_IN(MPLL_86), \
+	  SSD20XD_DIV(MPLL_288_4), SSD20XD_NONE }
+
+static const struct ssd20xd_clk ssd20xd_clks[] = {
+	SSD20XD_CLK(SSD20XD_CLK_UART0, "clkgen_uart0", 0xc4, 0, 2, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_UART1, "clkgen_uart1", 0xc4, 8, 10, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_UART2, "clkgen_uart2", 0xc4, 12, 14, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_FUART, "clkgen_fuart", 0xd0, 0, 2, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI0, "clkgen_mspi0", 0xcc, 0, 2, 2, SSD20XD_MSPI_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI1, "clkgen_mspi1", 0xcc, 8, 10, 2, SSD20XD_MSPI_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC0, "clkgen_miic0", 0xdc, 0, 2, 2, SSD20XD_MIIC_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC1, "clkgen_miic1", 0xdc, 8, 10, 2, SSD20XD_MIIC_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_EMAC_AHB, "clkgen_emac_ahb", 0x108, 0, 2, 2,
+		    SSD20XD_EMAC_AHB_PARENTS, 0),
+	/*
+	 * Memory-mapped window of the SPI flash controller. The boot loader
+	 * selects the memory clock, the fastest one: keep it on rate changes.
+	 */
+	SSD20XD_CLK(SSD20XD_CLK_SPI, "clkgen_spi", SSD20XD_SPI_REG, 0, 2, 3,
+		    SSD20XD_SPI_PARENTS, CLK_SET_RATE_NO_REPARENT),
+};
+
+/* Several clocks share one register */
+static DEFINE_SPINLOCK(ssd20xd_clkgen_lock);
+
+static int ssd20xd_clkgen_probe(struct platform_device *pdev)
+{
+	struct clk_hw *div_hws[SSD20XD_NUM_DIVS];
+	struct clk_hw_onecell_data *data;
+	struct device *dev = &pdev->dev;
+	void __iomem *base;
+	unsigned int i, j;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < SSD20XD_NUM_DIVS; i++) {
+		const struct ssd20xd_div *d = &ssd20xd_divs[i];
+
+		div_hws[i] = devm_clk_hw_register_fixed_factor_index(dev, d->name, d->parent,
+								     0, 1, d->div);
+		if (IS_ERR(div_hws[i]))
+			return dev_err_probe(dev, PTR_ERR(div_hws[i]),
+					     "failed to register %s\n", d->name);
+	}
+
+	/* Let the mux drive the SPI clock, as the register layout assumes */
+	writel(readl(base + SSD20XD_SPI_REG) | SSD20XD_SPI_MUX_EN, base + SSD20XD_SPI_REG);
+
+	data = devm_kzalloc_flex(dev, *data, hws, ARRAY_SIZE(ssd20xd_clks));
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
+		mux = devm_kzalloc_obj(dev, *mux);
+		gate = devm_kzalloc_obj(dev, *gate);
+		if (!mux || !gate)
+			return -ENOMEM;
+
+		for (j = 0; j < c->num_parents; j++) {
+			u8 p = c->parents[j];
+
+			if (p == SSD20XD_NONE)
+				pdata[j].index = -1;
+			else if (SSD20XD_IS_DIV(p))
+				pdata[j].hw = div_hws[SSD20XD_IDX(p)];
+			else
+				pdata[j].index = SSD20XD_IDX(p);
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
+							  &gate->hw, &clk_gate_ops, c->flags);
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
+MODULE_DEVICE_TABLE(of, ssd20xd_clkgen_of_match);
+
+static struct platform_driver ssd20xd_clkgen_driver = {
+	.driver = {
+		.name = "ssd20xd-clkgen",
+		.of_match_table = ssd20xd_clkgen_of_match,
+	},
+	.probe = ssd20xd_clkgen_probe,
+};
+module_platform_driver(ssd20xd_clkgen_driver);
+
+MODULE_DESCRIPTION("SigmaStar SSD20xD clock generator driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0


