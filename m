Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173E06097314
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kWkTv4nC;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=g0D8S8cs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4a4+eP6uADg7HwSMTQB/8cx3Q8GmCD4zrMPzn0OMins=; b=kWkTv4nCU+zFqr
	GmdNuSkHc9Vwx0EY0HMG4Hr9HrXgi5JRK+8kxpmYEka1IMl7xoXZM7vS2NWkkkLCRLfS/HP1Q7TOT
	jE6Jgq9WFH5qaV7qPLEdHHGF74oEi2hQAKL5km6MZIDnIdjN0fZeWa4NR9dJ3+z2s8H4tKtl/tktj
	8o45AukOsWLYMTKrvOvCIW/2X2wFA1kls00lTBSc2POY5OcDJN6sLd8fyzIBGHStJcdZrPEqum3oH
	k+lg2YeGo37tBs5Xc1aIyFQgs/Y/v4VxGCGyuKWiYv6PTzwe8eZjBr2uOWWZjPFPZveCOjGeZKYKn
	H+ITjdFdMhOF/cdZglIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhh9-00000008soc-0BEt;
	Mon, 21 Dec 2026 18:01:11 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhh4-00000008slE-3huH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:01:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4a4+eP6uADg7HwSMTQB/8cx3Q8GmCD4zrMPzn0OMins=; b=g0D8S8csSci7ZjkPzLEfbyGsqV
	HrB5ZrQ8JJNSSHHnGDIyoiTq0vbauoes7jNmk96PRr6v+jlyJpWJEknU7Q4aIb0HhKPCyWgKGlLwq
	cPnLWXaNxHkoEq10Q62tht09rsW+Zuw+evq9LQ4aTgbierMETQgkVM2ZcYjwCYaTsgZdho0bK2ezP
	QOFh6EkMSTPb/4ENXmCZMZkMcqBxIJMFDinL+4nzixSMe2/D/SiZWl5HD/VeolULhQAr1kpaFigeN
	KRYUbDVjRvSpaJ901uGfgzlb3QNWxVR6gCHhjwZhrJhz7OAu0Do1RWwf6Mkv17GREsOkYig8VpZ5n
	FL4UL1MA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhh0-000uWl-1n;
	Mon, 21 Dec 2026 18:01:02 +0000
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
Subject: [PATCH v3 3/4] arm64: dts: mstar: add the M7642 SoC
Date: Tue, 22 Dec 2026 01:59:41 +0800
Message-ID: <20261221175942.4-4-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221175942.4-1-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_100106_964637_ED9465F2 
X-CRM114-Status: GOOD (  17.68  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MStar M7642 is a TV SoC that MediaTek markets as the MT9652: four
Cortex-A73 cores, a GIC-400, the ARMv8 architected timer and an 8250
UART with an eight-byte register stride, plus the 12 MHz crystal and
the watchdog, which uses the existing mstar,msc313e-wdt compatible.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 MAINTAINERS                          |  6 ++
 arch/arm64/Kconfig.platforms         | 12 ++++
 arch/arm64/boot/dts/Makefile         |  1 +
 arch/arm64/boot/dts/mstar/Makefile   |  1 +
 arch/arm64/boot/dts/mstar/m7642.dtsi | 94 ++++++++++++++++++++++++++++
 5 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465a4..76a069bc5e2d 100644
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
index c52dc955df5f..31a7e6ae5c98 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -309,6 +309,18 @@ config ARCH_MA35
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
index 000000000000..7e9c623d3273
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642.dtsi
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * MStar m7642, marketed by MediaTek as the MT9652.
+ *
+ * UART0 on this SoC has an eight-byte register stride, which reg-shift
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
+		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>;
+	};
+
+	/* The 12 MHz crystal. */
+	xtal: clock-12m {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <12000000>;
+		clock-output-names = "xtal";
+	};
+
+	watchdog: watchdog@1f006000 {
+		compatible = "mstar,msc313e-wdt";
+		reg = <0x0 0x1f006000 0x0 0x40>;
+		clocks = <&xtal>;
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

