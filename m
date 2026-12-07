Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9sR2wzY;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lViOCCVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=; b=a9sR2wzYM4eQMO
	T/v2yLIdhHF4bFlyaT8f+rEkBccMDJBtQoM2IZkJhupp+zWz46VVgRyVHN7LX1b4dWYIGcM6IRn9U
	FgVDAskrK1+bdqOf2Vwut4mUJA4jpTHG4bCvEMX5riHHTn+2ks1EMUSbkQpNYH2tBIGVV/+7njKy7
	J2qI9EanxSYZMn7J/zB+vNca9alGREDEWXAd9ogLKTppIErCDImncCVZSaWQJlyvlOwUXR1ijVsIv
	bOsw32LGUH+d/0bemaoH59IN5FoomCgyafFS4RGV67IMFVHQ+9hd0LQ3lQJZ8+LPdyWNp5jSEPQiB
	llrRVKXo0n0QjWNwfXxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZ6-000000051P0-3r9e;
	Mon, 07 Dec 2026 08:59:20 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZ3-000000051MF-1Qfq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:18 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2554677f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633955; x=1797238755; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=lViOCCVynMiOnoV5TZ20kTflj9NvvXhX5eXZ306l4nu6Bc7IoKv7y8dPUia/HuH7i8
         1tKVWkIeTqiqO3IG0/FMkPnzZuINDh8zbGjYnxEkn/EvFbHLueOH+2f1xXZ62ShhMW/G
         c4NrVMMeKkYbyBoXqnHKX8qPw6IvkqyoFWdRnFd5Yb0bY0WcXWaYXN+xQnJF0vfNeWhf
         cFn1wcTZw+Ngr1MlCrE2mnLDGSJeMzlOx/45PLGLjW8Lli3awSug02h9ayrKEQtULzwF
         JGI4E6XGm6RcLn5RS7gp60hWqd8SmyAqWw/ryvSX5NT6rSWDgaqtA28RnmUZ8XjRgRtT
         5EZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633955; x=1797238755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=mbi1CGitZPopzZq+j3NevEkMh+aS6wk8j5etGKSIaZBry5YLnt3CPQlto3jYPzeMcc
         8hzlnyucVJLkQ9PkdqOkzO4H2rDOoWUwKcFGeNn3+kT5AYU/6kH6L8dtfPIAeL6cZ8pU
         usQrPjZOxUBxCAS9Y2nGN7BP9DliBNpPjJ0DVlKJLdEYnek7AiUkFFeuM8Kee9Tlkh/5
         d9Wc4yNuv3js35i8ngvthqQvlCOUTpRlpItG/jQzEV71sy/mlFanF7dBzhVG2sBIcn7/
         g9rb1eOePBWaR+cqezMJP5p+E1Capt9SLkLQVHpxu8SiNr/MQThRR/HD31ADhYSBVqnL
         VA0Q==
X-Forwarded-Encrypted: i=1; AL+hErFHRN2Eb/Yea7Xxz5UoiTB5YWXiRQrOxqmYFnIotkFcub1RCZOQ7hz7j+uiHa5ebNIyCnoMq9jgpz+nNE/JCaEj@lists.infradead.org
X-Gm-Message-State: AB4q+uHlAPoF3SC/WyFtdOG6nxdPuZCidZlUsjHvuQyoUPXUSxS462TU
	gBGkDljgr+nBj+FQvYpHsJVjLIjGDVhraA65vTpxN3V3fL3WTLt2g7pfJZqYk2EsbTk=
X-Gm-Gg: AZFdTZeDne7iE7VUdsmZDGvG1baVRqwGZKgM2VaPPsNRM2esStOMfaEQsu/v61J6XPR
	NJ7F+5okkdqK5d6AedCGZ1EvcXCAHSm2QhZPAEKqywIwuDCuoSIEgMDEmQIcFOHg9lA0BAGCnrh
	SDZXxQlZlX1aTvOka2O4S5K3AKPhgOTHNYSOtt/YvRJmqUNiRjZvdUTDJ3NvAr72BC7woPW2PLr
	mo+W1qE58JqcYWIPm1qawiKl+eAq3A+iMoDp+trhUUV5ryRrDQT6hjn1E+1ZK5ZWNTwezl2orvY
	HA2O1Ld0wNYPKF1Nkx/40Xqes1cHn+P9GiyHqxpvneEMxlb0m37AvE4UjCW7TyVjLcAjjPtYSCh
	HRBld62TFz6aQXPGQsH9w3I6HHE4z9mLF91nRVRwjg4bDlSqgP8FZfWFz1fXJ5hTlDTbPHLNW3K
	RxM+eVs4LWtzegDNEJxzyi1pCMnMR5Wl2RVr+g/CV5/OHH48bcGrbiHh9ZZ9dtP62QOs2xz4o/D
	ZrjcHc02I4RA59P4C7r1K/5FXWqyX10vQyIJAyeXPNv1EIUlLTPRIwWLp5hOUwLFNAkIKbLNDx3
	dmOVLvR3G15PfId1hjMr6I4t4QchZ3YWW124JLr/SzPWGNy8xCaemXWp2X6Uu8reSI5hnVQUIQi
	fBa/TStA=
X-Received: by 2002:adf:eac2:0:b0:4a9:4dfa:c151 with SMTP id ffacd0b85a97d-4d1e974dfbemr14899333f8f.26.1796633955583;
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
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
Subject: [PATCH v6 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Mon,  7 Dec 2026 10:58:45 +0200
Message-ID: <20261207085848.397481-4-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005917_411324_F2BA130F 
X-CRM114-Status: GOOD (  14.86  )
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

Add a label to the gpio-leds node so board DTS files can override it.

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  4 -
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 74 ++++++++-----------
 2 files changed, 32 insertions(+), 46 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..d764fc1f946e 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -23,8 +23,4 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
-	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..9963501b6a41 100644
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
@@ -84,50 +89,10 @@ pctl: pinctrl@100 {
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
 			leds_pins: pinmux-leds-pins {
 				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
 			};
 
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,13 +256,38 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
+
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
+		};
 	};
 
-	leds {
+	leds: leds {
 		compatible = "gpio-leds";
 		pinctrl-names = "default";
 		pinctrl-0 = <&leds_pins>;
-		system-led {
+		led-0 {
 			label = "system-led";
 			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
 			default-state = "off";
-- 
2.53.0


