Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4CF606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKFn7nE1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=; b=BKFn7nE1qiR/lv
	w8HF0AZm5s6oy659WQJyXrHV2t77FbYjWbCPB8RXCZeV35BwzKjuunef+NOa2/GAJtSiExp2FqpzC
	siPKOM4FCHtUcpfwS4iJNYSV7hOyz+i6TuF/QHNqEgjo3Ny43B1+UN6uiW2LYzouJXy7y0qe7WY42
	5x8y906JcDnfpMo+UrS07j1KFockyYf0Q3T/lYv9hh8inh8EuBWMRbPm+oD65ujAAVdyZAtPff0Qz
	m0Ciw800pgqQ7R+NgSKWUAZ8BvjJogwX0j1dk1/8U8Jalso6qH2+wWcAzP4xpgvGsmj0SmxdABPMn
	yPCAkTe0i+1B9qUN2RtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRs-00000004Vvf-1nnv;
	Sun, 13 Dec 2026 10:04:56 +0000
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRV-00000004VG7-2tRO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:35 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1767866f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156272; x=1797761072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
        b=q8zPQ7wI7Tnc8LVBYtba0C2SrXQK7Sson2syazUoUTtWWsnRLFT8sY/fEUhgpAIV7f
         zYau+bsaUcX/cE/eQrDTYAvz1jOmeO/2R6kquQGngpLMTIDIYE+GuJFwZJu0QQvA7Lbp
         vMOJbzY54Dan4wZ3/x0Ca51O+UNRh6k51xQb1Xher7mbTdMA0wbaAee+N1CavkywbGgl
         CKJsJlg/GyZ1FCoSRAJ84vEhFjg6xk9onRlrHT7GELVekeWmc7LJJDz82qWiE+MmaXxL
         usBO2e/7aNnTof2yQHYEvKbySzVrkEPPLK6DEVcVaSlKvSkk2tDoVBiQKW5qtiR6w8Ca
         4qsA==
X-Forwarded-Encrypted: i=1; AL+hErGGKcviNScMaOV+nZCCBSInhHAdYBSFmMqcoW4BvQZjpmFy0+Pbj4eaR8N+NYqw5szdAEpYUiLBc6doVr4zrZfZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+VvmKZXDI0Z04CtYDY9NVViXqJAwhqh5pxq8UJQx8c22YVYxK9
	3F8lKZGFczUxhZi2ev1u2VG0joI98TrnCwJS93UvhMXW0Vdjve8n6Sl0
X-Gm-Gg: AZFdTZf33s6gK2/jZ6w7NBQhcwdNryESvXlllvjItiL4SSodxRkBblDe5HZ3ZqUak6X
	vVUcM9xNT7KCOVetYDTgRu0uSrnvFx557ggOjJO2cLGcDm2wfArriU8X6eMnv/Jns01rIKe5via
	u3Bl3XYFBy4gMO16tbswLppuC2lnyXJmFpRprdY66I1Fncw+1o2HPNIHKYcl1ZjYtILggZ3IJwC
	7zrFoI6z/1bK/xXbZaNQJqbBBmWTFVbJ2Oa77eKtLA1wRPL5bAbLxRWB9z1fDrKaFOCZ7RJ1+uM
	B40P07gQ2o0qFpo3KcjFbAVVXcsm7Lnk9RpsptFG3AdK8jA37Gwe7HqI+GE39J/JZUDwRf31UkJ
	Ew7wpKPjK+rA812B/XoAhkSDb7WQ7B1Noc8dRACmkwcNB1gIq0JsnXXQtgE3h70mIuix/cN71tb
	0+N5Dvj1tBcFHiWPObgJI6zcoaciFucPbhp1flX+MELYM0gzYDqZwSa3uOemMihU51JaUACZemK
	lAFTeyaR0KLKFcZ/29vv6dlliqVB+XBfpmokPxOVlT5NBvb4/hMMMCrVV1Q7jAT0joL2RGzwAe7
	QpXVY8Jlhv4jYSXUhkc8OvQ15/BmFQaFnCAFCeJhROAWRQLVEaYprcd/FKvofpEYfwLVSZ0Ftk4
	wRFGnokhizJkaH76ZB6jxUi40Ftguwv94rVNU7TFqFm7FhA==
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc368b7d77mr58768865e9.26.1797156271821;
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Date: Sun, 13 Dec 2026 10:04:05 +0000
Message-ID: <20261213100421.907799-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020433_821239_3B09C1E2 
X-CRM114-Status: GOOD (  24.11  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
data, and there is no driver for it. The PHY registers sit in the
analog control block, next to the HDMI PLL registers.

Add a PHY driver that switches the transmitter on and off. The register
values are the ones the Amlogic vendor U-Boot uses for TMDS output up
to 165 MHz.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/Kconfig                |  14 +++
 drivers/phy/amlogic/Makefile               |   1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e..a5bb4485d69c 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
 	  Meson8b and Meson8m2 SoCs.
 	  If unsure, say N.
 
+config PHY_MESON_T7_HDMI_TX
+	tristate "Amlogic T7 HDMI TX PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on OF
+	select GENERIC_PHY
+	select REGMAP_MMIO
+	help
+	  Enable this to support the HDMI TX PHY found in the Amlogic T7
+	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
+	  T7 display driver needs it to send a picture.
+	  To compile this driver as a module, choose M here: the module
+	  will be called phy-meson-t7-hdmi-tx.
+	  If unsure, say N.
+
 config PHY_MESON8B_USB2
 	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
 	default ARCH_MESON
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03..cade5cb44005 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
+obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+= phy-meson-t7-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
new file mode 100644
index 000000000000..687823adb97e
--- /dev/null
+++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#define T7_HDMI_PHY_CTRL0		0x00
+#define T7_HDMI_PHY_CTRL0_ON		0x33eb4252
+
+#define T7_HDMI_PHY_CTRL1		0x04
+#define T7_HDMI_PHY_CTRL1_CFG		GENMASK(31, 16)
+#define T7_HDMI_PHY_CTRL1_CFG_ON	(0x0390 << 16)
+#define T7_HDMI_PHY_CTRL1_ENABLE	GENMASK(3, 1)
+#define T7_HDMI_PHY_CTRL1_SOFT_RESET	BIT(0)
+
+#define T7_HDMI_PHY_CTRL3		0x0c
+#define T7_HDMI_PHY_CTRL3_ON		0x2ab0ff3b
+
+#define T7_HDMI_PHY_CTRL5		0x14
+#define T7_HDMI_PHY_CTRL5_ON		0x3
+
+#define T7_HDMI_PHY_RESET_CYCLES	2
+
+struct phy_meson_t7_hdmi_tx {
+	struct regmap *regmap;
+};
+
+static int phy_meson_t7_hdmi_tx_power_on(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+	unsigned int i;
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1, T7_HDMI_PHY_CTRL1_CFG_ON);
+
+	for (i = 0; i < T7_HDMI_PHY_RESET_CYCLES; i++) {
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE |
+			     T7_HDMI_PHY_CTRL1_SOFT_RESET);
+		usleep_range(2000, 2500);
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE);
+		usleep_range(2000, 2500);
+	}
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, T7_HDMI_PHY_CTRL5_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, T7_HDMI_PHY_CTRL0_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, T7_HDMI_PHY_CTRL3_ON);
+
+	return 0;
+}
+
+static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
+
+	return 0;
+}
+
+static const struct phy_ops phy_meson_t7_hdmi_tx_ops = {
+	.power_on	= phy_meson_t7_hdmi_tx_power_on,
+	.power_off	= phy_meson_t7_hdmi_tx_power_off,
+	.owner		= THIS_MODULE,
+};
+
+static const struct regmap_config phy_meson_t7_hdmi_tx_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = T7_HDMI_PHY_CTRL5,
+};
+
+static int phy_meson_t7_hdmi_tx_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct phy_meson_t7_hdmi_tx *priv;
+	struct phy_provider *provider;
+	void __iomem *base;
+	struct phy *phy;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->regmap = devm_regmap_init_mmio(dev, base,
+					     &phy_meson_t7_hdmi_tx_regmap_config);
+	if (IS_ERR(priv->regmap))
+		return PTR_ERR(priv->regmap);
+
+	phy = devm_phy_create(dev, dev->of_node, &phy_meson_t7_hdmi_tx_ops);
+	if (IS_ERR(phy))
+		return dev_err_probe(dev, PTR_ERR(phy), "failed to create PHY\n");
+
+	phy_set_drvdata(phy, priv);
+
+	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
+
+	return PTR_ERR_OR_ZERO(provider);
+}
+
+static const struct of_device_id phy_meson_t7_hdmi_tx_of_match[] = {
+	{ .compatible = "amlogic,t7-hdmi-tx-phy" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, phy_meson_t7_hdmi_tx_of_match);
+
+static struct platform_driver phy_meson_t7_hdmi_tx_driver = {
+	.probe	= phy_meson_t7_hdmi_tx_probe,
+	.driver	= {
+		.name		= "phy-meson-t7-hdmi-tx",
+		.of_match_table	= phy_meson_t7_hdmi_tx_of_match,
+	},
+};
+module_platform_driver(phy_meson_t7_hdmi_tx_driver);
+
+MODULE_AUTHOR("Lucas Tanure <tanure@linux.com>");
+MODULE_DESCRIPTION("Amlogic T7 HDMI TX PHY driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1


