Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74485606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZpQGnYp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxOtwOgx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=; b=nZpQGnYpZp7ewD
	nUbsvD4eSQ9LbroEqW+GH13gGe67JNvdAA+OBnYVlhoHzdrZllcTel2AbAhRIH+ieHWQmgIYg3qbb
	uqbHxLdliAhQrVu8ePQPaB9o8sFeC5OvVrY8CFRgtefo1UsI3gZZ4VhUggP3MJUoQqcqPpgZpwxN/
	b9ehoBfbqyzuNu2DDGl6eWQ3nT+PB/x5BjxoqMB6yGzGSUEIsD/6vDlH+4izXT2maV5XexiBSZL8Z
	xHNE4LmLPi9Mp64vzBop5VOk63SLUtr8ircw03r6z0oUCQP3vm3XA8xeniBTwWBbacseyTBxhAVM0
	o5RvXAq0xq8+nTeTIqRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPx-00000006t7l-2IH1;
	Mon, 07 Dec 2026 18:26:29 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPl-00000006stZ-0Vua
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:21 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso31006385e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667975; x=1797272775; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=MxOtwOgxxivHa3Pvnyk9OwGmtegzc8ILh9ojzS11MAHHwK0ydjs2P4gBNbjyv2eBPl
         fLKaoao4hgA+nIZXQ2pdoaDG6tO2ERcil1JwSK9gHVxrjOXLoDGDqGHK4KqCWrKV8RQI
         2IMmsfZZE6UWpBE0xaabn+jgY+yWQROrKTG70TVPH9d0HmHEVBZNg/kBcgfk9TuJL+WM
         wqasYw1bnOb/8CwqRVXF0WMzrlWuNJYQKDz/S32zLb89/xDsUifz1DBi99HCWpDwm9+d
         03+kJj5mKmbGyUZHFaoylMngroRMIB9mOQHJoRPjTWu9//qQBdhEL6z6YaVEQ2BDc9u/
         v/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667975; x=1797272775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=usoKo+Z0NKzHkK1VQoxIL8PleBHlySimziMK3fymsAbwX6c//bkA5yhMGg7D6IvGZi
         BrxkUCRxa3fUXekYNIFd+pygRteDTg14gagd2sepNXXSqEHjBYplHMlGPsLcGYcfb2Rb
         pc0KMv4CbS8NEJ0/1/PxGcec0ASECm/nuWH/yOug5g2NxUuFu0r+jyvAsFR3DfWwC6EO
         o3LC5iFXJc5gxoQWKU29/H/hzgNvIJad+hza1tEIenyDP6JZeVumnB4GoD51JNX+12lT
         ZyhjA9LUjmT716LSjjEcw20UPaSkfulfAwO0p8ZvAHhKzxGJLUTuoGAw9tDoJwCm/lBM
         wY0g==
X-Forwarded-Encrypted: i=1; AL+hErHRboq+JqraeWAsXbqsB73kre1ppPXB2iBibxz/9KbV0JMyYvqSQokwS5858DJ+dqaEnAFZYgU30yV/aQUb3t30@lists.infradead.org
X-Gm-Message-State: APuU4Z9tX+Bb1tHlxwYrZSUhOuVVwSbw94KaETyZZzOvi85JD+mJdJXD
	uXXsfeel/qLQWO8nT3wz/+FjgiVakGkL+qVjSg4mJ7fDmZQmj75pOlbZ
X-Gm-Gg: AZFdTZdcVMWo8S5Ul+JkwdH1Zm3y/y3xfQfSB2dBiwWh89FJ/tN4pRoiJhfagDFHfGc
	9MFs0O0gcQyuDri0PO3HQ4wz7q33Tk8TbX0wQgTsRSZuGYS7Cz4Ky+FgXqC9OLvIGchLyFX0M3W
	/r4CaXG81cGuUy6cGNLZPmmODa8X7Jrrygml2KhX6ifBxTDyjtGoWzyvi9wj3qmTO1bGBBYzpzJ
	rW9IyDrxV3uiuQEgbPigNfpPyc0hc2QHbeu6lmra5rROh9d0lTex78qxm5N31C5uOE72IeeyOG/
	SYu7eRnpALyq8nzfMLApd4WMtsz5nnqDjl3ZtP6XTT3qWhWRMcOHrGtuqddkrNCcPti32AF4DX2
	tE6WEDs/k3kaTUDiuRR23rSO57ujeAmfQKlCIuYHC5bSqQR23ECcqdjGfNxG4T735nRLKOJs7Le
	qdNyYzWoyxb4gFe5tq5d0YO/wgQX8zQgrT5LHod2+J+GhWqvIPWTZchzoIm4G2nTYTBs2BVJLwV
	GxEcqnYK6kmh8ObMhB7EsDBQRSGCS16UaMtVrlIUooh4UvOYhYSw73P4vAXXjCuQmAeZyM90OAy
	M7XtZc4nqWQtrsqbJF7PG/SO3rQulN70NLO6nGCyN3/pbPxjvAnFGnyzAVVldcrxqSZudyvlPbR
	EbiZ6CViG3faxnOrLDN9xSGaC/qgczob6Vf+eroYN8xhNHurJye9WOdWAmB/9CUEg+ybf6/kOrY
	/+
X-Received: by 2002:a05:600c:541:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc0450d9a2mr29321745e9.13.1796667975160;
        Mon, 07 Dec 2026 10:26:15 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:14 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 09/13] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Mon,  7 Dec 2026 19:25:52 +0100
Message-ID: <91a222193ae0d46381db7007a0513c50835eec8f.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102617_277525_1023CF35 
X-CRM114-Status: GOOD (  19.06  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

Use the SoC-specific carrier includes on the four existing boards.
Move the UART5 and SNVS pin definitions out of the shared carrier
files and add the I2C1 GPIO recovery and touchscreen description.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Limit this patch to the shared Concerto wiring and the conversion
   of the four existing board DTS files. Move the SoC-specific
   Concerto wrappers to patches 6-8 and the Symphony descriptions
   to the patches that add the Symphony boards.

v4->v5:
 - Extend imx6ul-var-som-concerto-common.dtsi instead of replacing it,
   and switch the four existing Concerto boards to SoC-specific wrappers
   in the same patch as the UART5 and SNVS pin-group moves.
 - Move I2C1 pinctrl into the Concerto common file and add GPIO bus
   recovery and the external touchscreen there.
 - Reuse imx6ul-var-som-lvds-panel.dtsi, moving the panel node and its
   unchanged timings into it. Keep the existing display graph and add
   a DART wrapper for the PWM1 backlight. Omit display files on ULZ.
 - Describe Symphony's FEC1 MDIO bus in its carrier file, independently
   of the Concerto Ethernet option files.

v2->v3:
 - Put the Symphony Type-C interrupt pinctrl under the correct IOMUX
   controller for each SoC variant.
 - Specify falling-edge triggers for the Type-C controller and
   touchscreens, and disable the actual i.MX6ULZ Concerto backlight.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ---
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 44 +++++++++++++------
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  6 +--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +--
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  6 +--
 7 files changed, 42 insertions(+), 36 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 0a1a23bca0c7..d2a9877344ce 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -69,13 +69,6 @@ &i2c2 {
 };
 
 &iomuxc {
-	pinctrl_i2c1: i2c1grp {
-		fsl,pins = <
-			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
-			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
-		>;
-	};
-
 	pinctrl_i2c2: i2c2-grp {
 		fsl,pins = <
 			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 80824f84d6ae..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -54,10 +55,27 @@ &can1 {
 
 &i2c1 {
 	clock-frequency = <100000>;
-	pinctrl-names = "default";
+	pinctrl-names = "default", "gpio";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	pinctrl-1 = <&pinctrl_i2c1_gpio>;
+	scl-gpios = <&gpio4 18 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio4 17 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
 	status = "okay";
 
+	touchscreen@38 {
+		compatible = "edt,edt-ft5406";
+		reg = <0x38>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_ft5x06_ts_gpio>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <9 IRQ_TYPE_EDGE_FALLING>;
+		touchscreen-size-x = <800>;
+		touchscreen-size-y = <480>;
+		touchscreen-inverted-x;
+		touchscreen-inverted-y;
+		wakeup-source;
+	};
+
 	rtc@68 {
 		/*
 		 * To actually use this interrupt
@@ -86,15 +104,23 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
-	pinctrl_gpio_leds: gpio-ledsgrp {
+	pinctrl_i2c1: i2c1grp {
 		fsl,pins = <
-			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
 		>;
 	};
 
@@ -156,14 +182,6 @@ &uart1 {
 	status = "okay";
 };
 
-/* ttymxc4 UART */
-&uart5 {
-	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_uart5>;
-	uart-has-rtscts;
-	status = "okay";
-};
-
 &usbotg1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_usb_otg1_id>;
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index bd39138b67dd..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 82920ebd812b..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..f0ed71798617 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -64,12 +65,6 @@ MX6UL_PAD_ENET2_TX_CLK__ENET2_REF_CLK2	0x4001b031
 		>;
 	};
 
-	pinctrl_enet2_gpio: enet2-gpiogrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0 /* fec2 reset */
-		>;
-	};
-
 	pinctrl_enet2_mdio: enet2-mdiogrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO06__ENET2_MDIO	0x1b0b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 2a3c75ce8dfa..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 3a527e7de682..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3


