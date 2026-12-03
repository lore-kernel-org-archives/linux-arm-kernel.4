Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84916606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VvHDd756;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFn9nevH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gwvbDCtDdIids+vknKgCMbnw5ePitdxjm61wGvTABuE=; b=VvHDd756XX+JZc
	WPKYlMbg2yO+g87TYD/xyQ2CnXc7AZt94nXjYVlEYYgFqaCy0Wl+RjfDBy4Kaunr47331Qca8lPcG
	uR32rYXXqP91tNAe1LHp9IKo7OBbUKG8xgFTBTlhPJjieJBB8g5uXhXMMJe8G1M9KL/1kxSxPuvB0
	ps5cbeo6vgFH93bXPTB/YlU6SfYUIuobFQjQRR8MVwUY8J/7nafv3GpcwDlJoyZmvLR7qW+edWxba
	cX4s+OKfPnvMVsN/NE6bEu4vXIdy8KZ3yoyJDCkFdg6TcOU85EAT1HHVz73t/3Ap8HfnfJofueHFM
	fxJ1Zrn0ZMNCoUUzbZ0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cS-0000000FGms-3UYr;
	Thu, 03 Dec 2026 16:25:16 +0000
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cP-0000000FGk8-10ZF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:25:15 +0000
Received: by mail-ua1-x92a.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so5094188241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315112; x=1796919912; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gwvbDCtDdIids+vknKgCMbnw5ePitdxjm61wGvTABuE=;
        b=kFn9nevH+3gLFXleLHVxDFxRjR92w6EafnlrQyU7sSpRiBA5adjYdZ0aq1O9Hgjhkq
         JTQCXqH3RUT2HikGxJmWJyzWwVgISkYTDDfybwj0BLAvqvAsmFdIbwm441WjsmVIEiiX
         SyoifXYmb8r5IVhpnYOpYUr2C9eYHwM7xgHYA01cRsgvzGBqQStGW6jslNWOrMNtMN4H
         O5pJS30SIR0C+gk+++Fsl1yRYL2NhdxNN20K2RIjZUR9i+ScQ8Gd7Z6T4uXRjGTax6i4
         Gt3w/EDT9pxvdgtF/y/VhDI5rZtAk0vc+OUPjuNa87YclFj11wmlqBpcE+kK8WURkJ0F
         9hGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315112; x=1796919912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gwvbDCtDdIids+vknKgCMbnw5ePitdxjm61wGvTABuE=;
        b=oE7kPEeBWG3gDXqL/1WSotRdXVnz+s05QLFsnbMKwQNEUwjkV/xPEew/fjZc8ylftx
         Su2vHnvOEizk73pPUlCtoK+gNKnzMbM3inVNc/1d0SwMe3XPWvA7a3woEu5dDmxdlZ+6
         a4EVrJJORUv36E8thVBZ/dT/hspAv17b5wff9FFdFV5zzUdxeG/4JSxX0F+xA/zqg+ay
         MzERLwOKpjV7znWIoLGlcqG08RXX8A6RvupAFFM8zRP7wE05cmzoZqXDKpUb3Zi7tnBs
         cV//GKyqnbVJeFZBk6LTXCyAMguAe4aEBWEP2dI5vnDEnHg2eE1f/Xfsh2zsPZxj5AGk
         yakA==
X-Forwarded-Encrypted: i=1; AL+hErFGfLOwIR1s/zCTQe7veAF6wFytacmTc7BgPYnrrFLl+Z56Opx6AnIKuJd8xnUgBoYr5lJgA9kLRYE8pq2yslLV@lists.infradead.org
X-Gm-Message-State: APuU4Z9tLBEmMA2jOdNPRM6/gatTlKWzb1MKaSZCerOxjMMRqfXj/vam
	1UfCZnZPXBchf4sbd/wLsa+TOKAsYEbHmjQvaP230xMfxadPfJmPrqVc
X-Gm-Gg: AZFdTZcAGQkexErpv1Xtz+qLptv3JwnIF/1OUqk2B8RIsW14fgI19kejjCgXuZW6ct8
	S5/W8SBUWmDtHfs22oIph3AA7X8KtYEIMIiWUwerD0q4xYlFySkzK7N3xtC64Li/PjyVAaNfdZh
	f8dgwachjXDvTOlFbg9NQT4IdR/ZGqdvx3Ekjgwx8Qmj8agA4ZNFUHgn4uXEGvKv4NFZktmqlU6
	I3ym3zT67ixUvMURWGzsKylzmMfB/t49jXSDfZRJR9wprMN/OYKzImSbTM/T46f8VnROSK9trf/
	AMf9ZGPx/S4KlxZWDHI5mLrXBGO8GBzWEQ1EycmimZf9iUbUTvDyZqK2kJJElku9jIBKNRucLOV
	nirjTpApGQvz2tGimKPt68kL0NYMzkqhutVJA/gElJbW4ekDxrcwFRT9FcaYu6lrRMwBh/ElzEt
	BlNLft0b2HeiSSi+ur89GL5c/KNETBEKWaLGytd+TAphBPuwOfqkcvPZ124gVut1SZiXVTDviXY
	YXUsI/0S5ZRcCzWW2sxo324Vj3L4D3owU+QfC3F9RQPzB/vU991kQa9UnpyeGRv/FsWaDr/ZbNX
	VYX19689pk9gbczjxCXPADLIrrEPnyIksHL+7Eu2C1Tqbkl/08+gdRktLhC1eSh/lmFs1nKgzIG
	7dqBF
X-Received: by 2002:a05:6122:4690:b0:5ea:bda1:7689 with SMTP id 71dfb90a1353d-5ee8af0b00fmr32000492e0c.4.1796315111826;
        Thu, 03 Dec 2026 08:25:11 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b5cd7c8sm43132067e0c.11.2026.12.03.08.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:11 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Thu,  3 Dec 2026 11:25:09 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_082513_318430_4A71CE31 
X-CRM114-Status: GOOD (  19.19  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the serial console, PMIC and microSD slot for initial Cubie A7S
bring-up with vendor firmware, using the new common A733 description.
Describe the oscillator inputs and power tree using the Radxa A7S
v1.10 schematic, sheets 4, 7 and 8. Keep the boot-critical supplies
enabled. Sheet 4 shows VCC5V0_SYS feeding DCIN and the PMIC PS output
feeding the buck inputs and UP11. Set DCDC9 to 1.240 V, the boot
firmware selector read back on the board for the ELDO input. Keep
ELDO1, the LPDDR5 VDD2L supply, enabled within 0.87-1.12 V. This
covers the VDD2L range in LPDDR5 datasheets and the 1.075 V and
1.10 V left by the two boot loaders seen on this board.

Use the Radxa 5.15 BSP CPU and GPU OPP envelopes for DCDC3/5 and
DCDC4. Use its regulator readback for DCDC2, BLDO1, DLDO1 and ELDO6,
consistent with sheets 4 and 8 and the VCC-MCSI entry in the A733
datasheet.

Allow 0.50-0.60 V on DCDC6, covering the 0.50 V LPDDR5 and 0.60 V
LPDDR4X VDDQ options on sheet 5. Allow 1.05-1.12 V on DCDC7,
covering LPDDR5 VDD2H at 1.05 V, the 1.10 V DRAM rail shown on
sheets 4 and 5 and the 1.12 V that Radxa's boot0 programs. The BSP
readback was 0.56 V and 1.08 V, respectively. Both fall inside the
bounds, so those selector values can be kept after DRAM training.
Set the LVDS0 supply to 1.8 V per the A733 Datasheet v1.00, table 5-2,
and leave its enable under consumer control. Omit the unused UFS and
codec regulator nodes (schematic sheets 4 and 6).

Use SWOUT2 for the card and the Port F VCC-IO path (sheets 4, 7 and
13). Its consumers, the pin banks and the card, keep it enabled.
Firmware must select the 3.3 V PF path for use with MMC0. CLDO5
supplies the separate 1.8 V input. The controller uses fixed
signalling with no VQMMC regulator and advertises no UHS modes.
Describe the active-high card-detect line on PF6 and its pull-down.

Add the PM2 power and PJ26 status LEDs, and the BL24C16F on I2C0 as
shown on sheets 7 and 16. The EEPROM is at 0x50 in Radxa's 5.15 DT.
PC7 drives an inverter that pulls the EEPROM's write-protect pin low.
Mark the EEPROM read-only, since it holds Radxa's factory data.

Keep ALDO1 always on for Port L, which powers the PMIC's own bus.
Omit the Port L supply phandle, as on the Cubie A5E: requesting
it would require the PMIC regulator before the PMIC can be reached.
The A733 pinctrl voltage-mode fix is required for the bank supply
connections.

Link: https://dl.radxa.com/cubie/a7s/hw/radxa_cubie_a7s_schematic_v1.10.pdf
Link: https://github.com/radxa/allwinner-device/blob/6d911d1582dcccdb5a4c38be8d3c1ee851019795/configs/cubie_a7s/linux-5.15/board.dts#L372-L384
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
---
Changes in v7:
- Constrain ELDO1 (VDD2L) to 0.87-1.12 V and raise the DCDC7 maximum to
  1.12 V, the value Radxa's boot0 programs.
- Drop no-1-8-v and the status LED trigger, and mark the EEPROM
  read-only.
- Drop regulator-always-on from the fixed regulators and SWOUT2; the
  pin banks and the card hold SWOUT2.
- Move clock-osc32k after chosen, add the PF6 comment, use
  interrupts-extended for the PMIC and drop unused labels.
- Carry Norman's Tested-by from v6; the rails he read back are inside
  the new bounds.

 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 ++++++++++++++++++
 2 files changed, 329 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts

diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
index da39f02252d4..9d1e740ff19e 100644
--- a/arch/arm64/boot/dts/allwinner/Makefile
+++ b/arch/arm64/boot/dts/allwinner/Makefile
@@ -69,3 +69,4 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7s.dtb
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
new file mode 100644
index 000000000000..9f7100617038
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -0,0 +1,328 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/dts-v1/;
+
+#include "sun60i-a733.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "Radxa Cubie A7S";
+	compatible = "radxa,cubie-a7s", "allwinner,sun60i-a733";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	osc32k: clock-osc32k {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		power-led {
+			function = LED_FUNCTION_POWER;
+			color = <LED_COLOR_ID_GREEN>;
+			gpios = <&r_pio 1 2 GPIO_ACTIVE_HIGH>; /* PM2 */
+			default-state = "on";
+		};
+
+		status-led {
+			function = LED_FUNCTION_STATUS;
+			color = <LED_COLOR_ID_BLUE>;
+			gpios = <&pio 9 26 GPIO_ACTIVE_HIGH>; /* PJ26 */
+		};
+	};
+
+	reg_ldo_input: regulator-ldo2v5-input {
+		compatible = "regulator-fixed";
+		regulator-name = "ldo2v5-input";
+		regulator-min-microvolt = <2400000>;
+		regulator-max-microvolt = <2400000>;
+		vin-supply = <&reg_ps>;
+	};
+
+	/* AXP318W PS output, routed back to the PMIC and to UP11. */
+	reg_ps: regulator-ps-output {
+		compatible = "regulator-fixed";
+		regulator-name = "ps-output";
+		vin-supply = <&reg_vcc5v0_sys>;
+	};
+
+	reg_vcc5v0_sys: regulator-vcc5v0-sys {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc5v0-sys";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu1 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu2 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu3 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu4 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu5 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu6 {
+	cpu-supply = <&reg_dcdc3>;
+};
+
+&cpu7 {
+	cpu-supply = <&reg_dcdc3>;
+};
+
+&hosc {
+	clock-frequency = <26000000>;
+};
+
+&i2c0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c0_pg_pins>;
+	status = "okay";
+
+	eeprom@50 {
+		compatible = "belling,bl24c16f", "atmel,24c16";
+		reg = <0x50>;
+		pagesize = <16>;
+		vcc-supply = <&reg_aldo1>;
+		read-only;
+		wp-gpios = <&pio 2 7 GPIO_ACTIVE_LOW>; /* PC7 via Q2 */
+	};
+};
+
+&mmc0 {
+	bus-width = <4>;
+	cap-mmc-highspeed;
+	cap-sd-highspeed;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_DOWN)>; /* PF6 */
+	disable-wp;
+	vmmc-supply = <&reg_swout2>;
+	status = "okay";
+};
+
+&pio {
+	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
+	vcc-pc-supply = <&reg_cldo5>;
+	vcc-pd-supply = <&reg_swout1>;
+	vcc-pe-supply = <&reg_bldo1>;
+	/* PF uses VCC-IO at 3.3 V, with CLDO5 as the 1.8 V input. */
+	vcc-pf-supply = <&reg_swout2>;
+	vcc-pg-supply = <&reg_aldo1>;
+	vcc-ph-supply = <&reg_swout2>;
+	vcc-pj-supply = <&reg_swout1>;
+	vcc-pk-supply = <&reg_bldo1>;
+};
+
+&r_i2c0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c0_pl_pins>;
+	status = "okay";
+
+	pmic@36 {
+		compatible = "x-powers,axp318w";
+		reg = <0x36>;
+		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+		aldo156in-supply = <&reg_ps>;
+		aldo234in-supply = <&reg_aldo1>;
+		bldoin-supply = <&reg_ldo_input>;
+		cldoin-supply = <&reg_ldo_input>;
+		dldoin-supply = <&reg_ps>;
+		eldoin-supply = <&reg_dcdc9>;
+		ips-supply = <&reg_ps>;
+		vin19-supply = <&reg_ps>;
+		vin23-supply = <&reg_ps>;
+		vin45-supply = <&reg_ps>;
+		vin678-supply = <&reg_ps>;
+
+		regulators {
+			reg_aldo1: aldo1 {
+				/* Port L powers the PMIC's own I2C bus. */
+				regulator-name = "vcc-pl";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-always-on;
+			};
+
+			reg_bldo1: bldo1 {
+				regulator-name = "vcc-pe-pk-mcsi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			bldo2 {
+				regulator-name = "vcc-lvds0";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			cldo1 {
+				regulator-name = "vdd18-lpddr";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			cldo2 {
+				regulator-name = "vcc18-hdmi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			cldo3 {
+				regulator-name = "vcc-pll-dram";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			reg_cldo5: cldo5 {
+				regulator-name = "vcc18-pc-comb0";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			dcdc1 {
+				/* Board 3.3 V loads and the SWOUT1/2 input. */
+				regulator-name = "vcc-3v3";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-always-on;
+			};
+
+			dcdc2 {
+				/* System and DRAM core/PHY supply. */
+				regulator-name = "vdd-sys";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+				regulator-always-on;
+			};
+
+			reg_dcdc3: dcdc3 {
+				/* Powers the running Cortex-A76 CPUs. */
+				regulator-name = "vdd-cpub";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1050000>;
+				regulator-always-on;
+			};
+
+			dcdc4 {
+				regulator-name = "vdd-gpu";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <960000>;
+			};
+
+			reg_dcdc5: dcdc5 {
+				/* Powers the running Cortex-A55 CPUs. */
+				regulator-name = "vdd-cpul";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1050000>;
+				regulator-always-on;
+			};
+
+			dcdc6 {
+				/* DRAM PHY and LPDDR4X/LPDDR5 VDDQ (via RP15). */
+				regulator-name = "vcc-draml";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <600000>;
+				regulator-always-on;
+			};
+
+			dcdc7 {
+				/* DRAM PHY and LPDDR5 VDD2H (VCC-DRAM). */
+				regulator-name = "vcc-dram";
+				regulator-min-microvolt = <1050000>;
+				regulator-max-microvolt = <1120000>;
+				regulator-always-on;
+			};
+
+			reg_dcdc9: dcdc9 {
+				regulator-name = "eldo-input";
+				regulator-min-microvolt = <1240000>;
+				regulator-max-microvolt = <1240000>;
+			};
+
+			dldo1 {
+				/* SoC eFuse supply has no SID regulator consumer. */
+				regulator-name = "vcc-efuse";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			eldo1 {
+				regulator-name = "vdd2l-lpddr";
+				regulator-min-microvolt = <870000>;
+				regulator-max-microvolt = <1120000>;
+				regulator-always-on;
+			};
+
+			eldo6 {
+				/* Standby CPU and USB supply. */
+				regulator-name = "vdd-cpus";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+				regulator-always-on;
+			};
+
+			rtc-ldo {
+				regulator-name = "vcc-rtc";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			reg_swout1: swout1 {
+				regulator-name = "vcc33-lcd";
+			};
+
+			reg_swout2: swout2 {
+				/* VCC-IO to the GPIO headers and microSD. */
+				regulator-name = "vcc-io-card";
+			};
+		};
+	};
+};
+
+&r_pio {
+	/* PL powers the PMIC bus itself; firmware must keep ALDO1 enabled. */
+	vcc-pm-supply = <&reg_aldo1>;
+};
+
+&rtc {
+	clocks = <&r_ccu CLK_BUS_R_RTC>, <&hosc>, <&r_ccu CLK_R_AHB>,
+		 <&osc32k>;
+	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
-- 
2.53.0


