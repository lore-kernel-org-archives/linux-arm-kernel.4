Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5D3606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09CvU6j/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vfb42/C0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=; b=09CvU6j/+Y3yur
	+EKnYGuvWyGyQ21BgM7uVhZHjFgocDLtvQz7U/V9HEsHCzcNXEQxvjbVnnxKf4cpf04RKF9Thql//
	5BJfSaygLn602doiH4M/YIGxOJBOUSM91V++yprkYQWlF3D3upjwO+n7THOGxuqV1tulH4Cbm1RVN
	RkYlbruz4wi9F+oc8006I8OM5S3JgpkWFymkYJ72HUyklHOx3oM+jitQ7WpF5JwslWr/h1HGn/lMk
	ipqkzDyf2b9Qfg13WrOLFYpq8Gg4K2rYhzWb+sFBjrnmRokX4WSloSSmtkkPtGX44EmbMbC3oDpT5
	f0iZaNtCJfxAC4LH6HbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiz-0000000CTGN-0567;
	Wed, 09 Dec 2026 15:36:57 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiu-0000000CTCA-2ZQN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:55 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so741161f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830609; x=1797435409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=;
        b=Vfb42/C0RFBKig6B79c/C9X7n75fcTduFiecljgw086m3iLXw7CeSPl7pLcPW/BZOQ
         TEC0nzTz6Ba3pU05v34yTH8pKIbCtKLwIYqCeVM4NT8acSdTy5+/CvdziVrKv3H8Uj48
         4ovX3jxt00MouySvVNF5CChJ0+oRJgJHnokF6hi6soSZnuHmVWOYYhioNPNiKhyVcSev
         ZrIllHYYkkBii775dmOjIWhEqkpv8NodrRNpz/pQp8P3y7eVB2p4iwUYCoL4BM6+CiMK
         /TdNjmgesl02g4w/dPwR9jwgrmAkZ0DAPHzeFkJPAumGslOvkChzpqr338pa+H+EUoBZ
         HEMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830609; x=1797435409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=;
        b=kYj0GmM+hhPDGkPpP8sm/yDlA29vDVGM+GufQbSQoJVMHKnQgeSNzH6Wb+txTBc547
         GIy5Xf543Gl1BXxz+GIRgN3aaLZnpfnLgkyk8OZ8RVZGE81QqTGT+1eEIiVz+8Z3IaKQ
         yMuOLcrp5wKYOVyHdIEbgErcP+HVWuKwtcWY10gXTrMW/WzfoCXFQbDS9Gbzyd1LzoD+
         svEKh4omlH8cSyyA/sVaQ6h48wTNa84mJFa0gQliVfAv3tzMBsqW8anEUXNZpP2gkWCG
         nXfF2wlMQ5Tu8ExipLG1vPmRbJ9O0YH1OqzOac5T/rmctg3F9zRNxnFXt2bbnSJ99DWO
         c+hw==
X-Forwarded-Encrypted: i=1; AL+hErHOaEFHxYTX0C4KWdYMqyPLMNLlUZE8yiCG8UTz546oZeMYiu8WgtyaiiqM5YmiFxtpHY/pvIb+Aats8LpMb15V@lists.infradead.org
X-Gm-Message-State: APuU4Z+02I33uIpf8ICfLpMEdH+5Ys1JKpM9MhCsRpgPYccI35MnoQn5
	6vE+zFG/hxZXn3/NU748eJbgzkDBE/S38nTZe+2NFcFurHzVFbNPrgtA
X-Gm-Gg: AZFdTZfLlBfIuxaicEOvaXId7lc/Kd13wNAb6JmL+/BmWhPrp79Wa+Q0QiQ8ngeE8cd
	YhIONtuZOiUKDZ0gxmshi+uFB2E94ZPn4JFXrRxH1DYvbHk8ZkaycbeaiHtGyj/JP0HewCILdmS
	+jE61EFAcyGUK4b4l4C4/UJQy+cf46vM7CbdGae+PzPoHT1wo7Dw/xamFzWt/XSH87tyaw3y86f
	Dx7K0uixGSmtrztXjlZtCiffjEnq7GBgkUehzHSmT/krNlGX0HfdThg9feeKtp6UUmKRRDaki45
	mo89LXVXE7OvIvIQKcJeKp+VKKAOwteEYzU7NgBO8sm1hX/E9UJ4HsoGdgCmzZjVz1SUy6c0rcm
	OPXztZpXQ/djaOoLTB9YTcT5/eJGGzZ5tk6muhZSiyj0mPPzFluJoCm8qJ7WPHWePQJJZ5LMTgY
	iOtVBf1/ZLk00sCsgCqwEhjD7iZybOgmEGERi8dnkwD50Cu2vXHjnqy0YY7uaD4cifZ/alc2gJq
	yYMGbI+OyaHvqO+1CoHGP9Ur5ftJVM/GAPMR6tawynbhwzHhlAZ7cLucTxyYHrNA4cxQmpoixwv
	TbgPAZghjM6wZV3AT0EEU4sQP6EgxsrKK6z2bXER/vTVIx8fs9TVbBwLIy/4uhtSgRdhj73a+/v
	4BlB33i+plSn1Q6RpJGk18g3i73yJ1w5K1YJCu5hMY6+XzSyJsKbgVq0vFx32zzUq+MO1AhJS6I
	uOkr9zsOgs7aENgw==
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr60632655e9.13.1796830608858;
        Wed, 09 Dec 2026 07:36:48 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:48 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 1/7] arm64: dts: broadcom: Add a common Raspberry Pi 5 series dtsi
Date: Wed,  9 Dec 2026 15:36:21 +0000
Message-ID: <20261209153639.727669-2-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073652_766238_CD7E33CC 
X-CRM114-Status: GOOD (  20.82  )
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

The -base.dtsi contains that are common to every BCM2712 based
Raspberry Pi. Move all the nodes that are generic across all
of the 5-series devices to a bcm2712-rpi.dtsi to allow minimum
duplication across the various dtbs.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../dts/broadcom/bcm2712-rpi-5-b-base.dtsi    | 110 +---------------
 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi | 122 ++++++++++++++++++
 2 files changed, 123 insertions(+), 109 deletions(-)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index e5030da60f9e7..5664aae9993ad 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -3,34 +3,12 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
-#include <dt-bindings/power/raspberrypi-power.h>
-#include "bcm2712.dtsi"
+#include "bcm2712-rpi.dtsi"
 
 / {
 	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
 	model = "Raspberry Pi 5";
 
-	aliases {
-		serial10 = &uart10;
-	};
-
-	chosen: chosen {
-		stdout-path = "serial10:115200n8";
-	};
-
-	clk_rp1_xosc: clock-50000000 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-output-names = "rp1-xosc";
-		clock-frequency = <50000000>;
-	};
-
-	/* Will be filled by the bootloader */
-	memory@0 {
-		device_type = "memory";
-		reg = <0 0 0 0x28000000>;
-	};
-
 	gpio-keys {
 		compatible = "gpio-keys";
 		pinctrl-names = "default";
@@ -45,30 +23,6 @@ power_button: power-button {
 		};
 	};
 
-	firmware {
-		firmware: rpi-firmware {
-			compatible = "raspberrypi,bcm2835-firmware", "simple-mfd";
-
-			mboxes = <&mailbox>;
-
-			firmware_clocks: clocks {
-				compatible = "raspberrypi,firmware-clocks";
-				#clock-cells = <1>;
-			};
-
-			reset: reset {
-				compatible = "raspberrypi,firmware-reset";
-				#reset-cells = <1>;
-			};
-
-			power: power {
-				compatible = "raspberrypi,bcm2835-power";
-				firmware = <&firmware>;
-				#power-domain-cells = <1>;
-			};
-		};
-	};
-
 	sd_io_1v8_reg: sd-io-1v8-reg {
 		compatible = "regulator-gpio";
 		regulator-name = "vdd-sd-io";
@@ -105,18 +59,6 @@ wl_on_reg: wl-on-reg {
 	};
 };
 
-&ddc0 {
-	status = "okay";
-};
-
-&ddc1 {
-	status = "okay";
-};
-
-&disp_intr {
-	status = "okay";
-};
-
 &pinctrl {
 	bt_shutdown_default: bt-shutdown-default-state {
 		function = "gpio";
@@ -189,13 +131,6 @@ emmc_aon_cd_default: emmc-aon-cd-default-state {
 	};
 };
 
-/* The Debug UART, on Rpi5 it's on JST-SH 1.0mm 3-pin connector
- * labeled "UART", i.e. the interface with the system console.
- */
-&uart10 {
-	status = "okay";
-};
-
 /* SDIO1 is used to drive the SD card */
 &sdio1 {
 	pinctrl-0 = <&emmc_sd_default>, <&emmc_aon_cd_default>;
@@ -241,33 +176,6 @@ bluetooth: bluetooth {
 };
 
 &usb {
-	power-domains = <&power RPI_POWER_DOMAIN_USB>;
-	status = "okay";
-};
-
-&hvs {
-	clocks = <&firmware_clocks 4>, <&firmware_clocks 16>;
-	clock-names = "core", "disp";
-	status = "okay";
-};
-
-&hdmi0 {
-	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 0>, <&clk_27MHz>;
-	clock-names = "hdmi", "bvb", "audio", "cec";
-	status = "okay";
-};
-
-&hdmi1 {
-	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 1>, <&clk_27MHz>;
-	clock-names = "hdmi", "bvb", "audio", "cec";
-	status = "okay";
-};
-
-&mop {
-	status = "okay";
-};
-
-&moplet {
 	status = "okay";
 };
 
@@ -278,19 +186,3 @@ &pcie1 {
 &pcie2 {
 	status = "okay";
 };
-
-&pixelvalve0 {
-	status = "okay";
-};
-
-&pixelvalve1 {
-	status = "okay";
-};
-
-&v3d {
-	clocks = <&firmware_clocks 5>;
-};
-
-&vc4 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
new file mode 100644
index 0000000000000..c8eda8ebd3280
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Common to all Raspberry Pi boards using the BCM2712: the VideoCore
+ * firmware interface and everything that depends on it, the display
+ * pipeline and the debug UART.
+ */
+
+#include <dt-bindings/power/raspberrypi-power.h>
+#include "bcm2712.dtsi"
+
+/ {
+	aliases {
+		serial10 = &uart10;
+	};
+
+	chosen: chosen {
+		stdout-path = "serial10:115200n8";
+	};
+
+	clk_rp1_xosc: clock-50000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "rp1-xosc";
+		clock-frequency = <50000000>;
+	};
+
+	/* Will be filled by the bootloader */
+	memory@0 {
+		device_type = "memory";
+		reg = <0 0 0 0x28000000>;
+	};
+
+	firmware {
+		firmware: rpi-firmware {
+			compatible = "raspberrypi,bcm2835-firmware", "simple-mfd";
+
+			mboxes = <&mailbox>;
+
+			firmware_clocks: clocks {
+				compatible = "raspberrypi,firmware-clocks";
+				#clock-cells = <1>;
+			};
+
+			reset: reset {
+				compatible = "raspberrypi,firmware-reset";
+				#reset-cells = <1>;
+			};
+
+			power: power {
+				compatible = "raspberrypi,bcm2835-power";
+				firmware = <&firmware>;
+				#power-domain-cells = <1>;
+			};
+		};
+	};
+};
+
+&ddc0 {
+	status = "okay";
+};
+
+&ddc1 {
+	status = "okay";
+};
+
+&disp_intr {
+	status = "okay";
+};
+
+&hdmi0 {
+	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 0>, <&clk_27MHz>;
+	clock-names = "hdmi", "bvb", "audio", "cec";
+	status = "okay";
+};
+
+&hdmi1 {
+	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 1>, <&clk_27MHz>;
+	clock-names = "hdmi", "bvb", "audio", "cec";
+	status = "okay";
+};
+
+&hvs {
+	clocks = <&firmware_clocks 4>, <&firmware_clocks 16>;
+	clock-names = "core", "disp";
+	status = "okay";
+};
+
+&mop {
+	status = "okay";
+};
+
+&moplet {
+	status = "okay";
+};
+
+&pixelvalve0 {
+	status = "okay";
+};
+
+&pixelvalve1 {
+	status = "okay";
+};
+
+/*
+ * The debug UART, i.e. the interface with the system console. On the
+ * Raspberry Pi 5 it is on the 3-pin JST-SH 1.0mm connector labelled "UART".
+ */
+&uart10 {
+	status = "okay";
+};
+
+&usb {
+	power-domains = <&power RPI_POWER_DOMAIN_USB>;
+};
+
+&v3d {
+	clocks = <&firmware_clocks 5>;
+};
+
+&vc4 {
+	status = "okay";
+};
-- 
2.56.1


