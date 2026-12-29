Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B24D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2OHnSw9;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sqLUo319
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=; b=a2OHnSw93OTtAj
	JwWb0mC85JZ5g5dWdJf/2Ca/5M315TviNomNa0IAYOHRKCzrssjZJE+igP1hkx1QYsUuOGycVE6Dv
	7GTUFJ71WHYIDDCnPCpGzENyJqU8lwGv0B+GFBXhjB49lhozzHarMoac+M9eGPSxgE2AmQ88n9DgR
	mhfbyPGnT6JVi1BnSjTA2mLfTm1mF0ZHu3rtPQz92G30PRYxtSqkXG1oFxUuypIAw9BKnWqSp/w8Y
	vvseLioqp+G9DFcoZDk9vbiFq9nOISYnujID4DogyWp8I6FWOZcTp3A2XRAkrEArbTk0rhl2Ru6bT
	hh18d4b3MB4P95QwN44A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcI-000000042Gn-1zBI;
	Tue, 29 Dec 2026 13:51:54 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc9-0000000429Z-0n5M
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:46 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38af265f23cso13791800eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552304; x=1799157104; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=sqLUo319aqY+cLQfzFZzvq+YxjYDRfWkHDPO56jmkOjhAMcZceyw6r6GDwo+DMFMb8
         vZVJ/ewROdWV7VlESn+IYKAd6fPIEgMWh5Xx6CQ/6B4PpMPnljqHdVBKzc8WrJHJ1Dfb
         FkH80CpyokQH8Ofs6hLsuIp461GLnfb+suan6Dee1ulW4bJnoI2cHTbuL51BJJlAmut8
         e3YbsuPi2FliMlTU/A0AE6dLiTgGgTemzyodq8x/SvEAnWKuRTvqxr3RWI5q/8bmwIub
         KP9ZyHYtwS275cebCIvrdGFGhAeirEVFGS7big31NpjcW357Nim4rgdAQ1hYmX8Zqn70
         ThBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552304; x=1799157104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=MtAIkm+idxf/Qt5bKHGnJv9lyI5kGqKbke9vH4Ba/MOCs2JmIYGdPHx7aaVK2qfCmr
         DvF+aqVF/IjsmmhjV3lu0c80Up4Xrmh0YjrwO0xl+g2Q55OwoJX0Sepm9yW2qr0fjTIG
         /ANwou24pDyz2+1KrD8G6Pi19jt55MUhJzVoDrRRXqbfNeaNNr8+r6rtXNXPbABoGQJb
         KzNUx2jKCsVpPCZ/XJJgiM8XiSLUkIY+8ARnRIzDjh1rliVN9/vmIbsdU9Azt2Fdq1Dj
         6Ea8desUnYRpfQyMAg0UZpDI4zZSK5aKGvKzQMrxKO67VpBMQF2Bw1CEzOU9LbnpTUsm
         1ffw==
X-Forwarded-Encrypted: i=1; AL+hErGmhXiPu5xZQ9nCP/wILCs7raevEoEVQexGzRYYOESa9N4mpNKhWPAT2iEEYdgXcNPicZEcSgavfjvHzs+F1787@lists.infradead.org
X-Gm-Message-State: AB4q+uGapTDiImxj8ykGPr5GbNdkKo4UlKMjv2+/A172oR+LX8TObmUn
	DX7bq2xjGYOH/NEh8lLxathrH8Z0OnGwS7ITN6IJmL5UthsREbFSWNP/aM37LQb9GWY=
X-Gm-Gg: AZFdTZc7+fkDsWLtLT6mp/F1IhGKa1iFqXb2zF7zmwlOq0WVq74uHjXGrBi6DZu0Xgt
	CdKEt4oZBZwO0lZW86Au+Gq90cYWJHhQ0r1KxEI2wgGbYiHonsWYVH2/8RnYJt4+IOqLpmbCAm8
	12ZmS0waIEgnPv67YLqbo2T/AXZAo82Wg7xk2Lmm28KciTmMEzaY344NJgr1m4mjy/CaHnjyYz0
	SpNjo/H+V70uMsID0ilOYnF5Ke6q2738jUAAUK4ZDi4ut2o/DJI3HO2+rYeBPCdXJ/9G4ro9MOx
	NmDwwtAZ+bjh1NL9iqOwCyJnLjhA9ARBA0UfxNcFofvToNLBUJFSRqvMVki4yTlEqIih3ahnf2N
	25ipdHCQkn3H6O87EzA6eUcHaQEOpfI2B4tt1g7C3dII5fdqwIPnEDNfgZc0Xf9QM79ujwFKBLz
	T/9wFKqYwRZd7nsFH5eZsejO6ytEmkQNexHhbSRZheEnZunAq63jHda0nf1e5A6q7Ad8qZH5yCF
	X0mOO94pj7tw7p/cnvetaSp0OvXNyvgtK0NyGYrDqlFQPsmmsBJoC6oCR3bVpHWg/BSlx7vnMdD
	hWNOrjMK9HVa9/4J73b6eazSs2YeGn7MAGdCcOkX4w3055wmA5ZkccW6Deh4F2cjJHAf4/WK5eR
	BhPrH
X-Received: by 2002:a05:693c:a78e:10b0:38d:4026:f22 with SMTP id 5a478bee46e88-38d40261122mr10869634eec.11.1798552304187;
        Tue, 29 Dec 2026 05:51:44 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:43 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Tue, 29 Dec 2026 15:51:04 +0200
Message-ID: <20261229135107.209293-4-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055145_252819_72E4A33E 
X-CRM114-Status: GOOD (  14.62  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device nodes for the peripherals that have upstream drivers:
- PWM controller
- Watchdog controller
- eMMC controller

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Move the gpio-leds node and its leds_pins pinmux, which are board
hardware, to the Demo V3 board DTS, and rename its LED node from
system-led to led-0, the node name the gpio-leds binding expects. Add
color and function (the LED is red), and keep its label, so that the
LED keeps its sysfs name system-led.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    | 23 +++++-
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 82 +++++++------------
 2 files changed, 48 insertions(+), 57 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..95595e5cc187 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -8,6 +8,7 @@
 /dts-v1/;
 
 #include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
 
 / {
 	compatible = "sunplus,sp7021-demo-v3", "sunplus,sp7021";
@@ -23,8 +24,24 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&leds_pins>;
+
+		led-0 {
+			label = "system-led";
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+	};
+};
+
+&pctl {
+	leds_pins: pinmux-leds-pins {
+		sunplus,pins = < SPPCTL_IOPAD(0, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT) >;
 	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..6af90d1ba535 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
@@ -17,6 +17,11 @@ / {
 	compatible = "sunplus,sp7021";
 	model = "Sunplus SP7021";
 
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x20000000>; /* 512MB integrated */
+	};
+
 	clocks {
 		extclk: osc0 {
 			compatible = "fixed-clock";
@@ -84,50 +89,6 @@ pctl: pinctrl@100 {
 			clocks = <&clkc CLK_GPIO>;
 			resets = <&rstc RST_GPIO>;
 
-			emac_pins: pinmux-emac-pins {
-				sunplus,pins = <
-					SPPCTL_IOPAD(49,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_CLK_OUT,0)
-					SPPCTL_IOPAD(44,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDC,0)
-					SPPCTL_IOPAD(43,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDIO,0)
-					SPPCTL_IOPAD(52,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(50,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(51,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(46,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(47,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(48,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(45,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXER,0)
-					SPPCTL_IOPAD(59,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(57,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(58,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(54,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(55,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(56,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(53,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXER,0)
-				>;
-				sunplus,zerofunc = <
-					MUXF_L2SW_LED_FLASH0
-					MUXF_L2SW_LED_FLASH1
-					MUXF_L2SW_LED_ON0
-					MUXF_L2SW_LED_ON1
-					MUXF_DAISY_MODE
-				>;
-			};
-
-			emmc_pins: pinmux-emmc-pins {
-				function = "CARD0_EMMC";
-				groups = "CARD0_EMMC";
-			};
-
-			leds_pins: pinmux-leds-pins {
-				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
-			};
-
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,17 +252,30 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
-	};
 
-	leds {
-		compatible = "gpio-leds";
-		pinctrl-names = "default";
-		pinctrl-0 = <&leds_pins>;
-		system-led {
-			label = "system-led";
-			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "heartbeat";
+		pwm: pwm@7a00 {
+			#pwm-cells = <2>;
+			compatible = "sunplus,sp7021-pwm";
+			reg = <0x7a00 0x80>;
+			clocks = <&clkc CLK_DISP_PWM>;
+			status = "disabled";
+		};
+
+		wdt: watchdog@630 {
+			compatible = "sunplus,sp7021-wdt";
+			reg = <0x630 0x08>, <0x274 0x04>;
+			clocks = <&clkc CLK_STC0>;
+			resets = <&rstc RST_STC0>;
+			status = "disabled";
+		};
+
+		mmc0: mmc@3b00 {
+			compatible = "sunplus,sp7021-mmc";
+			reg = <0x3b00 0x180>;
+			interrupts = <20 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clkc CLK_CARD_CTL0>;
+			resets = <&rstc RST_CARD_CTL0>;
+			status = "disabled";
 		};
 	};
 };
-- 
2.53.0


