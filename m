Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3600B606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JzmPeQiO;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=PBkKmcum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KgZD3SCU5hCwZ2oucxbIPxBbWX7+UZ5TfX/AyuQ3k0=; b=JzmPeQiOoBJpqO
	h5da2THHfegpUQos+3u+qiYpqW3siMl2wNQCKFXCSF/6hXufRysPjApmRGJYY4h+LI3s7tE+rPnRI
	e5aWiRr/A/SPw+p+dQt/iWcKX1WDx7DRZoSNaim6J3TkFqHwcy5ieDku05TuGlBqymODce7ZlvzWW
	F2/8zS+lU4QXivKZG8D5nEqZINBsPkd4vGHfC490wxKQk67cTu9uTzhLig8kouOBfcrwIAgM1KqeS
	I3Qv2tkjAEZWCjTwue6fH0aBYXmG0xuHUpZxLYxOrTJ8jRmCMtk5VfWhopJUU/ey1FvyzhA/w7OXV
	8vhwaVKeqX31z1oYo61A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbn-0000000F6Yu-409v;
	Thu, 10 Dec 2026 12:50:51 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbd-0000000F6S8-3e92
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4KgZD3SCU5hCwZ2oucxbIPxBbWX7+UZ5TfX/AyuQ3k0=; b=PBkKmcum0OxQDNAGLMGgmGbBj0
	bCS5DZYz3w3PouvbgRHWEiSZM46/UN3zxqbEc+HF53o6sOfcsc8Jq2RDjetKFsW4XSQzZw0PHVnOy
	eneKwW9QxCJBANnb0v6u8mMyaUgMtPwR7gF0PNuXzRUa8cWuTiL7SPGMvSEIDNFREmwtXyXxmd+R2
	oKUOQVWCQsdWDG878fcLQadZqw5TRVpLfllA8r1fwzbXtWwi4HENo72hQLIUPSdC6Jz496MSK0+ib
	Gk8S7J9wIRWIs0qcQHxCI0yQkl/ZkpUUM1R1EqN+6xeKWL+JW2uQ43AiZm1yZMVzu64M0rJtZuJ4M
	2blflF3A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbW-000XdB-31;
	Thu, 10 Dec 2026 12:50:35 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] arm64: dts: mstar: add the M7642 SoC
Date: Thu, 10 Dec 2026 20:49:59 +0800
Message-ID: <20261210125000.7-4-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045041_947771_EF6F3A40 
X-CRM114-Status: GOOD (  18.09  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The m7642 is a TV SoC that MediaTek markets as the MT9652: four
Cortex-A73 cores, a GIC-400, the ARMv8 architected timer and an 8250
UART with an eight-byte register stride, plus the 12 MHz crystal, the
eMMC PLL and the watchdog, whose drivers are on the list separately.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 MAINTAINERS                          |   6 ++
 arch/arm64/Kconfig.platforms         |  12 +++
 arch/arm64/boot/dts/Makefile         |   1 +
 arch/arm64/boot/dts/mstar/Makefile   |   1 +
 arch/arm64/boot/dts/mstar/m7642.dtsi | 109 +++++++++++++++++++++++++++
 5 files changed, 129 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..68e610d6d262 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3340,6 +3340,12 @@ F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h
 
+ARM/MSTAR ARM64 TV SoC SUPPORT
+M:	Emfox Zhou <emfox@debian.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	arch/arm64/boot/dts/mstar/
+
 ARM/NOMADIK/Ux500 ARCHITECTURES
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..8c7fda8c7586 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -308,6 +308,18 @@ config ARCH_MA35
 	help
 	  This enables support for the ARMv8 based Nuvoton MA35 series SoCs.
 
+config ARCH_MSTAR
+	bool "MStar TV SoCs"
+	help
+	  This enables support for MStar TV SoCs, now part of MediaTek.
+
+	  These are arm64 television SoCs with Cortex-A73 cores and the usual
+	  ARM peripherals: a GIC-400, the architected timer and 8250 UARTs
+	  behind a register window with an eight-byte stride.
+
+	  Currently covers the m7642, which MediaTek markets as the MT9652,
+	  and the boards built on it.
+
 config ARCH_NPCM
 	bool "Nuvoton NPCM Architecture"
 	select PINCTRL
diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..249fa47789f1 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -26,6 +26,7 @@ subdir-y += lg
 subdir-y += marvell
 subdir-y += mediatek
 subdir-y += microchip
+subdir-y += mstar
 subdir-y += nuvoton
 subdir-y += nvidia
 subdir-y += qcom
diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
new file mode 100644
index 000000000000..f66554cd5c45
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -0,0 +1 @@
+# SPDX-License-Identifier: GPL-2.0
diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/mstar/m7642.dtsi
new file mode 100644
index 000000000000..8901e5712cb8
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642.dtsi
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * MStar m7642, marketed by MediaTek as the MT9652.
+ *
+ * The UARTs on this SoC have an eight-byte register stride, which reg-shift
+ * describes below.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "mstar,m7642";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x0>;
+			enable-method = "psci";
+		};
+
+		cpu1: cpu@1 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x1>;
+			enable-method = "psci";
+		};
+
+		cpu2: cpu@2 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x2>;
+			enable-method = "psci";
+		};
+
+		cpu3: cpu@3 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x3>;
+			enable-method = "psci";
+		};
+	};
+
+	gic: interrupt-controller@16001000 {
+		compatible = "arm,gic-400";
+		reg = <0x0 0x16001000 0x0 0x1000>,	/* GICD */
+		      <0x0 0x16002000 0x0 0x2000>;	/* GICC */
+		interrupt-controller;
+		#interrupt-cells = <3>;
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		clocks = <&xtal>;
+		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>;
+	};
+
+	/* The 12 MHz crystal the PLL and the watchdog count. */
+	xtal: oscillator {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <12000000>;
+		clock-output-names = "xtal";
+	};
+
+	watchdog: watchdog@1f006000 {
+		compatible = "mstar,m7642-wdt";
+		reg = <0x0 0x1f006000 0x0 0x40>;
+		clocks = <&xtal>;
+	};
+
+	/*
+	 * Programmed from a table of 16 enumerated settings, so only those rates
+	 * are available; the gate lives in CLKGEN0, hence the second range.
+	 */
+	emmc_pll: emmc-pll@1f247e00 {
+		compatible = "mstar,m7642-emmc-pll";
+		reg = <0x0 0x1f247e00 0x0 0x100>,
+		      <0x0 0x1f201790 0x0 0x4>;
+		reg-names = "pll", "gate";
+		clocks = <&xtal>;
+		clock-names = "ref";
+		#clock-cells = <0>;
+	};
+
+	uart0: serial@1f201300 {
+		compatible = "ns16550a";
+		reg = <0x0 0x1f201300 0x0 0x100>;
+		clock-frequency = <123000000>;
+		reg-shift = <3>;
+		reg-io-width = <4>;
+		interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+		status = "disabled";
+	};
+};

