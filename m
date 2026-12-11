Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B668B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sxqmm0Q4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0YQlt3A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ga9GMe/i/mxKkfJ70b/SlRs7AgZV38CcuUl0H/MLmek=; b=sxqmm0Q4oDbh5H
	WSsLdYCdB//SwmIygkEsmSlugtKQpWtqTs/ewbZwFS1kHSO+d2xHa6tnT+x16Yz1EtiT9PUhO6HSw
	T1ZEygJGkC4tXlHkOycFjD+3Uf6Jm1VTWYbj3xbAac5zKmHcBW4UQa830ax1WLtsnpV+QarnAaslJ
	e8xws9mJZKxt0khFfNucJLRr/Ed2en4AZiPGkhznAErlkE3yxJZ5vtO9NX/toCKezYrINY5JQl26Q
	rzsQtfEFL32p2YZjCreYJUdJOH8jVraexATYNX7q1if/hwa1AceQCGuhoJvYSENei13FIvPLOTsyb
	+YIegDQ8g83Pwd1e7uxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Q0-000000018Pa-1NoA;
	Fri, 11 Dec 2026 15:20:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Pz-000000018P1-0MoK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:20:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7349340AE3;
	Fri, 11 Dec 2026 15:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94ED31F01567;
	Fri, 11 Dec 2026 15:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002418;
	bh=Ga9GMe/i/mxKkfJ70b/SlRs7AgZV38CcuUl0H/MLmek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L0YQlt3AcAZnNNhOP8mucZuh0GuCc7o6xih7EyZh6QzoN2mJHIVfdGZLOpgJ20Gqm
	 ONXwFvuDbbnnhpfCJODMftXA7H1uxe/8FKAPtfwCeI+ULWgkYwHuI2BcaXdEhorhoR
	 L9xqdv125f84433Rz3a15i9cwaTR5fVX3N/v7CtHMMvcRDoKyz+2bXu99pyNyAumhp
	 1oBs8w7qyh+GPdfnN5kET/QWHfYXsdGBZoLYwySMQKd0CBv2M2e1uEsaX9yiioml7m
	 GmWl1omuaOLQJO+stiIbLVYx5k71dOIOlom2fWSmiLsYXyuJGN6neQqbjz6QK7E3m0
	 RKPYeilh0260Q==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: [PATCH net-next v7 2/2] net: stmmac: Add glue layer for Synaptics SL2610 SoC
Date: Fri, 11 Dec 2026 22:59:40 +0800
Message-ID: <20261211145940.9010-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211145940.9010-1-jszhang@kernel.org>
References: <20261211145940.9010-1-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a glue driver for the DesignWare-based GMAC controllers in the
Synaptics SL2610 SoC. Configure the PHY interface mode and the routing
of the shared MDC/MDIO signals through the system controller.

The two MACs have separate MDIO controllers but share one external MDIO
bus. Require an explicit, enabled MDIO child node on the MAC providing
that bus and disable the legacy MDIO auto-probe path. Describe all PHYs
under that child; the other MAC references its PHY through phy-handle
and omits or disables its MDIO child. Either MAC can provide the bus,
including on boards using only one MAC.

Validate the Ethernet interface control offset for every MAC during
probe. This offset also identifies the hardware instance used to select
the MDIO controller, independently of DT aliases. Only the bus provider
programs the shared routing selector, including when its init callback
runs on resume.

Reserve the shared bus with an atomic driver-wide claim because the MACs
probe independently but control the same routing selector. Reject a
second provider with -EINVAL to prevent it from redirecting the bus away
from the first. This rejects the second MAC's probe as an invalid DT
configuration. Release the claim on probe failure or driver removal,
after any registered MDIO bus has been removed

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 175 ++++++++++++++++++
 3 files changed, 190 insertions(+)
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..c3346b686999 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -310,6 +310,20 @@ config DWMAC_SUN55I
 	  stmmac device driver. This driver is used for A523/T527
 	  GMAC200 ethernet controller.
 
+config DWMAC_SYNA
+	tristate "Synaptics SL2610 DWMAC support"
+	depends on OF && HAS_DMA && (ARCH_BERLIN || COMPILE_TEST)
+	select MFD_SYSCON
+	help
+	  Support for the Synaptics SL2610 DesignWare Ethernet MAC glue.
+	  This configures the PHY interface and selects the controller for
+	  the shared external MDIO bus through the system controller. Only
+	  one MAC may have an enabled MDIO child node; the other MAC uses
+	  phy-handle to reference PHYs on that bus.
+
+	  To compile this driver as a module, choose M here. The module
+	  will be called dwmac-syna.
+
 config DWMAC_THEAD
 	tristate "T-HEAD dwmac support"
 	depends on OF && (ARCH_THEAD || COMPILE_TEST)
diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
index b16a456b730e..d132353e9403 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Makefile
+++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
@@ -35,6 +35,7 @@ obj-$(CONFIG_DWMAC_STM32)	+= dwmac-stm32.o
 obj-$(CONFIG_DWMAC_SUNXI)	+= dwmac-sunxi.o
 obj-$(CONFIG_DWMAC_SUN8I)	+= dwmac-sun8i.o
 obj-$(CONFIG_DWMAC_SUN55I)	+= dwmac-sun55i.o
+obj-$(CONFIG_DWMAC_SYNA)	+= dwmac-syna.o
 obj-$(CONFIG_DWMAC_THEAD)	+= dwmac-thead.o
 obj-$(CONFIG_DWMAC_ULTRARISC)	+= dwmac-ultrarisc.o
 obj-$(CONFIG_DWMAC_DWC_QOS_ETH)	+= dwmac-dwc-qos-eth.o
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
new file mode 100644
index 000000000000..07f60e152d44
--- /dev/null
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Synaptics DWMAC platform driver
+ *
+ * Copyright (C) 2026 Synaptics Incorporated
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ *
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/module.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_mdio.h>
+#include <linux/of_net.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#include "stmmac_platform.h"
+
+/* PHY interface selector occupies bits [4:1], but bit 4 is unused. */
+#define CTL_PHY_INTF_SEL	GENMASK(4, 1)
+#define CTL_PHY_INTF_RGMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RGMII)
+#define CTL_PHY_INTF_RMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RMII)
+
+#define SYNA_RGMII0_CTRL	0xa18
+#define SYNA_RGMII1_CTRL	0xa3c
+#define SYNA_TW_PORT_CTRL	0xa04
+#define SYNA_MDIO_MASTER_SEL	BIT(4)
+
+struct syna_dwmac {
+	struct plat_stmmacenet_data *plat;
+	struct regmap *regmap;
+	u32 rgmii_ctl;
+	u32 mdio_sel;
+	struct device *dev;
+};
+
+/* Only one MAC can provide the shared external MDIO bus. */
+static unsigned long syna_mdio_claimed;
+
+static void syna_dwmac_release_mdio(void *data)
+{
+	clear_bit(0, &syna_mdio_claimed);
+}
+
+static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
+{
+	if (!dwmac->plat->mdio_bus_data)
+		return 0;
+
+	if (test_and_set_bit(0, &syna_mdio_claimed))
+		return dev_err_probe(dwmac->dev, -EINVAL,
+				     "Shared MDIO bus already claimed\n");
+
+	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NULL);
+}
+
+static int syna_dwmac_set_phy_intf_sel(void *bsp_priv, u8 phy_intf_sel)
+{
+	struct syna_dwmac *dwmac = bsp_priv;
+	u32 phyif;
+
+	switch (phy_intf_sel) {
+	case PHY_INTF_SEL_RMII:
+		phyif = CTL_PHY_INTF_RMII;
+		break;
+	case PHY_INTF_SEL_RGMII:
+		phyif = CTL_PHY_INTF_RGMII;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
+}
+
+static int syna_dwmac_init(struct device *dev, void *priv)
+{
+	struct syna_dwmac *dwmac = priv;
+
+	/* Only the MAC providing the shared MDIO bus selects its master. */
+	if (!dwmac->plat->mdio_bus_data)
+		return 0;
+
+	return regmap_update_bits(dwmac->regmap, SYNA_TW_PORT_CTRL,
+				  SYNA_MDIO_MASTER_SEL, dwmac->mdio_sel);
+}
+
+static int syna_dwmac_probe(struct platform_device *pdev)
+{
+	struct stmmac_resources stmmac_res;
+	struct plat_stmmacenet_data *plat;
+	struct syna_dwmac *dwmac;
+	int ret;
+
+	ret = stmmac_get_platform_resources(pdev, &stmmac_res);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to get resources\n");
+
+	plat = devm_stmmac_probe_config_dt(pdev, stmmac_res.mac);
+	if (IS_ERR(plat))
+		return dev_err_probe(&pdev->dev, PTR_ERR(plat),
+				     "dt configuration failed\n");
+
+	/* Require an explicit, enabled MDIO child; do not scan a legacy bus. */
+	if (!of_device_is_available(plat->mdio_node)) {
+		if (!plat->phy_node && !of_phy_is_fixed_link(pdev->dev.of_node))
+			return dev_err_probe(&pdev->dev, -EINVAL,
+					     "phy-handle or fixed-link required without an enabled MDIO node\n");
+
+		devm_kfree(&pdev->dev, plat->mdio_bus_data);
+		plat->mdio_bus_data = NULL;
+	}
+
+	dwmac = devm_kzalloc(&pdev->dev, sizeof(*dwmac), GFP_KERNEL);
+	if (!dwmac)
+		return -ENOMEM;
+
+	dwmac->regmap = syscon_regmap_lookup_by_phandle_args(pdev->dev.of_node,
+							     "syna,syscon", 1,
+							     &dwmac->rgmii_ctl);
+	if (IS_ERR(dwmac->regmap))
+		return dev_err_probe(&pdev->dev, PTR_ERR(dwmac->regmap),
+				     "Failed to get syscon regmap\n");
+
+	/* Interface-control offsets identify the hardware MAC, unlike aliases. */
+	switch (dwmac->rgmii_ctl) {
+	case SYNA_RGMII0_CTRL:
+		dwmac->mdio_sel = 0;
+		break;
+	case SYNA_RGMII1_CTRL:
+		dwmac->mdio_sel = SYNA_MDIO_MASTER_SEL;
+		break;
+	default:
+		return dev_err_probe(&pdev->dev, -EINVAL,
+				     "Unknown Ethernet interface register %#x\n",
+				     dwmac->rgmii_ctl);
+	}
+
+	dwmac->dev = &pdev->dev;
+	dwmac->plat = plat;
+	plat->bsp_priv = dwmac;
+	plat->init = syna_dwmac_init;
+	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
+
+	ret = syna_dwmac_claim_mdio(dwmac);
+	if (ret)
+		return ret;
+
+	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
+}
+
+static const struct of_device_id syna_dwmac_match[] = {
+	{ .compatible = "syna,sl2610-dwmac" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, syna_dwmac_match);
+
+static struct platform_driver syna_dwmac_driver = {
+	.probe = syna_dwmac_probe,
+	.driver = {
+		.name = "syna-dwmac",
+		.pm = &stmmac_pltfr_pm_ops,
+		.of_match_table = syna_dwmac_match,
+	},
+};
+module_platform_driver(syna_dwmac_driver);
+
+MODULE_AUTHOR("Jisheng Zhang <jszhang@kernel.org>");
+MODULE_DESCRIPTION("Synaptics DWMAC platform driver");
+MODULE_LICENSE("GPL");
-- 
2.55.0


