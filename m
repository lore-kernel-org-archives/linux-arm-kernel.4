Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2577606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c8nuXRVZ;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hjkRDMc2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=; b=c8nuXRVZlUhdIQ
	ILTZhPGIShOZCJ3KE0BSbsWuSuGXFnLqUMJp3mSaxXzq1xhECnHtznv1lzsSaQD2h4FVYuAUZIEmL
	neotqUL1s6CU1umyj1VJqG538Rl1X6bYFKTPfKaeiMQbWJHuq6uDIKO0iY5lfbzzTNKcbrNhnQyiw
	3E8DeC1DQifKsB2aBSGJkTRdU57qwKLsW/DDNx/3LyIc6njpkoySBqB5nLgZAmjR/bTV0/EZxMLlk
	UTxKskHd4biaJgDU+7aOOMKw9KAbaDXDnvOXYIeK24ufuyJxpMSCmAhTuIalFcRBj4Fo33gjqtUTO
	rd865SFG5Od7gmHEkBcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcY-000000042QA-34lH;
	Tue, 29 Dec 2026 13:52:10 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcM-000000042Jk-45rT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:52:02 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38431138772so7483346eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552318; x=1799157118; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=hjkRDMc21WQrt9QTuiy7tu4XN2g2YEZRhT5h1h0A6389KgqD3ib3E4qRV/r7Uak23b
         gm5ha9KFDeddLkfnmmPnsPlObJyI3hHcQxlfuNhHStSMA+9PuDb7WGoRhcSzvzK0hTrP
         jJ2/Zx3HjudCDZY1OdtFxy6bec4OSmIQ93D+QHPoIwJWVDUk5vU1kOaxLJ5+8sUt2g8M
         eMz426BhpFTaupS38ybA3ET9fdobgb6alQT1FzGGNMY7LmAtvnQT2R3V4CdD92rHV0qN
         ESvxh8cVjQB1XHFM3kMNmaPitJxsxAdOayZwm5QKt1Wej9cTneQwfNDDvWJoLViBVJXo
         Ws9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552318; x=1799157118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=VW/q3LdQR5Ex+9DJKsm65USmjv2e1GpxrhQkC7Uj7YZYTQrtNzahDybGZ95yrIP/5s
         cbxCB0NDoJ2X4a3FZb2IyHGx5DrjwIW1z4lAtGqLFYDHXiJmMULt8Fx0+QQg6lvyE52v
         mVYik0M01VaUath3LVPrKQ0oz454ds/f0ivFoSFo9wQPk4lYnUbXOvoJqy/kyhgiGRBM
         4nUb37pz585NQndMMlK98ztDfRzp3okBHFNDRYoBr/AZxyCJwrw1ymHuSQxzkZQAt+oY
         h+N1BCSxHWzYLl7/uvFtURInBpuCLamiCbs4KO2YOit+ffFVs9CLS7uezYvEPSMG9+Rk
         coAA==
X-Forwarded-Encrypted: i=1; AL+hErHcnkrHUs9nNtNS5uVkHFMf0dD4g0iAYnXBZBqQ7L+WbVDD0IE7WOSzd3jLCq+SgIi/SAezPXGPKEYKDF5zP9AZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHNOjpGhUZue6Hz12lSCIUwwi9YiZBIrkXr6WjsiBXQFg8zbSPx
	FPwM6ZWnT2VSkWkfGj3LHZwacWohYpS0oQnLof1SAPCYfdYBRHzLhLqJlOYa4o0Sqg4=
X-Gm-Gg: AZFdTZdd3G96Dzj50Cv1Zc5Cihpgc+iVtRp4y43sLbFoZ6bpxUFRtEbSEi/kTheVWMx
	F8oWW4/ArPQGrWoPb3heo/DJiCzhOG8iHBNMyjsiUqdxXys3gAZsYT0RgZqk+6Vt+Kkq+kjw6Oj
	nUp+L1Z1edIMcO8psNiE/WsJXuE6j/LuBQsl5DVqFO4q4WH/7zS3BrX2IzbIiaUiARTi58ulF5X
	xMkOAlBVK2RT3Le0sazLYxTWfRUsgurf8KU4EYSo0mmx1YwIwmmLuau7n1B7JvU96OW1HWcFA6Z
	JF2imewV79HspocwHNnPVSDakhVCWV7CJBGDb3ZnFfvQLRYm2EALY5GdicUikyKVXU+R0aBjIIP
	Q/nsTnykxqV+MzUHTIFLcYVNnk+wAD2Vy2BjE3iMNQSXFBatI5rbkEWu5N5gGEPwKdbdSTnSx9p
	7XQh/vYjLBSJPotS6lmR3ni6L5w5hS/bXzx7Hdkfp7CNfWHj/nwIDR/1Dn6+xdidHelyjoO5NnF
	OkaktZQhSNgR8Zu4/bQDMgCzW/FGWDPb1cJUOqYwwm18yhZmKszDGYGBj1l0z/ePnYxXJMB52Mg
	YJSI9F7k8jChFri/Rsk0naEDE1hx+8vSk/MEBce6ToynwtK1crfMs8P2ps8VAbhr1F91XEuzhiv
	cIr0R+5D9Q5MffjJwEqwyPFiAcQ==
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr20561155eec.24.1798552318308;
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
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
Subject: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:51:06 +0200
Message-ID: <20261229135107.209293-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055159_035233_B453BF07 
X-CRM114-Status: GOOD (  18.08  )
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
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 3 files changed, 127 insertions(+), 3 deletions(-)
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
index 000000000000..967e2639f8bd
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,119 @@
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


