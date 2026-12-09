Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277BA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jt9bRRJm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3OSgqRz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=; b=Jt9bRRJmXGbh6UlIo+qW+jgjmP
	8VvFrqruU3Ax/2VkpGHsz5TWtB8k8iivV6JR4VJ4/t4Ojysq9Rhzyv9gBLzEGQ4+lNr2QCrAwugVi
	Riyj9SUx+hJWE54i2+c9nCzcPL+uhpTK98v03o+zHMlWTWmsmsf+aCNo/W7BBmPIpdUiwpEnuq1i6
	lIidLDR6/ua1RgngrSxgeyiKIIvEPWdiU9Zqbb2J7BtynzFIR8aRq5zbUMdLAno4M/ripcBnkl6W2
	+mVwODbXMXY7FQp8BheyW3gPD1SIDpbTYfX/cM5+ZJY5kZT6+05ocu8Ze7tWGSwzcbfsngEOPzRTT
	r7aeklgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBx-0000000D3wl-05X4;
	Wed, 09 Dec 2026 19:19:05 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBl-0000000D3hd-1II5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:54 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1149760e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843931; x=1797448731; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=;
        b=W3OSgqRzDnpSXth1iNrAqz39jvyu6VDg95ATkdLPCnE7IolfptjSde5xLouINwOLPG
         bUjEkyVQ2iuB77Sa5l6S2XDVqcntTCUW+s5wV5BKmoMldvvEaJTywxHUDXyIxbdyS5Z6
         jULyuXN5FOCQj99td86bgnVw0wdw+cjQptbwoasVRxE3gkJQHyt6xGmW+mfC9ME97RYE
         QIHlK6T6LWd3UeyFFYlyN3L9ybqA/toT83t86zCmB0CzdJ1RMtODJjE2tPpuOry3Uumc
         w1UHbqflB0mVj09pWtx1yeBm1zfQU4le0xRl5zQaJMiD39MgWmBeY/1sE/FBGbEUiGN8
         kWWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843931; x=1797448731;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=;
        b=uJnENFFGwRx2AaJ9KR9gAincQkkOhi5Qm2KDdtKArjL5InIt41SKnJQY9/H0xICQT6
         xPulj/2IM65MNJfsTy1mRX8lz+iXlX8nPROOFr+yIagOyj+M1IQHn5RBTrCy88RzFnwu
         WBQX4CtPL+NwEFrShMiePc9bjdVJfHyozoSEn5dHxK+yCMs+ocfq6hOLbQViiHEfBBeO
         ZVXkIUJF4Hu2EWf1qNsDMjFJRZ/yElVSa+EE1NWDmwziC0rAoVfx34vQDb/ujpffBBWo
         xdsODg3kWMKy1gI/ImHN4pvFqJcKH8MDwB6d19Gv4EbKydKJoMI7X+wsexZEBciM//hm
         G/FA==
X-Forwarded-Encrypted: i=1; AL+hErFVHaoKuZfj8rOXTa5mlRQZvGSvFVajrxopt+ewcMXR2CvNOj99f/sP3WM15dtfLmo7ZFkgaNKNn9DWL2d2d6P8@lists.infradead.org
X-Gm-Message-State: AB4q+uFdK3eo2ImSN1JgOUVZQcSNbJl5T6O7qu5xtmx/ek4tEQHugQf4
	LSXSnJEaF1NFXWScMqJJPmgHhFm40SF5YxCAhUJZcnOVP3Uo66VeNHAN
X-Gm-Gg: AZFdTZdSD1DGbB8X47S/2qYbKnIANaov2WYjm7foiVlDVuusCEE5lfX2PC5JWn0soBo
	DjkjTSpL5PVSCrw8inZDA6XoXUuwg0wQUw2eie9SIs9Ri2mFwLXfeBkNiSGdDzfZHqIQk0e7xa4
	nT1nX45VWo0REVWOt68pw+cJpLhqRJzNPxJT7Cd3I5s+b0bnxBt038ahuZt4MyFFUah3Lk5qEZr
	lqJMElHhcSFWpQKM3SjZzKAdxLN7VepCUMWjuYVqFa6H9JfOY0PTaF7wgd9/stF8ADKzxKkABLA
	vFIcYaSUM8WfLxOypOg5Jw92TN5rHZoeI5aNktbCG6JgBfbJ9bWJH6A6X0p+tQnUYD8LhjDKuqC
	slxGA8iVxQL38UycZUxo79sUk9p6GnggED78rQHEofiFmWuOKwo0CDjijcdbClWcwdwHL8UQCPa
	1K2JSTBqPFfJu9U5Rc+ye9W1rFV4BQU7kiNEUeptFmBMozunC9eF1nwgLPoPk2jvzmOMcYOY9rx
	M8+5f94xQseaahRh91RszD7L0ae0BV9/f7HbQ6Cb3yCWYplRZbTcwp9PVD7EFv8nZQ0aHMO3Qzu
	zf9GjGHhMM2zV+XOmAb+wDaVn5XUjM7G7usOSUmDszzephLFoE4H0F8=
X-Received: by 2002:a05:6512:3502:b0:5c1:56a1:9549 with SMTP id 2adb3069b0e04-5c3b4b2c956mr878204e87.11.1796843930996;
        Wed, 09 Dec 2026 11:18:50 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45c30f0sm741581e87.46.2026.12.09.11.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:50 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 08/10] ARM: dts: cortina: Add CS7542 SoC and Securifi
 Almond+ board
Message-ID: <20261209-cs75xx-platform-v10-8-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111853_391848_E5815CEF 
X-CRM114-Status: GOOD (  19.44  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a minimal description of the Cortina Systems CS7542 SoC: the two
Cortex-A9 cores, SCU, GIC, global timer, private timer and watchdog,
PL310 L2 cache controller and the four on-chip UARTs.

The peripheral clock (APB) runs at 100, 150 or 170 MHz depending on the
boot strap pins. Until there is a driver for the global control block
that reads the straps, model it as a fixed clock whose rate is provided
by the board.

The Securifi Almond+ is a touchscreen Wi-Fi router with 512 MiB of DDR3,
512 MiB of NAND flash, a QCA8337 switch, QCA9880 and AR9580 Wi-Fi and an
ASM1042 USB 3.0 controller behind the SoC PCIe root ports. For now,
describe the memory and the console UART, and reserve the top 64 MiB
of RAM which the vendor firmware hands to the packet engine queue
manager.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/boot/dts/Makefile                    |   1 +
 arch/arm/boot/dts/cortina/Makefile            |   3 +
 .../cortina/cs7542-securifi-almondplus.dts    |  46 +++++++
 arch/arm/boot/dts/cortina/cs7542.dtsi         | 127 ++++++++++++++++++
 4 files changed, 177 insertions(+)
 create mode 100644 arch/arm/boot/dts/cortina/Makefile
 create mode 100644 arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
 create mode 100644 arch/arm/boot/dts/cortina/cs7542.dtsi

diff --git a/arch/arm/boot/dts/Makefile b/arch/arm/boot/dts/Makefile
index 28fba538d552..cf4433001dda 100644
--- a/arch/arm/boot/dts/Makefile
+++ b/arch/arm/boot/dts/Makefile
@@ -12,6 +12,7 @@ subdir-y += broadcom
 subdir-y += calxeda
 subdir-y += cirrus
 subdir-y += cnxt
+subdir-y += cortina
 subdir-y += gemini
 subdir-y += hisilicon
 subdir-y += hpe
diff --git a/arch/arm/boot/dts/cortina/Makefile b/arch/arm/boot/dts/cortina/Makefile
new file mode 100644
index 000000000000..93be6c9aedfb
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_CORTINA_ACCESS) += \
+	cs7542-securifi-almondplus.dtb
diff --git a/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts b/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
new file mode 100644
index 000000000000..e3152fd1dbf4
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree Source for the Securifi Almond+ router
+ */
+
+/dts-v1/;
+
+#include "cs7542.dtsi"
+
+/ {
+	model = "Securifi Almond+";
+	compatible = "securifi,almondplus", "cortina,cs7542";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		/* Reserved for the packet engine queue manager */
+		qm-buffer@1c000000 {
+			reg = <0x1c000000 0x4000000>;
+			no-map;
+		};
+	};
+};
+
+&apb_clk {
+	clock-frequency = <150000000>;
+};
+
+&uart0 {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/cortina/cs7542.dtsi b/arch/arm/boot/dts/cortina/cs7542.dtsi
new file mode 100644
index 000000000000..29b0b7da8667
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/cs7542.dtsi
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree Source for the Cortina Systems CS7542 SoC
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	interrupt-parent = <&gic>;
+
+	/* Rate is selected by the boot strap pins, set by the board */
+	apb_clk: clock-apb {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "apb";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <0>;
+			next-level-cache = <&l2>;
+		};
+
+		cpu@1 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <1>;
+			enable-method = "cortina,cs7542-smp";
+			cpu-release-addr = <0 0xf00000b8>;
+			next-level-cache = <&l2>;
+		};
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		uart0: serial@f0070110 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070110 0x30>;
+			interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart1: serial@f0070140 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070140 0x30>;
+			interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart2: serial@f0070170 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070170 0x30>;
+			interrupts = <GIC_SPI 8 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart3: serial@f00701a0 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf00701a0 0x30>;
+			interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		l2: cache-controller@f5010000 {
+			compatible = "arm,pl310-cache";
+			reg = <0xf5010000 0x1000>;
+			cache-unified;
+			cache-level = <2>;
+			arm,shared-override;
+			arm,tag-latency = <1 1 1>;
+			arm,data-latency = <1 1 2>;
+		};
+
+		scu@f8000000 {
+			compatible = "arm,cortex-a9-scu";
+			reg = <0xf8000000 0x100>;
+		};
+
+		timer@f8000200 {
+			compatible = "arm,cortex-a9-global-timer";
+			reg = <0xf8000200 0x20>;
+			interrupts = <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		timer@f8000600 {
+			compatible = "arm,cortex-a9-twd-timer";
+			reg = <0xf8000600 0x20>;
+			interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		watchdog@f8000620 {
+			compatible = "arm,cortex-a9-twd-wdt";
+			reg = <0xf8000620 0x20>;
+			interrupts = <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		gic: interrupt-controller@f8001000 {
+			compatible = "arm,cortex-a9-gic";
+			reg = <0xf8001000 0x1000>,
+			      <0xf8000100 0x100>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+		};
+	};
+};

