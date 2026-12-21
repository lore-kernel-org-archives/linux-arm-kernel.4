Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8958C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FScW95vb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPshavT+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=; b=FScW95vbLyzieN
	OuuL1iPz2TpYRO9Z/AHnz94i+t55lhW1/Yy3sj2O0G2VSgrEjsqvwW0BZoGhV/SJReUN51r3Q8oLU
	jFuchI7mu4K03xCr8Afgg41a/LPkExn8/hQIdoHpV7gXjwB+/EHXm7WX5TxgT2UKqqCbqOM0U228K
	0Wr+rsEqmczHkygcuqWVePlyAvY610H6S+1fiHCrb2+s39ak/HhZ+T3AYSuYysuSUREw8bnIKO1R1
	IIHPVBK06hQg82CTITGekCVGmVgRyfuPq7VH/puf+gMRm73zl9ronUWqa67GQQtOF2sacjTD299Lr
	J9eK+H4WNb3IuJL6foMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIZ-00000009GJQ-1JTn;
	Mon, 21 Dec 2026 21:52:03 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIW-00000009GHL-1TDy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:52:02 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b546061d58so333580c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889919; x=1798494719; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=;
        b=VPshavT+sOpPc9Tz2GbZIumKBhLbut8CziVgL3aSuxZHNTD3kGXicASeWchVSl1KUB
         HHjP1bhr83JPYgXT2/43gr6uY4SgPzPfOj+hQni6G0vt7y8i/VOzn66fVnTy5XOoHda0
         hNmDZo8v1/w4khOwTFT3oxiIcLOOHb1pb7dhOEdbW1rS3+3i5nr1dsTAzLZIldozVzJs
         z1ofdJEF/RZ2sHSQ0vTmyp6udQaOE5hE3plf8943/r1x8bFksd+SFN04+BfhKEZvhYGV
         TxNCBOm3ixv9iN259vbF+oKz5RDVg91SvzkByRJogPKmBKSdbKcc5UJJfUQXQCtpnjcZ
         kLsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889919; x=1798494719;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=;
        b=Q1Q0boEkvRJ18511BOIeBV7z0IypuVAvad7wVifgZ3nAD9cHWD3SFTucSWKHe7boPx
         ZtT4CQQVDPqL//Jz1bz7SQOJhF39kJSD1gqzL4dEjnPL6i8kc3Hz0MGNe6s85EX8wjq7
         YoGkW93fDHOPOxtjTA5KiAIe6MDh9CWstejATl6zra6k/zBPXjGkYI8O9Ekyauuz2uYM
         Y4/byZmPgrLP+djgLy1rpEaRzOrTtNBEltJgq2Fmid8lexuBa7s+sE4meA65W8RxL8Kk
         dUbfUI2bFGvRIKwgKvrxft4WNGlllpZws413WBuPKk9op4RHrEe9dXvt5d+P3xdkO2hZ
         eGug==
X-Gm-Message-State: AB4q+uFSAi+sbEjY6FMxgVxgXKRGuhi7/+zd6ckMMsXPKCM4oLccRzyW
	0S85Remlk2qIYoNmg70/lZFe+4UtOlae+1jFNgttDWlg6V/W5JF1Lzw/
X-Gm-Gg: AZFdTZcE4EK2tHRHM0+D8pjoOjMOzRbNy0YjZIrT1M03nCsjC78QUNFFDcDv//AsXoO
	vJyTmx6kSIQ1ye95YB2blk/OcKANPRf5Yb9vNStdb36nUajjgF5R3DRGPRT/XWLGwoUouFo0/Ho
	dX+5hW6qVIp0lb6f2LlwAH7UZBxohTSfEUw/VYyZ+/CE6mWC0R6GcNHluBDKb9E1b1yjFz6DPTy
	OVrY0d5yK684XNUY1Ww90KPEps4+LZ9QuO//amOoAXKJB4rnxLaLsdeWsOt6Qp2mmiHrvxY1UDE
	2w5rhl10cldn1skwBmhCRaaIrxxgCYUm8I7n2iY9oyYEpYwv7yIgXBTvhzdetyoDzh8K5syo8R2
	rUm9CN7ubygt6T2vK7AUZunZZgmVCIrKcsX8bzUYJ67D5jFSuh9y8KkLlDf9cxJ5f5z1uN6nJKT
	pF+dP/rhhPRnAEDUsk5YyXq3dB7dHtz66IqZQFRV/ZhA25WMSumVjtj6YH/jzkivlNubS7KlDQu
	MFC1LFCT78qSB/NGh4hbkI0fYTeVEVXSUW6LkupslE6aWk2xunvORZ0p+mETRKEgigZfhMGZSjo
	lVXhpxPATS+iB0mTPhv5B80nWTeMkGIe9oZzHH00ru2rTxQ948EQMcJZE217uSNLXdINXKsAIZa
	+yGmp
X-Received: by 2002:a05:701a:cc49:10b0:1c2:a14d:7ebc with SMTP id a92af1059eb24-1c2a14d81ddmr6729977c88.21.1797889919264;
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:58 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:04 +0300
Subject: [PATCH v2 4/6] phy: zte: Add a zx29 USB PHY driver.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9310;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=xLCs9a9D5uwdcg1ugn/hhDjEcFFEt9/KU0o8ruJFRtc=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d6Ux/obINnqndymweHNd3nHnUPnbfyodwk
 PRfoZE3m/6JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLkJxAAknwHgjRuJVe7LLTbqXvAvKuPdBrAlsw
 nKtozpd8S3rhFaPVjYtEPg+8YiQCTK0mW+DCvIJQvVgu9UdDOP6eyOIG0SgoN6gScGTO4LzYgGL
 InqhqwDcvqNi+OHbiMB3Vb9IlhjrCEbrVpKBA/GblO0a9MkE9X1ggeKuFUYw8FeInQbHuZmQkzI
 S0w3d0Jb3kz9LcwECHmP4dykBsSVGIglOv8HXrcR87tMvAjicwWnqQMM5N8wu9aC4f9BsbdV7yU
 UNPQGTVO2IjBIbWC53F3TL2VAWf2QP/vKTXhletQdppkHJeo1WwXASdE6KCCFSlGhX8aXwmlMqK
 3ZcRhxM4oNw5/PQ6Dt6k69w6ibjNwst67o8lyDcydrWyM8Ti5PUG8kvl/eBi8ZOEMzoe1X2m9Hx
 Zmqr6MkWsi0xSm1AW/4b4H2KJJAplUgGK7a7DraMRB34qA8CnRkQZSPgRIoEW6iliG6jJTOYWe6
 Jes0KaXalmCLPKcGPW3wZ6gN0EAmRyK6AsiZ1EzjzHyq6QD0sZnUkRg5rImuO8tY38P8GAzBE5P
 dpjq+wQ65Od3UmohjrmnGjTsGQtkcIN9cDi8tRY7XAe5vjpVsqhHjsSN/3mRuG/KQTNke44sdJ4
 NUmn2D/aNw/3NqGyFBoou4o8fxoEq1H2HSqTbaELTZTyUNII7NAg=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135200_395576_563F4CC8 
X-CRM114-Status: GOOD (  33.25  )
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

This driver's responsibility is the correct reset sequencing of the USB
and HSIC PHYs. Before the ready flag is set in topcrm+0x84, the dwc2
controller mmio space reads zeroes. Waiting for them is therefore
necessary to avoid race conditions on boot.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v1->v2:
- Use platform_device_set_of_node_from_dev (Sashiko)

Possible future features are host mode support and adjusting the USB PHY
to mpll over/underclocking. But both are unlikely to have productive use
on this platform. None of the zx29 boards I have seen so far can provide
power on VBUS.

The PHY driver reuses the topcrm node for the MFD child device because
the PHY subsystem enforces that the device either matches the of_node or
is a parent of the of_node (__of_phy_provider_register). Krzysztof
rejected a PHY child node [0] for the purpose of satisfying the check.

One issue - and that's possibly the reason for the PHY subsystem's
behavior - is that nothing prevents the PHY driver from being unbound
because the DT producer-consumer relationship targets the MFD parent. I
have set suppress_bind_attrs = true, but that feels ugly. Because the
PHY subsystem holds a reference to the module while the PHY is in use,
unloading the driver while USB is in use is prevented and doesn't cause
dangling pointers.

0:
https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
---
 MAINTAINERS                |   1 +
 drivers/phy/Kconfig        |  11 +++
 drivers/phy/Makefile       |   1 +
 drivers/phy/phy-zx29-usb.c | 183 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 196 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ee18efbfd876..5f9bd0a16f4e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4067,6 +4067,7 @@ F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
+F:	drivers/phy/phy-zx29-usb.c
 F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index d3c879ceb82d..7294ef89bf3b 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -159,6 +159,17 @@ config PHY_XGENE
 	help
 	  This option enables support for APM X-Gene SoC multi-purpose PHY.
 
+config PHY_ZTE_ZX29_USB
+	tristate "ZTE zx29 USB phy"
+	depends on MFD_SYSCON && OF && (ARCH_ZTE || COMPILE_TEST)
+	select GENERIC_PHY
+	help
+	  This option enables support for ZTE zx29 USB PHYs. You will need this
+	  if you have a ZTE zx29 board and want to use its external USB
+	  connector for data transfer. This driver is not required purely for
+	  providing power to the board. If M is selected, the module will be
+	  called phy-zx29-usb.
+
 source "drivers/phy/airoha/Kconfig"
 source "drivers/phy/allwinner/Kconfig"
 source "drivers/phy/amlogic/Kconfig"
diff --git a/drivers/phy/Makefile b/drivers/phy/Makefile
index 57f26b1a43f8..1cf5737bbdea 100644
--- a/drivers/phy/Makefile
+++ b/drivers/phy/Makefile
@@ -18,6 +18,7 @@ obj-$(CONFIG_PHY_NXP_TJA1145)		+= phy-nxp-tja1145.o
 obj-$(CONFIG_PHY_PISTACHIO_USB)		+= phy-pistachio-usb.o
 obj-$(CONFIG_PHY_SNPS_EUSB2)		+= phy-snps-eusb2.o
 obj-$(CONFIG_PHY_XGENE)			+= phy-xgene.o
+obj-$(CONFIG_PHY_ZTE_ZX29_USB)		+= phy-zx29-usb.o
 
 obj-$(CONFIG_GENERIC_PHY)		+= airoha/	\
 					   allwinner/	\
diff --git a/drivers/phy/phy-zx29-usb.c b/drivers/phy/phy-zx29-usb.c
new file mode 100644
index 000000000000..788e4796ec7a
--- /dev/null
+++ b/drivers/phy/phy-zx29-usb.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ZTE zx29 USB2 PHY driver
+ *
+ * Copyright (C) 2026 Stefan Dösinger <stefandoesinger@gmail.com>
+ */
+
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+/* This driver controls the PHY reset bits found in zx297520v3-topcrm register 0x80 and waits for
+ * the ready bits in 0x84.
+ *
+ * More USB related controls can be found in zx297520v3-socsys+0x20 and 0x24:
+ *
+ * Bit 0: Limits the PHY to USB 1
+ * Bit 1: Unknown
+ * Bit 2: DWC2 controller endianness
+ * Bit 3: DWC2 DMA endianness
+ * Bits 7:4: PHY clock adjustments. Adjusting these is necessary if mpll is changed from its default
+ *           624 MHz.
+ * Bits 9:8: PHY electrical configuration. Setting them both to 1 allows operating in host mode.
+ *
+ * They are a fairly useless curiosity though. So far no zx297520v3 based device has a working 5v
+ * VBUS supply, so host mode only works when injecting power externally. The clock bits are too
+ * coarse to be of much use. The default value is 2 (0b0010). Setting it to 1 allows lowering mpll
+ * from 624 to about 530 MHz. The next higher setting might be around mpll=718 MHz, but the SoC is
+ * not able to operate stably at that frequency anyway.
+ */
+
+struct phy_zx29_drv_priv;
+
+struct phy_zx29_phy_priv {
+	struct phy_zx29_drv_priv	*drv;
+	struct phy			*phy;
+	u32				resetflag;
+	u32				waitflag;
+};
+
+struct phy_zx29_drv_priv {
+	struct regmap			*regmap;
+	struct phy_zx29_phy_priv	phy[2];
+};
+
+static const struct {
+	const char			*name;
+	u32				resetflag;
+	u32				waitflag;
+} phy_data[] = {
+	{"usb",		0x8, 0x2},
+	{"hsic",	0x1, 0x1},
+};
+
+#define PHY_ADDR_ZX297520V3		0x80
+
+static int phy_zx29_init(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+	int res;
+	u32 val;
+
+	dev_dbg(&phy->dev, "Initializing, reset 0x%x, wait 0x%x\n",
+		phypriv->resetflag, phypriv->waitflag);
+
+	/* If the bootloader used the USB device it sometimes fails to re-initialize without a
+	 * reset.
+	 */
+	res = regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	fsleep(10);
+
+	res = regmap_set_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	/* The wait time is usually in the single digit microsecond range, but it can be
+	 * considerably longer in some situations. The upper ceiling isn't clear though - 50 us is
+	 * not reliably enough, but every time I add timing, the usb wakeup time goes back below 10
+	 * us.
+	 */
+	res = regmap_read_poll_timeout(priv->regmap, PHY_ADDR_ZX297520V3 + 0x4, val,
+				       val & phypriv->waitflag, 10, 500);
+	if (res) {
+		dev_err(&phy->dev, "PHY reset failed: %d\n", res);
+		regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	}
+
+	return res;
+}
+
+static int phy_zx29_exit(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+
+	return regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+}
+
+static const struct phy_ops phy_zx29_ops = {
+	.init		= phy_zx29_init,
+	.exit		= phy_zx29_exit,
+	.owner		= THIS_MODULE,
+};
+
+static struct phy *phy_zx29_xlate(struct device *dev,
+				const struct of_phandle_args *args)
+{
+	struct phy_zx29_drv_priv *priv = dev_get_drvdata(dev);
+
+	if (args->args_count != 1)
+		return ERR_PTR(-EINVAL);
+	if (args->args[0] >= ARRAY_SIZE(priv->phy))
+		return ERR_PTR(-EINVAL);
+
+	return priv->phy[args->args[0]].phy;
+}
+
+static int phy_zx29_probe(struct platform_device *pdev)
+{
+	struct phy_provider *phy_provider;
+	struct device *dev = &pdev->dev;
+	struct phy_zx29_drv_priv *priv;
+	unsigned int i;
+
+	platform_device_set_of_node_from_dev(pdev, dev->parent);
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	platform_set_drvdata(pdev, priv);
+
+	priv->regmap = syscon_node_to_regmap(dev->of_node);
+	if (IS_ERR(priv->regmap)) {
+		return dev_err_probe(dev, PTR_ERR(priv->regmap),
+				     "Failed to get regmap\n");
+	}
+
+	for (i = 0; i < ARRAY_SIZE(phy_data); ++i) {
+		priv->phy[i].drv = priv;
+		priv->phy[i].waitflag = phy_data[i].waitflag;
+		priv->phy[i].resetflag = phy_data[i].resetflag;
+
+		priv->phy[i].phy = devm_phy_create(dev, NULL, &phy_zx29_ops);
+		if (IS_ERR(priv->phy[i].phy))
+			return dev_err_probe(dev, PTR_ERR(priv->phy[i].phy),
+					"failed to create %s PHY\n", phy_data[i].name);
+
+		phy_set_drvdata(priv->phy[i].phy, &priv->phy[i]);
+	}
+
+	phy_provider = devm_of_phy_provider_register(dev, phy_zx29_xlate);
+	return PTR_ERR_OR_ZERO(phy_provider);
+}
+
+static const struct platform_device_id phy_zx29_ids[] = {
+	{
+		.name = "zx297520v3-usb-phy",
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, phy_zx29_ids);
+
+static struct platform_driver phy_zx29_driver = {
+	.probe	= phy_zx29_probe,
+	.driver	= {
+		.name		= "zx297520v3-usb-phy",
+		.suppress_bind_attrs = true,
+	},
+	.id_table = phy_zx29_ids,
+};
+module_platform_driver(phy_zx29_driver);
+
+MODULE_AUTHOR("Stefan Dösinger <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx29 USB2 PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


