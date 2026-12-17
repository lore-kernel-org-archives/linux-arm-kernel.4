Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D870D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUj/zlRx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiG9vhv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=; b=bUj/zlRxOA4VGg
	VYeVmxesclTGk0K3mXyGun/zm+2/cYw3Eo8Kd8THdjkEXeYZZhRKR+T4A/FD/+FbqxcXOZZWmau79
	vQKSxwXhPbbAJaKb/wyidydOhsJ86n2BzFMWVXlK04LnLtDuY2ReJAerDPain103CRZWd2LWIh3aL
	m3WI8G0q+7i7MhSB9HkYaj7z3bf8qNdXx6MeGJV1ehKTc5mi6ABXU4Z89NKYYX8zGj4sYgK6vN/Di
	qiOHjgLHSf72B8B97R6xrTX0zH5LGE+kkKeq5xCbTV3KVg0ODMfGMiCCHLhWzdqsc7oNA+UkbGJl9
	33qZCugeU2y/Fk0tqmzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxX-0000000Gm82-1UUZ;
	Thu, 17 Dec 2026 12:51:47 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAx5-0000000Glmx-0qys
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:21 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-498f5fa5103so393919f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511877; x=1798116677; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=fiG9vhv0JintH2pMvzSCqskvG2b/UIWSq+sJgxWekdcnmwKFtLTW4l2WyvZS0dRxfV
         Q4zeLJQ3cupVvnSes/PwjpQhOjUYsPLQ3Uoipb8xYpULRjhdJNp32oAkP0eZuxdB7NrC
         iM1cEFTcuyMPpmkHJPl1tOijUW9Ask2+FoLsNrsJIRjB3c0F8LQI5Z/3T5uP9aQB2E/u
         gKAVl4frehxFyh3UAtinwUaqNsZ+ElaIFQvyldSgi1juak8rV865+O8L19sQ0zSAWI+U
         yuoZgKNZP+8Yqp/pyC7udUcISVMfPQdVYpsLSCbzaUEoW83SQEOAftCr6DYkuDXXyDHj
         D9gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511877; x=1798116677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=YsnX6TtpVBPfURKRpJyVHjirQqqNwir8JG9XTBYjxtWhN+q+O1I+DohEJ/l8hxs73O
         Eha+tCfAcNbaDRph5V5J3f+G4mJEUtvsGpj2/SLYejQvyLsztfCCFIIuhWmByDWXEMpE
         IAD2r38mYbqaRysicSzNTxDDsgcfF4TZnWIFPRhmPm1nmK13CKoz1GBmpp9MANvj+6O8
         LX1O68aMxH2OzxF3LgKs4LbN2zeLNEQD4J1jdLXx4yzCHOguEZPXMwDV58eLj/zYBAiV
         94CyL1snvF0IoWait0CJGNJdEJbakFgNCfK0U3nP77RstmyVDzS/j973n4yIdW8pm8Sq
         NDtA==
X-Forwarded-Encrypted: i=1; AL+hErE1i275qAeBnkjszWBz3DU2SQVweQefGvACmAk+Amv52tdFt0CDUTxaIVj9G00uF0kBaNOLEIsA1wzaCKpFuKmz@lists.infradead.org
X-Gm-Message-State: AB4q+uEo/F1sI/MraZq7B0TBoTWAY7z0YV0isYqIXSPMysXGtVjRG3O/
	y7FA1LPiQCpfO0a3JbyPr7Bl5Tee+PtmemjPee7QbOE6PPmM9YFuW6Pr
X-Gm-Gg: AZFdTZfkKQPbr4oIfIXm+GQWBC2RC3SvoHT+kNqyKaHx9OMxmdoIBcwthIHdA6OZu/k
	Rbr1Tvs1enE2AZyjH6A/6DHfYR+6ZLPEHg4PhuUTYqYxBuEMESxUVyNfBN1DAyD6pENsLaLuS5X
	OqG3F2efFKd9dRsPm8HHrQ+ekkfmwQy5DASH9sG1L0LjNkyKTQaCKB/EQVGgMdjvEe0NYEW7+cC
	hp4zrH1EjdaY56Y0DaLwA6wJnwvJe1Q9qF05EOXKky2iBHsP2kZitCCOhzEWIhjksSY267WDUtb
	g8odEfRd7y1KhbWukZVtLxz9stUE4LEsinN//ZNnmrW8W72SSa8T0ZF4+bLjj2bc5i/iSlZUHr1
	urcdApFXvfyopey11nzBVJLouKfFwH30JAFjqeUShDe7LTccbXZ6f/f+Et7Ir0ukxOXIKEiCMXI
	NCJf8RSmsfRnZapQdfYMeH9q1TmjDgfrv/Tu6vmLabdk6r27mERUQe2i3IpxGI2N9K+7x7LEsM1
	j7+Z1WXpkolpxzh2mwHPhIIkKzV5R3lG7GJDAjhEXafROD7NTSD6X0ynEmDaCakIPHX3Lf00ze3
	+WuRIkHQUgvKwnDe6OZDzKxNXfqbWbzlkA78gqeqbQlZzVO2B/IWiRucxGC9MWZlEpM5/sNxbz1
	VdBqHGV5ooAxWVHGDiY+lyklSfUyNOeTNjOtzdJFGdkF5qNI1kmjvXn7E+d/MKU3ggS6RQFm4rK
	vykLmFswLjexE=
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr990113f8f.23.1797511877068;
        Thu, 17 Dec 2026 04:51:17 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:16 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 15/19] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Thu, 17 Dec 2026 13:50:11 +0100
Message-ID: <9342660d999301b27c8c36c4cb9c44c2b39c2892.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045119_302259_9DF091F4 
X-CRM114-Status: GOOD (  16.41  )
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

Add GPIO bus recovery on I2C1 and describe the touchscreen on
the Concerto carrier. Move UART5 into the i.MX6UL and i.MX6ULL
carrier files so the common file can also be used on i.MX6ULZ,
which lacks UART5.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Move the SNVS pin changes and the switch to SoC-specific carrier
   files to the earlier fix. Keep the UART5, I2C and touchscreen
   changes here.

v5->v6:
 - Move the SoC-specific carrier files to the module patches.

v4->v5:
 - Reuse the existing Concerto common file and add I2C1 bus recovery
   and the external touchscreen.

v2->v3:
 - Use a falling-edge interrupt for the touchscreen.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ----
 .../imx/imx6ul-var-som-concerto-board.dtsi    | 14 +++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 41 +++++++++++++++----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  4 +-
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 14 +++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  4 +-
 8 files changed, 68 insertions(+), 24 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 48660fa34647..91c376d983d0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -64,13 +64,6 @@ &i2c2 {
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
index b9d9acaca247..b44093b393c0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 5abb620801ee..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -55,10 +55,27 @@ &can1 {
 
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
@@ -93,6 +110,20 @@ MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
+	pinctrl_i2c1: i2c1grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
+		>;
+	};
+
 	pinctrl_rtc: rtcgrp {
 		fsl,pins = <
 			MX6UL_PAD_JTAG_MOD__GPIO1_IO10		0x1b0b0 /* RTC alarm IRQ */
@@ -151,14 +182,6 @@ &uart1 {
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
index caac6c58e2ad..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 98cd3895b20c..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
index 609670c03a63..38845763ebd1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 22a3232074ef..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 82d4c5f1f213..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3


