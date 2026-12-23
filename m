Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7560606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EtLnKdzX;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=t9V+HLUD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tZih03h01jQ3Ls+eiz9rXWXzlEu3/khSRfItK8S4u5c=; b=EtLnKdzX3XwfM/
	lNIIvfaplpspEUcRPP5eIFsq8xD4WR7QiOKjr0jjdOtHngGhZUDYfEB+bTZAG1C/QBI1RC8f/ymnq
	RSPhxLjdUPTAmkfAeWZGvKcrw//bakaDtKOomD7H+qzgByELP2Si3H55rTUokfM/OX/0F76bNpnQM
	OpjNEFaDlw/s1BNTEEDaI700D0qq2L/B+3hzo8jMvmRI5JWIJu7SsB6073GmUBFBH/HWBHBfWLBjr
	vc1uPPV47s9IKa1hlbxHFlGDmpiGQmjFYeShqKKSa8sZfPKdL+Gd9L810NKF88Le8TrgO75obXaaJ
	+YVmiQ24g1V7kHX1KA8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPSs-0000000Dqeo-1gex;
	Wed, 23 Dec 2026 16:45:22 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPSO-0000000DqQz-1dGa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:44:54 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 9504B20760;
	Wed, 23 Dec 2026 17:44:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798044290;
	bh=tZih03h01jQ3Ls+eiz9rXWXzlEu3/khSRfItK8S4u5c=; h=From:To:Subject;
	b=t9V+HLUD/EvytfEvBIDPWoKZzmD0pj92jVRxIGNKNos+gEWQcG4V4BAv5u8+2a7ug
	 RP5MLmAtDDQbxG6nSG/+VX78XnAhS4JRyuBjGOe1cw5pghTF8wcRzpfDqZSFgufHFp
	 ISySCn9lxjYSSOc8cGxsaj7ubHk5yiAxGAfcest6BtG7LoMDhDaM9fk1mdUX7XymZF
	 K3XY9UKXHDttQj7CcXngS/gHjI4AFO11huizh6+P8Nu5aDlBOb95Q0L60SpY/IkCa0
	 BBEGqiJDQdY1/SiyaKtSvZNqox5OADePntFkyY/uJWkJv4nKOmMNwfMyJLElnaaAEq
	 1TzkjWeGOdsiA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bsp@toradex.com
Subject: [PATCH v3 4/4] ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Display 10" LVDS
Date: Wed, 23 Dec 2026 17:44:35 +0100
Message-ID: <20261223164437.382072-5-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223164437.382072-1-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_084452_743072_B2D3F9CD 
X-CRM114-Status: GOOD (  18.07  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
the touch input is provided by an Atmel MaxTouch capacitive touch
controller.

The LVDS transmitter, panel, backlight and LCDIF description is shared
with the Colibri iMX7 overlay, only the LVDS transmitter control GPIOs
and the Atmel MaxTouch controller wiring are SoC specific.

The overlay is also combined with the Iris v2 carrier board device tree
to provide a ready-to-use DTB.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v3:
 - add the tdx vendor prefix and the -v1 display version to the file
   names, as for the other Toradex display overlays
 - add the display datasheet link
 - update the GPIO comments to match the Iris datasheet
 - add Acked-by from Luca
v2: new patch
---
 arch/arm/boot/dts/nxp/imx/Makefile            |  6 +++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso | 50 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 4f2a1e061f4a..e6be3c6daa6d 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -525,6 +525,10 @@ dtb-$(CONFIG_SOC_IMX6SX) += \
 	imx6sx-udoo-neo-extended.dtb \
 	imx6sx-udoo-neo-full.dtb
 
+imx6ull-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
+	imx6ull-colibri-emmc-iris-v2.dtb \
+	imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
+
 imx6ull-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx6ull-colibri-emmc-aster.dtb \
 	imx6ull-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtbo
@@ -592,8 +596,10 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-colibri-emmc-eval-v3-tdx-panel-res-touch-7inch-parallel.dtb \
 	imx6ull-colibri-emmc-eval-v3-vga.dtb \
 	imx6ull-colibri-emmc-iris.dtb \
+	imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo \
 	imx6ull-colibri-emmc-iris-vga.dtb \
 	imx6ull-colibri-emmc-iris-v2.dtb \
+	imx6ull-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1.dtb \
 	imx6ull-colibri-emmc-iris-v2-tdx-panel-cap-touch-7inch-parallel.dtb \
 	imx6ull-colibri-emmc-iris-v2-vga.dtb \
 	imx6ull-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtbo \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso b/arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
new file mode 100644
index 000000000000..5b7657313e00
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 10.1" LVDS
+ *
+ * Toradex Capacitive Touch Display 10.1" on Iris v2 carrier board X7 / X5
+ * connectors through on-carrier LVDS transmitter
+ *
+ * https://docs.toradex.com/105952-10-1-inch-lvds-capacitive-touch-display-1280x800-datasheet.pdf
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-lvds
+ * https://developer.toradex.com/hardware/colibri-som-family/carrier-boards/iris-carrier-board/
+ * https://www.toradex.com/products/carrier-board/iris-carrier-board
+ * https://docs.toradex.com/108421-colibri_arm_iris_carrier_board_datasheet.pdf
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+#include "imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi"
+
+&atmel_mxt_ts {
+	pinctrl-0 = <&pinctrl_atmel_conn &pinctrl_atmel_snvs_conn>;
+	/* SODIMM 107 / TOUCH_INT# */
+	interrupt-parent = <&gpio5>;
+	interrupts = <4 IRQ_TYPE_EDGE_FALLING>;
+	/* SODIMM 106 / TOUCH_RST# */
+	reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
+
+	status = "okay";
+};
+
+/*
+ * The LVDS transmitter control pins are muxed as GPIO by the pinctrl_gpio1,
+ * pinctrl_gpio7 and pinctrl_snvs_gpio1 groups of the module device tree.
+ */
+&lvds_encoder {
+	/* SODIMM 63 / 6B/8B */
+	b6b8-gpios = <&gpio2 1 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 95 / MAP */
+	map-gpios = <&gpio5 3 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 55 / MODE */
+	mode-gpios = <&gpio2 0 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 99 / /PWRDN */
+	powerdown-gpios = <&gpio1 14 GPIO_ACTIVE_LOW>;
+};
-- 
2.47.3


