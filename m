Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308B8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GxZnMziv;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=syFno4wh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=; b=GxZnMzivViRgUx
	1pGyr5T9fzpz5fsi9PrMA3RepSlIdwFCkQB75PjG5KZlkD4FeYD9xFkQR/f6pj7ATnJjKovEodeby
	Wn38EIy/s+/DTCJQtU0D04QTDagQJKB+qZKU9cKx78U42IKNJ+1M/uS13SoT19jS8bH4KO71/mJBG
	7zstiux1HAoGIimX/N+gqXl4sJuqpMRAs5XAHmG/9M368mY8hFIaFrFd+z7e2hj6YXQelkow1JyRj
	zMuski2BX20FqSPnrqnDNxmsctZ0TZA3CePgV+hp3hxbQd7EF8ombpzeq3nVyLqwzXa/LBAXnxA4I
	lHgQoOUjfniE2rJvAw0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWs9-00000003zI2-0I4a;
	Tue, 29 Dec 2026 13:04:13 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrz-00000003zB3-1dDb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:04:04 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so2518390a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549442; x=1799154242; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=syFno4wh63L1pHAGTDjWi86MvuPQfyi0xQGvi5uLjDNk4bk3bkb7SMEWD0c7DpRAQi
         3im5vhnD8tiUuNz86u+dhMKCkN0rQsnt5arULP5XsKeFxC3F8aTbMbmwDlHZseqqelaw
         F69iPvsMsbvzxv3QH4uw7l5GTTOfyea4awvjwlFEsyDicRj99LDwLmSAu4JiRKkoCd+W
         2+1lFiHEVH+yEecbWjtZ/UsGkuI5xxHgKuQf6QEmszF6+B1Fo8wsg25NmYByAXw4eDHr
         9dkfQsWRr+nEPhIA9qaEzeNmY+fu+dpwVHMwEHLpt0lguwXueQJ94clCfMmH6qQ4Ogvv
         SbhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549442; x=1799154242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=y1a3J4STTfMjXCKyaHDYnORoXZnL9eWzdHRoX6MNyT5JFIB6FDMdsq8Eci3070Ga2f
         NuWBfTnzZGobiK2tH+FVadFm4Kpny/O1o4OsA/AssAwSZMyGDznHXjSLIrG1APLZfuwR
         M7Hb/oxgQ5Yh9WSVlbJ+Qj+YwTZuwgGJ2m6+2H9S2mRLknA5H5NOZxylo9wPaT6f4bZl
         4kU7p3FKARn3aMbtiOUdY9mizL15Zlia4Fl4kwcxPix8Fmb421oSh9r2MKYaAWVnPGtC
         7WjKPY2lWbo95tVnsiel61ZpkHSz7CWQyn6q3T0zMLr0BnR3i1aWq8EwESNaTXWDWY92
         WgGQ==
X-Forwarded-Encrypted: i=1; AL+hErHmtckKlCBOmbd1plASYEbMDyFrla0RFX30h4MGtezMhyPjd7MYjJzoarEsHlBnjzmNLiwm1DkDtiaLdoug9PfI@lists.infradead.org
X-Gm-Message-State: AB4q+uG3MY3buDzHiSy+UVNHTow3A1mRVhs73vEyYX6CyIfqKK6Wi18n
	Teqewa64uuaKdUxg3AJZDh+mrZpXVbRcZKIzl9RkjOVfAAec9BFZ4eYrsgFaX4kSFWU=
X-Gm-Gg: AZFdTZfi7Yu/7AhLeqBDRhOqZ+Ozodm9/ZU2M83A+XiA9Z58yEDQaNq5VU5lZlqthuk
	paMPM1tP18D1OZiQX9jm2dge7hVCHFY1GvCaytxL9xBKrRZ9djgtrm6W32cezsxmYvhqgEsMfEi
	p2QhwIgBGUleuPbkpekltNx4ds2h4A2qGJ0tiMC9J+XC8JcQGpDWGF+4KPmx7oQq9NCZ76XLaeT
	iHgjkHSUd7+HK8Jdc02KuBATEiTA6aO7zivhyZHxlMKSoQoVxAn+P2x/tskaDnEt85uSbN+XkbF
	d18bxT1i3Kf4lmUzSnRZPwLVCOE4o9I/ic37q7nDJTBt7/++EWXhhQU8J2KOfEmLMiDbiG0R94Z
	JNbZWobaTJ5p5VTkKluD9JPH0MXGjefssMaIFvdn47qbzeI/l+4jiXSHlONHyW7UpptPfl78AzJ
	h2m3Swla/JWISwE0nHk2oPQU+u9eFbokZ0Os5ZHOKgKHxkjgBuS9J8PZi+Bq3hA9pZRMZcz5itD
	CVFdGhp3gu/SISNSoZOCeCO/mmMwpdG6wJjc0wE9pVH9DvKmbXd8CssBzAW4VRTLowG/FqMGTtx
	7IOymNRws2LkcRIg9jolVi/D03EhCrC+vytdHinTV/GpoUme9ld72d0F51v71JA1Z1eCO6ZNEWP
	HTLTa
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9313748a91.18.1798549442333;
        Tue, 29 Dec 2026 05:04:02 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:01 -0800 (PST)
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
Subject: [PATCH v7 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:03:10 +0200
Message-ID: <20261229130311.189856-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050403_436543_E9595561 
X-CRM114-Status: GOOD (  18.06  )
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

Add a DTS for the Tibbo LTPP3G2 board, which uses the Sunplus SP7021
SoC. The initial DTS was provided by Sunplus Technology Co. and has
been adapted for upstream with permission.

The board features eMMC, SPI, a bit-banged I2C EEPROM (Atmel 24C16),
PWM output to a buzzer, a watchdog, RTC, and two GPIO LEDs (heartbeat
and MMC activity).

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 3 files changed, 128 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..8c5864376b65 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3982,6 +3982,12 @@ F:	Documentation/devicetree/bindings/*/ti,nspire*
 F:	Documentation/devicetree/bindings/arm/ti/nspire.yaml
 F:	arch/arm/boot/dts/nspire/
 
+ARM/TIBBO LTPP3G2 BOARD
+M:	Andrew Gaylard <ag@ffroot.co.za>
+L:	linux-arm-kernel@lists.infradead.org
+S:	Maintained
+F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
+
 ARM/TOSHIBA VISCONTI ARCHITECTURE
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Orphan
diff --git a/arch/arm/boot/dts/sunplus/Makefile b/arch/arm/boot/dts/sunplus/Makefile
index 868f2ea0c127..25ba2e530c35 100644
--- a/arch/arm/boot/dts/sunplus/Makefile
+++ b/arch/arm/boot/dts/sunplus/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
-dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
+	sunplus-sp7021-demo-v3.dtb \
+	sunplus-sp7021-ltpp3g2.dtb
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
new file mode 100644
index 000000000000..acb6a81976c2
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,120 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Tibbo LTPP board G2
+ *
+ * Copyright (C) 2021 Sunplus Technology Co.
+ */
+
+/dts-v1/;
+
+#include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	compatible = "tibbo,ltpp3g2", "sunplus,sp7021";
+	model = "Tibbo LTPP3G2";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	i2c_tps: i2c {
+		compatible = "i2c-gpio";
+		sda-gpios = <&pctl 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		scl-gpios = <&pctl 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		i2c-gpio,delay-us = <5>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pins_i2ctps>;
+		eeprom: eeprom@50 {
+			compatible = "atmel,24c16";
+			reg = <0x50>;
+			pagesize = <16>;
+		};
+	};
+
+	beeper {
+		compatible = "pwm-beeper";
+		pwms = <&pwm 0 1000000>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&gpio_leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 6 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_DISK;
+			gpios = <&pctl 7 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "mmc0";
+		};
+	};
+};
+
+&pwm {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_pwm>;
+	status = "okay";
+};
+
+&mmc0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_pins>;
+	bus-width = <8>;
+	max-frequency = <52000000>;
+	non-removable;
+	disable-wp;
+	cap-mmc-highspeed;
+	mmc-ddr-3_3v;
+	no-sdio;
+	no-sd;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
+
+&pctl {
+	emmc_pins: pinmux-emmc-pins {
+		function = "CARD0_EMMC";
+		groups = "CARD0_EMMC";
+	};
+
+	pins_pwm: pinmux-pwm-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(48, SPPCTL_PCTL_G_PMUX, MUXF_PWM0, 0)
+		>;
+	};
+
+	pins_i2ctps: pinmux-i2c-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(1, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+			SPPCTL_IOPAD(2, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+		>;
+	};
+
+	gpio_leds_pins: pinmux-gpio-leds-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(6, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+			SPPCTL_IOPAD(7, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+		>;
+	};
+};
-- 
2.53.0


