Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B5F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nY2INRg1;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1X6i8vmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UAf2G3fCJyPvmtPEDI6ohl+dKSiF21v/3rveQ8kpd6k=; b=nY2INRg1wXmQzc
	2szLFpCF3uauapD8wqPqxUGTOgx+XZoC0W65SCgdg00dqISaEXe1OBME2AxDa2YgvDw+XzprT51zS
	qZlvPh7GndgJUH0C3jbt6sEH49kbd8zveGyss1XRFNj4ItZziiuo16BBvrNsDcq7Wy+oa33pn8CQe
	FAic75p9IK077dYGYamkxCs/iKibRrkt1mcODBc3t8ukIKy+/uvFKYOuiCHqJ9tF2OpAGu+841LVZ
	EZsl5as4tgWzcBIpakqVLCwd3ydq3KMXXp+UxCNEp8oGRRadh4vuXrfU4BA73/6OnLjdoorlQqZss
	xrTDEPHjKMkykinHgGVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPw-00000006ppI-2Aui;
	Sun, 20 Dec 2026 22:30:12 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPt-00000006pnH-0PrQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:30:10 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DD27D4467A;
	Mon, 21 Dec 2026 09:29:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UAf2G3fCJyPvmtPEDI6ohl+dKSiF21v/3rveQ8kpd6k=;
	b=1X6i8vmKv8heNvpqJ5kG2KrTgcSPZ2aHbdWMkVBLasStkC9myWG6Kw1ce+F6TYFrjCD6CE
	U3fornPMKVyxxHcJ1+kWJz8R7MA+5fPNZPMfiGeD4YNo+2h8j7nleGN1JzM1fs3rrEvZEK
	I17i7lQ+bkvQrs4FIcrxMHwKechQXSFopMH89V6RfQOKLspohw5U5GEYNsMFZ3bLnuUOts
	c4/xJtoNJcAXysL3U5/WL0FWmnGXkQj/JzGlAOPckGRNVZi3qUlpglFOOUGl/bVwpIVbHl
	dEI3Y2bD3heKhJsLyCnvibirQTQOhHw2fHIzD5tqyG7Wf5obcUOrMUMByCncpg==
X-GPT-Reason: Legitimate technical/personal mail: this is a Linux
	kernel patch submission ("[PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver")
	with a normal signed-off-by trailer from Alastair D'Silva
	<alastair@d-silva.org>, which matches the personal mailbox domain
	d-silva.org rather than any external marketing sender. There are
	no URLs at all (no link targets to mismatch), no urgency/fear tactics,
	no credential, bank-detail or payment-card request, and no brand
	impersonation or generic promotional copy. Authentication details
	(SPF/DKIM/DMARC results) are not shown in the provided headers,
	but nothing in the subject/body — a niche pmdomain/DT driver
	change discussing AHB and MBUS gate clocks — suggests unsolicited
	marketing or phishing, so the spam probability is very low.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver
Date: Mon, 21 Dec 2026 09:29:36 +1100
Message-ID: <20261220222937.3460442-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220222937.3460442-1-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143009_314325_1FB06E77 
X-CRM114-Status: GOOD (  22.50  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a built-in generic PM domain provider for the Allwinner A733
MSI-Lite MBUS bridges. Each bridge deasserts its AHB and MBUS resets on
probe and enables or disables its AHB and MBUS gate clocks with the
power domain.

The 4 KiB MMIO register region is undocumented and is not accessed by
this driver. This lets downstream peripherals enable shared MBUS bridges
through power-domains without listing bridge clocks directly or marking
them CLK_IS_CRITICAL.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/pmdomain/sunxi/Kconfig           |  12 +++
 drivers/pmdomain/sunxi/Makefile          |   1 +
 drivers/pmdomain/sunxi/sun60i-msi-lite.c | 105 +++++++++++++++++++++++
 3 files changed, 118 insertions(+)
 create mode 100644 drivers/pmdomain/sunxi/sun60i-msi-lite.c

diff --git a/drivers/pmdomain/sunxi/Kconfig b/drivers/pmdomain/sunxi/Kconfig
index 858446594c88..c58429f23848 100644
--- a/drivers/pmdomain/sunxi/Kconfig
+++ b/drivers/pmdomain/sunxi/Kconfig
@@ -31,3 +31,15 @@ config SUN55I_PCK600
 	  Say y to enable the PCK-600 power domain driver. This is required
 	  to enable power to certain peripherals, such as the display and
 	  video engines.
+
+config SUN60I_MSI_LITE
+	bool "Allwinner A733 MSI-Lite MBUS power domain driver"
+	depends on ARCH_SUNXI || COMPILE_TEST
+	depends on PM
+	default ARCH_SUNXI && ARM64
+	select PM_GENERIC_DOMAINS
+	help
+	  Say y to enable the Allwinner A733 MSI-Lite power domain driver.
+	  This driver manages the AHB and MBUS bridge clocks and resets for
+	  peripherals behind the MSI-Lite interconnects, such as USB and
+	  Ethernet.
diff --git a/drivers/pmdomain/sunxi/Makefile b/drivers/pmdomain/sunxi/Makefile
index e344b232fc9f..4b97e4f5930e 100644
--- a/drivers/pmdomain/sunxi/Makefile
+++ b/drivers/pmdomain/sunxi/Makefile
@@ -2,3 +2,4 @@
 obj-$(CONFIG_SUN20I_PPU)		+= sun20i-ppu.o
 obj-$(CONFIG_SUN50I_H6_PRCM_PPU)	+= sun50i-h6-prcm-ppu.o
 obj-$(CONFIG_SUN55I_PCK600)		+= sun55i-pck600.o
+obj-$(CONFIG_SUN60I_MSI_LITE)		+= sun60i-msi-lite.o
diff --git a/drivers/pmdomain/sunxi/sun60i-msi-lite.c b/drivers/pmdomain/sunxi/sun60i-msi-lite.c
new file mode 100644
index 000000000000..23e7ca7a5938
--- /dev/null
+++ b/drivers/pmdomain/sunxi/sun60i-msi-lite.c
@@ -0,0 +1,105 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Allwinner A733 MSI-Lite MBUS bridge power domain driver
+ *
+ * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+#include <linux/mod_devicetable.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/reset.h>
+
+struct sun60i_msi_lite {
+	struct generic_pm_domain genpd;
+	struct clk_bulk_data clks[2];
+};
+
+#define to_sun60i_msi_lite(gpd) \
+	container_of(gpd, struct sun60i_msi_lite, genpd)
+
+static int sun60i_msi_lite_power_on(struct generic_pm_domain *domain)
+{
+	struct sun60i_msi_lite *pd = to_sun60i_msi_lite(domain);
+
+	return clk_bulk_prepare_enable(ARRAY_SIZE(pd->clks), pd->clks);
+}
+
+static int sun60i_msi_lite_power_off(struct generic_pm_domain *domain)
+{
+	struct sun60i_msi_lite *pd = to_sun60i_msi_lite(domain);
+
+	clk_bulk_disable_unprepare(ARRAY_SIZE(pd->clks), pd->clks);
+
+	return 0;
+}
+
+static int sun60i_msi_lite_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sun60i_msi_lite *pd;
+	struct reset_control *rst;
+	int ret;
+
+	pd = devm_kzalloc_obj(dev, *pd);
+	if (!pd)
+		return -ENOMEM;
+
+	pd->clks[0].id = "ahb";
+	pd->clks[1].id = "mbus";
+	ret = devm_clk_bulk_get(dev, ARRAY_SIZE(pd->clks), pd->clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get clocks\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "ahb");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get ahb reset\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "mbus");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get mbus reset\n");
+
+	pd->genpd.name = dev_name(dev);
+	pd->genpd.power_on = sun60i_msi_lite_power_on;
+	pd->genpd.power_off = sun60i_msi_lite_power_off;
+
+	/* Clocks start unprepared; clk_disable_unused() gates unused bridges. */
+	ret = pm_genpd_init(&pd->genpd, NULL, true);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to initialize power domain\n");
+
+	ret = of_genpd_add_provider_simple(dev_of_node(dev), &pd->genpd);
+	if (ret) {
+		pm_genpd_remove(&pd->genpd);
+		return dev_err_probe(dev, ret,
+				     "failed to add power domain provider\n");
+	}
+
+	return 0;
+}
+
+static const struct of_device_id sun60i_msi_lite_of_match[] = {
+	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
+	{}
+};
+
+static struct platform_driver sun60i_msi_lite_driver = {
+	.probe = sun60i_msi_lite_probe,
+	.driver = {
+		.name = "sun60i-msi-lite",
+		.of_match_table = sun60i_msi_lite_of_match,
+		/* Power domains cannot be removed if in use. */
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(sun60i_msi_lite_driver);
-- 
2.53.0


