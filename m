Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286F7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eT6arefJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eLndQOk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s/4QHkQFdVv1r8JsZRy4wLtW8uuckE1xHEKxI9YAY0Y=; b=eT6arefJvAwuXa
	ukdYwQTx0+huRJuw3zT75jMsyWDV0Gdz8bHG6xfiLdYjSX8JmPj5ikc+FK5V6w4xqwDjSFlm9MirR
	7kxR6qb0Jzz9RD29n234Zgmo6EyoU+9zksFSCRTjEH6QUEVnjvdRsX6EJMPnoB1JxDIK/7ThVFBXQ
	O5zv4W467xUNVo2IgrhB3qtZH8vhKNLEpo3LCnkQNv/MHl9UyXWGsG/1nfMA4uHxwQ1PkU9A2gBCO
	4VCMn19f1Auxr31tzvucfa6K4C4kkXClF5MV3BlhsBPr7HcTKMhKygNDbcbVi1ogHVjveJu/70SgY
	VPBhZE//hX8Q0w5l4dUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvx-00000000AzK-2pzv;
	Thu, 31 Dec 2026 14:15:13 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvs-00000000Axt-1m6z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:15:10 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so4166158a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 06:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726507; x=1799331307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s/4QHkQFdVv1r8JsZRy4wLtW8uuckE1xHEKxI9YAY0Y=;
        b=0eLndQOkR/L80HxRIyRa9Qp9TNwWLVkf8HDeadOzk/iHplKaeHPGKo/cMpSKkClUON
         kRsP2T7banNuVXqPj0tNMh6cG9rD3+Uis5Q9nUqkbYgqoG3hMYF4w6G7ya5q6StNlU27
         UyN+EiUGLoIsisyUx7MosGl5W2KXp5XRBI459TyzDGWZUrHLpEfeUU2veYqhDhu4o249
         mO9t95w6BCutNpHjA7/f7XpIS5AgC5HdmU4SXfiNUZrvEUKgYq0pXqTsNeUdWboyesni
         /XxDHuD/umSJdpBJQMVcoEzKN4+jSG+qvg5YDRi6ei5T57sFTJpd4Xxbz20b38KSc5bN
         p8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726507; x=1799331307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s/4QHkQFdVv1r8JsZRy4wLtW8uuckE1xHEKxI9YAY0Y=;
        b=v1nPga7OCDBbIsi77jgKAzOD9UcnlS4Fuz2ts+J2DmJ7cXeh0dXAVmeiU09E4c1OOx
         KiBHsdKbjDS1CTx6KppYxgHdpeaURtWQITfrkRw1C2Gm2X22qZm0Kc0SILQnp7Gqbyde
         P28kHbUisCMzSV/u9aQFjcHslswIkqXh/RehxRlJ7yQaZopYCUoobQak2OBLCky/K9D0
         NSL74yd5rQJUcwzk9vSdjsCcT/WJJnKrIwqBQG9Cb2aIzmpnTd14c7f3RJL8UblY/Rl7
         9kXN7QunQA00Me7khXEyFhMXWvvfc+gHR1hHONO64F9Vd2ryxa+2By7N6XShtfVAdziq
         3roA==
X-Forwarded-Encrypted: i=1; AL+hErG0wxMCY00OGynrsTqcLtyunY1sL3rqhK+VbEJdqLvj8p/YMz7qlzWE9j3JYTRyjuFAqV1FR8H2iYUUzJZ781l0@lists.infradead.org
X-Gm-Message-State: AB4q+uFbes4qVy067P8dD0iohrL+vtGATeo2p+Gn5Ssxro6bXz/DQQdY
	s2sdjvi7WWyBm212vNf3QqKax20+HISVuYeemkDLDqmjOgQWCgm7rTxj
X-Gm-Gg: AZFdTZdh3xOKHUc0X0/bsoKsWYWdpPvprcjSx52ljm7nhBX6BNXq9t2U/Ze9m5EDDkN
	lKdZ3//XGvdrE+C/0aC3eAdAH7iZQNcVuBfdkaffZQ/2/ljjn73qMWhbx63t884PQnDE0f3hA+D
	ir/X2F7msG8uNYnwsl1+S9eaNiNQ/fvUCmaU5AGJ61aS/ZfcvcCbxB9AcRf3uCZR1t/Y4VfiFuv
	phu2+3RFfNxV9dGmyl1nyaRuUvd2nqZ9jIj7K/5FhHSCSTJ4MWsDIjs8zTJp+O/po6DR4pD0U+b
	yhbj8WOi8C6hepaX6ywOSeWb91n47vMrVEdV+/AXCAQlV49mmZuLA5puuvkV+EfkNl2wPkS+F5I
	Za7z+ujo187DM40I3SCC7VGOrBIbZAC06j74E1aXFQUnjjTSKF+d6JxdnwK4dNR9ACmH1pRpysC
	ryYNKlY5AJ9xPCXXXc2gD/Hi9jlALyE/phoktAhbpg6UEdQjriEHlIigZD7HsKPFVTuYIGR+Q0P
	5r70B64ckvLsUTqsy83sUrb+0iDAo61VUQRyl28hqQWKQLz6igLqBvSh0s1knuJ4gPrAsyQLETv
	fwP4Zo4He57XiMabTRUNNyJB7CmKdtRKJ3VR5pwkrtHh8X4wGNCHy+kzU7EhUU5Maddt3YCLwcD
	WBFKGX95vVCxWrc8MSgwB2cuIKJlJ576Z1T9/8SEbMEWEkw==
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr16175548a91.10.1798726507086;
        Thu, 31 Dec 2026 06:15:07 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:15:06 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:54 +0800
Message-ID: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_061508_502262_C6B77B4C 
X-CRM114-Status: GOOD (  18.19  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial device tree for Meta (Facebook) Baliisland BMC based on
ASPEED AST2600, including I2C topology, GPIO expanders, IPMI SSIF,
MCTP over I2C, fan board, PDB, and linking board devices.

mac0 uses phy-mode = "rgmii-rxid" because U-Boot configures the
AST2600 MAC1 TX clock delay in SCU340 and ftgmac100 does not override
it, so only the RX internal delay is enabled on the RTL8211F PHY to
avoid double TX delay.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1245 +++++++++++++++++
 2 files changed, 1246 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index d0d899135976..ed6a56aabf5b 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -23,6 +23,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-bytedance-g220a.dtb \
 	aspeed-bmc-delta-ahe50dc.dtb \
 	aspeed-bmc-facebook-anacapa.dtb \
+	aspeed-bmc-facebook-baliisland.dtb \
 	aspeed-bmc-facebook-bletchley.dtb \
 	aspeed-bmc-facebook-catalina.dtb \
 	aspeed-bmc-facebook-clemente.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
new file mode 100644
index 000000000000..a8ce201c67b2
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
@@ -0,0 +1,1245 @@
+// SPDX-License-Identifier: GPL-2.0+
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+#include <dt-bindings/gpio/aspeed-gpio.h>
+#include <dt-bindings/i2c/i2c.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "Facebook Baliisland BMC";
+	compatible = "facebook,baliisland-bmc", "aspeed,ast2600";
+
+	aliases {
+		serial2 = &uart3;
+		serial4 = &uart5;
+		i2c16 = &i2c_usbhub;
+		i2c17 = &i2c_tpm;
+		i2c18 = &i2c_dp;
+		i2c19 = &i2c_rtc;
+
+		i2c30 = &i2c_mcio_c0c1_north0;
+		i2c31 = &i2c_mcio_c0c1_north1;
+		i2c32 = &i2c_mcio_c0c1_north2;
+		i2c33 = &i2c_mcio_c0c1_north3;
+		i2c34 = &i2c_mcio_c0c1_north4;
+		i2c35 = &i2c_mcio_c0c1_north5;
+		i2c36 = &i2c_mcio_c0c1_north6;
+		i2c37 = &i2c_mcio_c0c1_north7;
+
+		i2c40 = &i2c_mcio_c0_south0;
+		i2c41 = &i2c_mcio_c0_south1;
+		i2c42 = &i2c_mcio_c0_south2;
+		i2c43 = &i2c_mcio_c0_south3;
+		i2c44 = &i2c_mcio_c0_south4;
+		i2c45 = &i2c_mcio_c0_south5;
+		i2c46 = &i2c_mcio_c0_south6;
+		i2c47 = &i2c_mcio_c0_south7;
+
+		i2c50 = &i2c_mcio_c1_south0;
+		i2c51 = &i2c_mcio_c1_south1;
+		i2c52 = &i2c_mcio_c1_south2;
+		i2c53 = &i2c_mcio_c1_south3;
+		i2c54 = &i2c_mcio_c1_south4;
+		i2c55 = &i2c_mcio_c1_south5;
+		i2c56 = &i2c_mcio_c1_south6;
+		i2c57 = &i2c_mcio_c1_south7;
+		i2c58 = &i2c_pdb_linking;
+		i2c59 = &i2c_pdb_local;
+		i2c60 = &i2c_fan_ctrl0;
+		i2c61 = &i2c_fan_ctrl1;
+		i2c62 = &i2c_fan_iox;
+		i2c63 = &i2c_fan_hsc;
+		i2c64 = &i2c_linking_cpld;
+		i2c65 = &i2c_linking_cpld_prog;
+	};
+
+	chosen {
+		stdout-path = &uart5;
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		ramoops@a0000000 {
+			compatible = "ramoops";
+			reg = <0xa0000000 0x100000>; /* 1MB */
+			record-size = <0x10000>; /* 64KB */
+			max-reason = <2>; /* KMSG_DUMP_OOPS */
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		button-uid {
+			label = "uid";
+			gpios = <&exp7 11 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_RESTART>;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-uid {
+			gpios = <&exp7 10 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_INDICATOR;
+		};
+
+		led-fault {
+			gpios = <&exp7 12 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_AMBER>;
+			function = LED_FUNCTION_FAULT;
+		};
+
+		led-power {
+			gpios = <&exp7 8 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_POWER;
+		};
+	};
+
+	standby_power_regulator: regulator-1v8-standby {
+		compatible = "regulator-fixed";
+		regulator-name = "standby_power";
+		gpio = <&gpio0 ASPEED_GPIO(M, 3) GPIO_ACTIVE_HIGH>;
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	i2c-mux-pdb {
+		compatible = "i2c-mux-gpio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		i2c-parent = <&i2c9>;
+		mux-gpios = <&exp21 11 GPIO_ACTIVE_HIGH>;
+
+		/* i2c58 */
+		i2c_pdb_linking: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c59 */
+		i2c_pdb_local: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+	};
+};
+
+&fmc {
+	status = "okay";
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		status = "okay";
+		m25p,fast-read;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <2>;
+#include "openbmc-flash-layout-128.dtsi"
+	};
+};
+
+&fmc {
+	flash@0 {
+		partitions {
+			alt-bmc@8000000 {
+				reg = <0x8000000 0x8000000>;
+				label = "alt-bmc";
+			};
+		};
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
+
+&uart3 {
+	/* Enabling SOL */
+	status = "okay";
+};
+
+&uart5 {
+	/* BMC Debug Console */
+	status = "okay";
+};
+
+&uart_routing {
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&mac0 {
+	status = "okay";
+	pinctrl-names = "default";
+	/*
+	 * AST2600 MAC1 TX clock delay is configured in SCU340 by U-Boot
+	 * and left untouched by ftgmac100, so enable only the RX internal
+	 * delay on the RTL8211F PHY to avoid double TX delay.
+	 */
+	phy-mode = "rgmii-rxid";
+	phy-handle = <&ethphy0>;
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+};
+
+/*
+ * Enable USB port A as device (via the virtual hub) to host
+ */
+&vhub {
+	status = "okay";
+};
+
+/* USB 2.0 to HMC, on USB Port B */
+&ehci1 {
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+
+	/*
+	 * gpio-line-names are the combination of <signal>-<I/O>,
+	 * "" is the placeholder for the unused pins
+	 */
+
+	/* 208 (26*8) 3.3V GPIOs */
+
+	/*A0-A7*/
+		"", "", "", "", "", "", "", "",
+
+	/*B0-B7*/
+		"", "", "", "", "", "", "", "",
+
+	/*C0-C7*/
+		"", "", "", "", "", "", "", "",
+
+	/*D0-D7*/
+		"", "", "", "", "",
+		"FPGA_PEX_RST_L-O",
+		"", "",
+
+	/*E0-E7*/
+		"RTL8221_PHY_RST_L-O",
+		"RTL8211_PHY_INT_L-I",
+		"",
+		"UART3_MUX_SEL-O",
+		"", "", "",
+		"SGPIO_BMC_EN-O",
+
+	/*F0-F7*/
+		"", "", "", "", "", "", "", "",
+
+	/*G0-G7*/
+		"", "", "", "", "", "", "", "",
+
+	/*H0-H7*/
+		"", "", "", "", "", "", "", "",
+
+	/*I0-I7*/
+		"", "", "", "", "",
+		"QSPI2_RST_L-O",
+		"GLOBAL_WP_BMC-O",
+		"BMC_DDR4_TEN-O",
+
+	/*J0-J7*/
+		"", "", "", "", "", "", "", "",
+
+	/*K0-K7*/
+		"", "", "", "", "", "", "", "",
+
+	/*L0-L7*/
+		"", "", "", "", "", "", "", "",
+
+	/*M0-M7*/
+		"PCIE_EP_RST_EN-O",
+		"BMC_FRU_WP-O",
+		"HMC_RESET_L-O",
+		"STBY_POWER_EN-O",
+		"STBY_POWER_PG-I",
+		"PCIE_EP_RST_L-O",
+		"", "",
+
+	/*N0-N7*/
+		"", "", "", "", "", "", "", "",
+
+	/*O0-O7*/
+		"", "", "", "", "", "", "", "",
+
+	/*P0-P7*/
+		"", "", "", "", "", "", "", "",
+
+	/*Q0-Q7*/
+		"", "", "", "", "", "", "", "",
+
+	/*R0-R7*/
+		"", "", "", "", "", "", "", "",
+
+	/*S0-S7*/
+		"", "", "", "", "", "", "", "",
+
+	/*T0-T7*/
+		"", "", "", "", "", "", "", "",
+
+	/*U0-U7*/
+		"", "", "", "", "", "", "", "",
+
+	/*V0-V7*/
+		"", "", "", "",
+		"PCB_TEMP_ALERT-I",
+		"", "", "",
+
+	/*W0-W7*/
+		"", "", "", "", "", "", "",
+		"CPU_RST_L-I",
+
+	/*X0-X7*/
+		"", "",
+		"TPM_MUX_SEL-O",
+		"", "", "", "", "",
+
+	/*Y0-Y7*/
+		"", "", "",
+		"EMMC_RST-O",
+		"", "", "", "",
+
+	/*Z0-Z7*/
+		"", "", "", "", "", "", "", "";
+};
+
+&gpio1 {
+	/* 36 1.8V GPIOs */
+	gpio-line-names =
+	/*A0-A7*/
+		"", "", "", "", "", "", "", "",
+
+	/*B0-B7*/
+		"", "", "", "",
+		"AP_EROT_REQ-O",
+		"EROT_AP_GNT-I",
+		"IO_EXPANDER_INT_L-I",
+		"",
+
+	/*C0-C7*/
+		"", "", "", "", "", "", "", "",
+
+	/*D0-D7*/
+		"", "", "", "", "", "", "",
+		"I2C_SSIF_ALERT_L-I",
+
+	/*E0-E3*/
+		"", "", "", "";
+};
+
+/* I2C1, SSIF IPMI interface */
+&i2c0 {
+	status = "okay";
+
+	ssif-bmc@10 {
+		compatible = "ssif-bmc";
+		reg = <0x10>;
+	};
+};
+
+/* I2C2 */
+&i2c1 {
+	status = "okay";
+	bus-frequency = <400000>;
+	multi-master;
+	mctp-controller;
+	/* MCTP for HPM MCU */
+	mctp@18 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x18 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
+
+	/* MGMT1 Board, GPIO Expander @0x20 */
+	exp0: gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"B0_M1_MCU_RESET_L-O",
+			"B0_M1_MCU_RECOVERY_L-O",
+			"B0_M1_I2C_SOCAMM_UPHY_SEL-O",
+			"B0_M1_SNN_GPU0_MCU_REC_L",
+			"B0_M1_THERM_OVERT_L-I",
+			"B0_M1_THERM_WARN_L-I",
+			"B0_M1_HMC_IST_PRE_RST_L-O",
+			"B0_M1_CPLD_READY-I",
+			"host0-ready",
+			"B0_M1_MCU_HMC_ALERT_L-I",
+			"B0_M1_USB1_HUB_RST_L-O",
+			"B0_M1_HPM_MCU_OK-I",
+			"B0_M1_CPU_SHDN_OK_L_3V3-I",
+			"B0_M1_SNN_BOARD_LOC_STRAP",
+			"B0_M1_IST_SYS_RST_L-O",
+			"B0_M1_PWR_BRAKE_L_STATUS-I";
+	};
+
+	/* MGMT1 Board, GPIO Expander @0x21 */
+	exp1: gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"B0_M1_CPU_FORCED_RECOVERY_L-O",
+			"B0_M1_CPU_BOOT_DEV_SEL0-O",
+			"B0_M1_CPU_BOOT_DEV_SEL1-O",
+			"B0_M1_CPU_BOOT_DEV_SEL2-O",
+			"B0_M1_HMC_BRD_ID0",
+			"B0_M1_CPU_RECOVERY_TYPE0-O",
+			"B0_M1_CPU_RECOVERY_TYPE1-O",
+			"B0_M1_CPU_IST_BOOT_HMC-O",
+			"B0_M1_CPU_PREBOOT_DIAG-O",
+			"B0_M1_HMC_BRD_ID1",
+			"B0_M1_HPM_MCU_I2C_ENABLE-O",
+			"B0_M1_CPU_DIE_SEL0-O",
+			"B0_M1_CPU_DIE_SEL1-O",
+			"B0_M1_CPU_DIE_SEL2-O",
+			"B0_M1_CPU_BOOT_COMPLETE-O",
+			"B0_M1_IOX_JTAG_NVSEL-O";
+	};
+
+	/* HPM Board FRU */
+	eeprom@50 {
+		compatible = "atmel,24c64";
+		reg = <0x50>;
+	};
+};
+
+/* I2C3 */
+&i2c2 {
+	status = "okay";
+	bus-frequency = <400000>;
+
+	/* MGMT0 Board, GPIO Expander @0x20 */
+	exp2: gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+
+		gpio-line-names =
+			"B0_M0_SHDN_FORCE_L-O",
+			"B0_M0_STBY_PWR_PG-I",
+			"B0_M0_THERM_OVERT_L-I",
+			"B0_M0_THERM_WARN_L-I",
+			"B0_M0_GLOBAL_WP-O",
+			"B0_M0_USB0_HUB_RST_L-O",
+			"B0_M0_IOX_PRE_SYS_RST_N-O",
+			"B0_M0_LEAK_DETECT_ALERT_L-I",
+			"B0_M0_RUN_PWR_EN-O",
+			"B0_M0_MODULE_PWR_GOOD-I",
+			"B0_M0_CPU_CHIPTHROT_L_3V3-I",
+			"B0_M0_SHDN_REQ_L_3V3-O",
+			"B0_M0_CPU_SHDN_OK_L_3V3-I",
+			"B0_M0_CPLD_READY-I",
+			"B0_M0_PWR_BRAKE_L_3V3-O",
+			"B0_M0_PWR_BRAKE_L_STATUS-I";
+	};
+
+	/* MGMT0 Board, GPIO Expander @0x21 */
+	exp3: gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+
+		gpio-line-names =
+			"B0_M0_I2C_BUS_MUX_RST_L-O",
+			"B0_M0_HPM_MCU_OK-I",
+			"B0_M0_CPU_SYS_RST_N_3V3-I",
+			"B0_M0_C0_SOCAMM_DAC_I2C_SEL_R-O",
+			"B0_M0_C1_SOCAMM_DAC_I2C_SEL_R-O",
+			"B0_M0_C0_SOCAMM_I2C_SEL-O",
+			"B0_M0_C1_SOCAMM_I2C_SEL-O",
+			"B0_M0_EEPROM_POWER_DISABLE-O",
+			"B0_M0_CPU_L0L1_RST_L_3V3-I",
+			"B0_M0_CPU_L2_RST_L_3V3-I",
+			"B0_M0_BRD_ID_0",
+			"B0_M0_BRD_ID_1",
+			"B0_M0_BMC_LEAK_TEST_L-O",
+			"B0_M0_MCU_BMC_ALERT_L-I",
+			"B0_M0_CPU_BOOT_COMPLETE_3V3-I",
+			"B0_M0_SNN_GPU_MCU_I2C_ENABLE";
+	};
+
+	/* MGMT0 Board, GPIO Expander @0x22 */
+	exp4: gpio@22 {
+		compatible = "nxp,pca9555";
+		reg = <0x22>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"B0_M0_C0_UPHY0_PRSNT0_L-I",
+			"B0_M0_C0_UPHY0_PRSNT1_L-I",
+			"B0_M0_C0_UPHY0_PRSNT2_L-I",
+			"B0_M0_C0_UPHY0_PRSNT3_L-I",
+			"B0_M0_C0_UPHY1_PRSNT0_L-I",
+			"B0_M0_C0_UPHY1_PRSNT1_L-I",
+			"B0_M0_RSVD_C0_UPHY1_PRSNT2_L",
+			"B0_M0_RSVD_C0_UPHY1_PRSNT3_L",
+			"B0_M0_C0_UPHY2_PRSNT0_L-I",
+			"B0_M0_C0_UPHY2_PRSNT1_L-I",
+			"B0_M0_C0_UPHY2_PRSNT2_L-I",
+			"B0_M0_C0_UPHY2_PRSNT3_L-I",
+			"B0_M0_C0_UPHY3_PRSNT0_L-I",
+			"B0_M0_C0_UPHY3_PRSNT1_L-I",
+			"B0_M0_RSVD_C0_UPHY3_PRSNT2_L",
+			"B0_M0_RSVD_C0_UPHY3_PRSNT3_L";
+	};
+
+	/* MGMT0 Board, GPIO Expander @0x23 */
+	exp5: gpio@23 {
+		compatible = "nxp,pca9555";
+		reg = <0x23>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"B0_M0_C1_UPHY0_PRSNT0_L-I",
+			"B0_M0_C1_UPHY0_PRSNT1_L-I",
+			"B0_M0_C1_UPHY0_PRSNT2_L-I",
+			"B0_M0_C1_UPHY0_PRSNT3_L-I",
+			"B0_M0_RSVD_C1_UPHY1_PRSNT0_L",
+			"B0_M0_C1_UPHY1_PRSNT1_L-I",
+			"B0_M0_RSVD_C1_UPHY1_PRSNT2_L",
+			"B0_M0_RSVD_C1_UPHY1_PRSNT3_L",
+			"B0_M0_C1_UPHY2_PRSNT0_L-I",
+			"B0_M0_C1_UPHY2_PRSNT1_L-I",
+			"B0_M0_C1_UPHY2_PRSNT2_L-I",
+			"B0_M0_C1_UPHY2_PRSNT3_L-I",
+			"B0_M0_C1_UPHY3_PRSNT0_L-I",
+			"B0_M0_C1_UPHY3_PRSNT1_L-I",
+			"B0_M0_RSVD_C1_UPHY3_PRSNT2_L",
+			"B0_M0_RSVD_C1_UPHY3_PRSNT3_L";
+	};
+};
+
+/* I2C4 */
+&i2c3 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C5, MCIO Buses */
+&i2c4 {
+	status = "okay";
+	bus-frequency = <400000>;
+	multi-master;
+
+	mctp@10 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x10 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
+
+	i2c-mux@70 {
+		compatible = "nxp,pca9548";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x70>;
+		vdd-supply = <&standby_power_regulator>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c40 */
+		i2c_mcio_c0_south0: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c41 */
+		i2c_mcio_c0_south1: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+			mctp-controller;
+
+			/* CX8_0 Board FRU */
+			eeprom@50 {
+				compatible = "atmel,24c128";
+				reg = <0x50>;
+			};
+		};
+
+		/* i2c42 */
+		i2c_mcio_c0_south2: i2c@2 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <2>;
+		};
+
+		/* i2c43 */
+		i2c_mcio_c0_south3: i2c@3 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <3>;
+		};
+
+		/* i2c44 */
+		i2c_mcio_c0_south4: i2c@4 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <4>;
+		};
+
+		/* i2c45 */
+		i2c_mcio_c0_south5: i2c@5 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <5>;
+		};
+
+		/* i2c46 */
+		i2c_mcio_c0_south6: i2c@6 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <6>;
+		};
+
+		/* i2c47 */
+		i2c_mcio_c0_south7: i2c@7 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <7>;
+			mctp-controller;
+
+			/* CX8_1 Board FRU */
+			eeprom@50 {
+				compatible = "atmel,24c128";
+				reg = <0x50>;
+			};
+		};
+	};
+
+	i2c-mux@71 {
+		compatible = "nxp,pca9548";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x71>;
+		vdd-supply = <&standby_power_regulator>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c30 */
+		i2c_mcio_c0c1_north0: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c31 */
+		i2c_mcio_c0c1_north1: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+
+		/* i2c32 */
+		i2c_mcio_c0c1_north2: i2c@2 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <2>;
+		};
+
+		/* i2c33 */
+		i2c_mcio_c0c1_north3: i2c@3 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <3>;
+		};
+
+		/* i2c34 */
+		i2c_mcio_c0c1_north4: i2c@4 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <4>;
+		};
+
+		/* i2c35 */
+		i2c_mcio_c0c1_north5: i2c@5 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <5>;
+		};
+
+		/* i2c36 */
+		i2c_mcio_c0c1_north6: i2c@6 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <6>;
+
+			/* E1.S Backplane Board FRU */
+			eeprom@51 {
+				compatible = "atmel,24c02";
+				reg = <0x51>;
+			};
+		};
+
+		/* i2c37 */
+		i2c_mcio_c0c1_north7: i2c@7 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <7>;
+		};
+	};
+
+	i2c-mux@75 {
+		compatible = "nxp,pca9548";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x75>;
+		vdd-supply = <&standby_power_regulator>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c50 */
+		i2c_mcio_c1_south0: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+			mctp-controller;
+
+			/* CX8_2 Board FRU */
+			eeprom@50 {
+				compatible = "atmel,24c128";
+				reg = <0x50>;
+			};
+		};
+
+		/* i2c51 */
+		i2c_mcio_c1_south1: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+
+		/* i2c52 */
+		i2c_mcio_c1_south2: i2c@2 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <2>;
+		};
+
+		/* i2c53 */
+		i2c_mcio_c1_south3: i2c@3 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <3>;
+		};
+
+		/* i2c54 */
+		i2c_mcio_c1_south4: i2c@4 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <4>;
+		};
+
+		/* i2c55 */
+		i2c_mcio_c1_south5: i2c@5 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <5>;
+		};
+
+		/* i2c56 */
+		i2c_mcio_c1_south6: i2c@6 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <6>;
+			mctp-controller;
+
+			/* CX8_3 Board FRU */
+			eeprom@50 {
+				compatible = "atmel,24c128";
+				reg = <0x50>;
+			};
+		};
+
+		/* i2c57 */
+		i2c_mcio_c1_south7: i2c@7 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <7>;
+		};
+	};
+};
+
+/* I2C6 */
+&i2c5 {
+	status = "okay";
+	bus-frequency = <400000>;
+
+	/* SMM Carrier Board, GPIO Expander @0x20 */
+	exp7: gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"HMC_RST_R_L-O",
+			"HMC_RECOVERY_R-O",
+			"HMC_SPI_MUX_R_SEL-O",
+			"GLOBAL_WP-O",
+			"HMC_READY-I",
+			"HMC_PRSNT_R-I",
+			"BMC_SELF_PWR_CYCLE-O",
+			"EEDO_LED2-O",
+			"PWR_LED_L-O",
+			"PWR_BTN_L-I",
+			"UID_LED_L-O",
+			"UID_BTN_L-I",
+			"FAULT_LED_L-O",
+			"USB2_HUB_RST_L-O",
+			"IOX_GPIO_P16_TP",
+			"WARN_LED_L-O";
+	};
+
+	/* SMM Carrier Board, GPIO Expander @0x21 */
+	exp8: gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"BMC_HMC_MUX_SEL-O",
+			"BMC_TPM_MUX_SEL-O",
+			"BMC_USB2_MUX_SEL-O",
+			"HMC_PGOOD_3V3-I",
+			"BF3_AOC_NCSI_PRSNT_L-I",
+			"HDR_SPI_PRSNT_L-I",
+			"SW_NRESET_R_L-O",
+			"MUX_I2C_ESPI_SEL-O",
+			"I2C_BUS_MUX_RESET_L-O",
+			"USB_MUX_EN-O",
+			"PDB_TRAY_RST-O",
+			"USB_PWR_EN-O",
+			"RTC_CLR_L-O",
+			"I2C_RTC_ALERT_L-I",
+			"I2C_PDB_ALERT_L-I",
+			"BMC_MUX_PI3DP_SEL-O";
+	};
+
+	/* SMM Carrier Board FRU */
+	eeprom@50 {
+		compatible = "atmel,24c02";
+		reg = <0x50>;
+	};
+};
+
+/* I2C7 */
+&i2c6 {
+	status = "okay";
+	bus-frequency = <400000>;
+
+	i2c-mux@70 {
+		compatible = "nxp,pca9546";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x70>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c16 */
+		i2c_usbhub: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c17 */
+		i2c_tpm: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+
+		/* i2c18 */
+		i2c_dp: i2c@2 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <2>;
+		};
+
+		/* i2c19 */
+		i2c_rtc: i2c@3 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <3>;
+
+			rtc@6f {
+				compatible = "nuvoton,nct3018y";
+				reg = <0x6f>;
+			};
+		};
+	};
+};
+
+/* I2C8 */
+&i2c7 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C9 */
+&i2c8 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C10 */
+&i2c9 {
+	status = "okay";
+	bus-frequency = <400000>;
+
+	/* PDB, GPIO Expander @0x24 */
+	exp21: gpio@24 {
+		compatible = "nxp,pca9555";
+		reg = <0x24>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"PDB_TYPE-I",
+			"PDB_STBY_PWR_EN-O",
+			"PDB_STBY_PWR_OK-I",
+			"PDB_MCU_RECOVERY_L-O",
+			"PDB_MCU_RST_L-O",
+			"PDB_MAIN_PWR_EN-O",
+			"PDB_MAIN_PWR_OK-I",
+			"PDB_GLB_WP-O",
+			"PDB_PWR_BRK_L-I",
+			"PDB_FAN_CTL_PRSNT_L-I",
+			"PDB_P12V_HPM_EN-O",
+			"PDB_MUX_SEL-O",
+			"PDB_P12V_GPU1_EN-O",
+			"PDB_P12V_GPU2_EN-O",
+			"PDB_PSU_PWOK-I",
+			"PDB_PS_ON_L-O";
+	};
+};
+
+/* i2c58 */
+&i2c_pdb_linking {
+	exp29: gpio@23 {
+		compatible = "nxp,pca9555";
+		reg = <0x23>;
+		gpio-controller;
+		#gpio-cells = <2>;
+		vcc-supply = <&standby_power_regulator>;
+
+		gpio-line-names =
+			"FM_PWRGD_P52V_HSC-I",
+			"FM_P50V_AUX_FLT_N-I",
+			"PWRGD_P12V_PSU_ISO_0-I",
+			"PWRGD_P12V_PSU_ISO_1-I",
+			"P12V_PSU_1_ALERT_ISO-I",
+			"PWRGD_P12V_STBY_ISO-I",
+			"PWRGD_P3V3_AUX_ISO-I",
+			"FM_BOARD_REV_ID0-I",
+			"FM_BOARD_REV_ID1-I",
+			"FM_BOARD_REV_ID2-I",
+			"CPLD_BMC_GPIO_0-I",
+			"CPLD_BMC_GPIO_1-I",
+			"CPLD_BMC_GPIO_2-I",
+			"ALERT_IC_N-I",
+			"PDB_SB_CABLE_PRSNT_L-I",
+			"";
+	};
+
+	/* Linking Board HSC */
+	power-monitor@46 {
+		compatible = "lltc,ltc4287";
+		reg = <0x46>;
+		shunt-resistor-micro-ohms = <100>;
+	};
+
+	/* PSU Board FRU */
+	eeprom@55 {
+		compatible = "atmel,24c128";
+		reg = <0x55>;
+	};
+
+	/* Linking Board FRU */
+	eeprom@56 {
+		compatible = "atmel,24c128";
+		reg = <0x56>;
+	};
+
+	power-supply@65 {
+		compatible = "delta,q54sw120a7";
+		reg = <0x65>;
+	};
+
+	power-supply@66 {
+		compatible = "delta,q54sw120a7";
+		reg = <0x66>;
+	};
+
+	i2c-mux@70 {
+		compatible = "nxp,pca9546";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x70>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c64 */
+		i2c_linking_cpld: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c65 */
+		i2c_linking_cpld_prog: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+	};
+};
+
+/* i2c59 */
+&i2c_pdb_local {
+	/* PDB Board FRU */
+	eeprom@50 {
+		compatible = "atmel,24c512";
+		reg = <0x50>;
+	};
+
+	i2c-mux@76 {
+		compatible = "nxp,pca9546";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0x76>;
+		i2c-mux-idle-disconnect;
+
+		/* i2c60 */
+		i2c_fan_ctrl0: i2c@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <0>;
+		};
+
+		/* i2c61 */
+		i2c_fan_ctrl1: i2c@1 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <1>;
+		};
+
+		/* i2c62 */
+		i2c_fan_iox: i2c@2 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <2>;
+		};
+
+		/* i2c63 */
+		i2c_fan_hsc: i2c@3 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			reg = <3>;
+		};
+	};
+};
+
+/* I2C11 */
+&i2c10 {
+	status = "okay";
+	bus-frequency = <400000>;
+	/* BMC Board FRU */
+	eeprom@50 {
+		compatible = "atmel,24c02";
+		reg = <0x50>;
+		pagesize = <8>;
+	};
+};
+
+/* I2C12 */
+&i2c11 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C13 */
+&i2c12 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C14 */
+&i2c13 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C15 */
+&i2c14 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C16 */
+&i2c15 {
+	status = "okay";
+	bus-frequency = <400000>;
+};
+
+/* I2C Fan Control 0 */
+&i2c_fan_ctrl0 {
+	fan-controller@2c {
+		compatible = "maxim,max31790";
+		reg = <0x2c>;
+	};
+
+	/* Fan Board FRU */
+	eeprom@51 {
+		compatible = "atmel,24c512";
+		reg = <0x51>;
+	};
+};
+
+/* I2C Fan Control 1 */
+&i2c_fan_ctrl1 {
+	fan-controller@2f {
+		compatible = "maxim,max31790";
+		reg = <0x2f>;
+	};
+};
+
+/* I2C Fan Board IOX */
+&i2c_fan_iox {
+	exp25: gpio@26 {
+		compatible = "nxp,pca9555";
+		reg = <0x26>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		vcc-supply = <&standby_power_regulator>;
+
+		gpio-line-names =
+			"FAN_P12V_FAN12_EN-O",
+			"FAN_P12V_FAN34_EN-O",
+			"FAN_P12V_FAN56_EN-O",
+			"FAN_P12V_FAN12_PG-I",
+			"FAN_P12V_FAN34_PG-I",
+			"FAN_P12V_FAN56_PG-I",
+			"",
+			"",
+			"FAN_FAN1_PRSNT_BUF-I",
+			"FAN_FAN2_PRSNT_BUF-I",
+			"FAN_FAN3_PRSNT_BUF-I",
+			"FAN_FAN4_PRSNT_BUF-I",
+			"FAN_FAN5_PRSNT_BUF-I",
+			"FAN_FAN6_PRSNT_BUF-I",
+			"FAN_FANCTRL_FAIL_L-I",
+			"FAN_FANCTRL2_FAIL_L-I";
+	};
+
+	exp26: gpio@27 {
+		compatible = "nxp,pca9555";
+		reg = <0x27>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		vcc-supply = <&standby_power_regulator>;
+
+		gpio-line-names =
+			"FAN_FAN1_FAIL_LED-O",
+			"FAN_FAN2_FAIL_LED-O",
+			"FAN_FAN3_FAIL_LED-O",
+			"FAN_FAN4_FAIL_LED-O",
+			"FAN_FAN5_FAIL_LED-O",
+			"FAN_FAN6_FAIL_LED-O",
+			"",
+			"",
+			"FAN_VR_P12V_FAN12_ALERT-I",
+			"FAN_VR_P12V_FAN34_ALERT-I",
+			"FAN_P12V_FAN56_ALERT-I",
+			"",
+			"",
+			"",
+			"",
+			"";
+	};
+};
+
+/* Backplane GPIO Expander */
+&i2c_mcio_c0c1_north6 {
+	exp27: gpio@20 {
+		compatible = "nxp,pca6408";
+		reg = <0x20>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		vcc-supply = <&standby_power_regulator>;
+		gpio-line-names =
+			"E1S_MCU_RESET_L-O",
+			"E1S_MCU_RECOVERY_L-O",
+			"",
+			"",
+			"",
+			"",
+			"E1S_LOWER_PERST-O",
+			"E1S_UPPER_PERST-O";
+	};
+};
-- 
2.43.0


