Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA764606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elhG6rEt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7xl++CN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=; b=elhG6rEtzilrbA
	XOee/jie0Wa6zoqva/0GBUfpQHO33VSHGMvBGDt/nH7xD+QPKl8JqGjEAzTo/8t+VaKpVITxJw0My
	Dsz7oIQQvXwwr9i5Z7EuuESZ99wrwPIVxaW4g4bnpAq9wy8jESJuogAtCsbTLS++hrqlqVCid06O9
	/g1xmHNK0cwJsCex2Ro/cyUsR+XgxmTJIV34h6dyEX4gIQ88MW/R9mnmVyNgoqt0/P2ZV28kXu1OC
	2awwsO0f+f2T1V17L62ai+WF374RK/cnTBia0Pusbs2eY4gXWAUenS7TgMYzuv9JHA+QdbeHgmffn
	t8Uqs5TKQkQX06suGPrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJjA-0000000CTOE-3LjU;
	Wed, 09 Dec 2026 15:37:08 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiw-0000000CTCt-1ITb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:56 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7796535e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830612; x=1797435412; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=;
        b=X7xl++CNb54NG1XlkkWaq5eFqMqYiogMFzPAMyjEEkhL8cXrBqCq/pf3mafhAROSfB
         PlTJJvEaQqjfMU0a72gzSB/prPsWck0+pnjL7y5D5UEIao4XW2hQ8TIID94/lu1Q8duI
         S1MTnft4uEONGCNow78Z9W7uanVyDQHx418onjLhhrUBPCU9no92K9qUZOLzWq7jNrJ2
         vt+856QsmDLFmhDix7HhmMenaJbERmdZWrjlqgPgoblC0B2jJ/H0UwM0X142fdshG1LL
         3OtuYFx5d9QMl0aF7TiO+v0fe3I8d9qjnADRl5eHPaa73X90izyTotA3cOTHWg4kUzF7
         0kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830612; x=1797435412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=;
        b=Z5+UFacJGzdVcmThit6Yax8vHU7fOMz0qVVJaeDzo65wHO53pKDcQPJPOefGBhA9od
         8agwWgKiR1Hc80cUekQ0I/Guu4hf8tjVublEMFOhxDjW1VdJDBvjyigluGlmwbb/8U6y
         eWl4/gposb6jzVCuzGKjboP0Spznq1Mk/gziRnW9P95528/TZWwnRM9YIVh3yFDf5BXR
         kqMe0emQCgri1+jIVWoCW4kuhI3TDtNHEM2KljsKqNasuP+pE7Cu9broOSGb9ZbPAyeq
         fOin2Tj2wtBrPwN81srnjKGfUYQLVaNkgcMfYXEEXNgF5fMQnSY243MLYKO0di+dyD4y
         yxew==
X-Forwarded-Encrypted: i=1; AL+hErEiDmYN4Yb5UUGiFEA4rCPmG7Q1AGM76GYGvQWwpXmFdrCYJlX9KAza60AoQcTGW8B2NCxlLGl7qcgluM5ezUpK@lists.infradead.org
X-Gm-Message-State: APuU4Z81eKSpMXg14LH52okizQJoon7kU6F47YI6pq5oVyx6RO9xIyrk
	unIp8kJ5PySsDAJTLOq3ddolYw2WxsKtW/Mqr5b5ijIPQPhAF+UVMZGJ
X-Gm-Gg: AZFdTZdUN6I3H90nRv6Suptvf7vQ15nzi22Rxu964KgsZXE5Px/jmh7lqZkPy7nGB9m
	UFHu7fH47/LoU1W5jmTY6B0C4326N9GH3iS/UVkfavx0bk/tcc1cJIZ+/Pdmlp4yMAs9R+9qLBs
	JbDhgIEKCcsqpt68cqQ0TiflvoaLKuc8hg6vp4dwcHb2grYOJ0DAITBFhDw4dPzW1KdC5BxXZZb
	feX11yNsY26GJdtOm0woP7YLFnatrLl7vzq6+oMjg6MPj9hUCzXvh7OqqWpmOem//Y3zV1GWqjU
	/TaxFExHD061sgdwMwtI0W1LD9uocjyCQZtwZsnggZMfDHFPC84boQceFYvPQOZjWlctoK8nq12
	9dZANLfqmTb3KjvZuXI4AKr8F3oHt4jgEsv6DOrQp1wQMyPruIDl3GhVieE3q45+4bmXk0bKvnS
	vwiosnl0WlNltCpI0PhyB4RaKHlYnZfp/FTSgxnnFEg4Rxuz84ylGJKHdsTJA/M7WYgL21U2392
	25JMDK/nlWlLzFR6m4P3US0PgJAjyw2X0O3r54FhAQOuzt1vr51oYOzZ8mE75mq7DmhcYXJwNzV
	yRY/mVbAEErsgkNnxnPuiPjR4pjkcOMitWSkk0ulhYdCLgWpfwNF6P4zlOEn/50hl4HXGkZjoJz
	0JgpBSsEKLeZHqH6Xw+P2BhxBoGt5jkz/yNpUYRz+XQPD7HwFFFmzOZmPCr38vLsNEdyb7cYOVy
	8thqsSyg6pbzxNJa3mF3UuGIhMnzfm8T+6OA==
X-Received: by 2002:a05:600c:a00d:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc0ed28b87mr62571725e9.31.1796830611710;
        Wed, 09 Dec 2026 07:36:51 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:51 -0800 (PST)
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
Subject: [PATCH 3/7] arm64: dts: broadcom: Move rpi 5B description to a dtsi
Date: Wed,  9 Dec 2026 15:36:23 +0000
Message-ID: <20261209153639.727669-4-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073654_420638_8EBD3DB1 
X-CRM114-Status: GOOD (  15.83  )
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

The Raspberry Pi 5B board description is split between bcm2712-rpi-5-b.dts
and bcm2712-rpi-5-b-base.dtsi which means the D0 board includes the .dtb
and anything specific to the C1 or D0 steppings apply to both. Now the
base pieces common to all 5-series devices are in bcm2712-rpi.dtsi, make
the 5B common stepping neutral pieces a standard .dtsi.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 94 +------------------
 ...rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} | 91 +++++++++++++++++-
 2 files changed, 91 insertions(+), 94 deletions(-)
 rename arch/arm64/boot/dts/broadcom/{bcm2712-rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} (67%)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 9bfa333199823..bb06c5ffc823a 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -1,97 +1,9 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
-/*
- * As a loose attempt to separate RP1 customizations from SoC peripherals
- * definitioni, this file is intended to host the override nodes for the RP1
- * peripherals, e.g. to declare the phy of the ethernet interface or custom
- * pin setup.
- * All other nodes that do not have anything to do with RP1 should be added
- * to the included bcm2712-rpi-5-b-base.dtsi instead.
- */
-
 /dts-v1/;
 
-#include "bcm2712-rpi-5-b-base.dtsi"
+#include "bcm2712-rpi-5-b.dtsi"
 
 / {
-	aliases {
-		ethernet0 = &rp1_eth;
-	};
-};
-
-&rp1_eth {
-	status = "okay";
-	phy-mode = "rgmii-id";
-	phy-handle = <&phy1>;
-
-	mdio {
-		reg = <0x1>;
-		reset-gpios = <&rp1_gpio 32 GPIO_ACTIVE_LOW>;
-		reset-delay-us = <5000>;
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		phy1: ethernet-phy@1 {
-			reg = <0x1>;
-		};
-	};
-};
-
-&rp1_gpio {
-	fan_pwm_default_state: fan-pwm-default-state {
-		function = "pwm1";
-		pins = "gpio45";
-		bias-pull-down;
-	};
-
-	rp1_spi0_default_state: rp1-spi0-default-state {
-		function = "spi0";
-		groups = "spi0";
-		bias-disable;
-		drive-strength = <12>;
-		slew-rate = <1>;
-	};
-
-	rp1_spi0_cs_default_state: rp1-spi0-cs-default-state {
-		function = "gpio";
-		pins = "gpio7", "gpio8";
-		bias-pull-up;
-	};
-
-	rp1_i2c4_default_state: rp1-i2c4-default-state {
-		function = "i2c4";
-		groups = "i2c4_2";
-		drive-strength = <12>;
-		bias-pull-up;
-	};
-
-	rp1_i2c6_default_state: rp1-i2c6-default-state {
-		function = "i2c6";
-		groups = "i2c6_0";
-		drive-strength = <12>;
-		bias-pull-up;
-	};
-};
-
-&rp1_i2c4 {
-	pinctrl-0 = <&rp1_i2c4_default_state>;
-	pinctrl-names = "default";
-};
-
-&rp1_i2c6 {
-	pinctrl-0 = <&rp1_i2c6_default_state>;
-	pinctrl-names = "default";
-};
-
-&rp1_spi0 {
-	pinctrl-0 = <&rp1_spi0_default_state &rp1_spi0_cs_default_state>;
-	pinctrl-names = "default";
-
-	num-cs = <2>;
-	cs-gpios = <&rp1_gpio 8 GPIO_ACTIVE_LOW &rp1_gpio 7 GPIO_ACTIVE_LOW>;
-};
-
-&rp1_pwm1 {
-	pinctrl-0 = <&fan_pwm_default_state>;
-	pinctrl-names = "default";
-	status = "okay";
+	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
+	model = "Raspberry Pi 5";
 };
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
similarity index 67%
rename from arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
rename to arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
index b6d1d1ecbec2b..60a6f683d1ffd 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
@@ -1,13 +1,18 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
-/dts-v1/;
+/*
+ * Raspberry Pi 5 Model B board description, shared by all SoC steppings.
+ * The RP1 peripheral overrides, e.g. the PHY of the ethernet interface or
+ * custom pin setup, are kept together at the end of this file.
+ */
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include "bcm2712-rpi.dtsi"
 
 / {
-	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
-	model = "Raspberry Pi 5";
+	aliases {
+		ethernet0 = &rp1_eth;
+	};
 
 	gpio-keys {
 		compatible = "gpio-keys";
@@ -182,3 +187,83 @@ &usb {
 &pcie1 {
 	status = "okay";
 };
+
+/* RP1 peripherals */
+
+&rp1_eth {
+	status = "okay";
+	phy-mode = "rgmii-id";
+	phy-handle = <&phy1>;
+
+	mdio {
+		reg = <0x1>;
+		reset-gpios = <&rp1_gpio 32 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <5000>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		phy1: ethernet-phy@1 {
+			reg = <0x1>;
+		};
+	};
+};
+
+&rp1_gpio {
+	fan_pwm_default_state: fan-pwm-default-state {
+		function = "pwm1";
+		pins = "gpio45";
+		bias-pull-down;
+	};
+
+	rp1_spi0_default_state: rp1-spi0-default-state {
+		function = "spi0";
+		groups = "spi0";
+		bias-disable;
+		drive-strength = <12>;
+		slew-rate = <1>;
+	};
+
+	rp1_spi0_cs_default_state: rp1-spi0-cs-default-state {
+		function = "gpio";
+		pins = "gpio7", "gpio8";
+		bias-pull-up;
+	};
+
+	rp1_i2c4_default_state: rp1-i2c4-default-state {
+		function = "i2c4";
+		groups = "i2c4_2";
+		drive-strength = <12>;
+		bias-pull-up;
+	};
+
+	rp1_i2c6_default_state: rp1-i2c6-default-state {
+		function = "i2c6";
+		groups = "i2c6_0";
+		drive-strength = <12>;
+		bias-pull-up;
+	};
+};
+
+&rp1_i2c4 {
+	pinctrl-0 = <&rp1_i2c4_default_state>;
+	pinctrl-names = "default";
+};
+
+&rp1_i2c6 {
+	pinctrl-0 = <&rp1_i2c6_default_state>;
+	pinctrl-names = "default";
+};
+
+&rp1_spi0 {
+	pinctrl-0 = <&rp1_spi0_default_state &rp1_spi0_cs_default_state>;
+	pinctrl-names = "default";
+
+	num-cs = <2>;
+	cs-gpios = <&rp1_gpio 8 GPIO_ACTIVE_LOW &rp1_gpio 7 GPIO_ACTIVE_LOW>;
+};
+
+&rp1_pwm1 {
+	pinctrl-0 = <&fan_pwm_default_state>;
+	pinctrl-names = "default";
+	status = "okay";
+};
-- 
2.56.1


