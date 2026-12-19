Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EEE606A687
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cq2HDhRS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIyIkHcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=; b=Cq2HDhRSgFtDVi
	X3t3fZCpTMzlMw4w/9jgMMjfpRzRKyFJfot7ojTq7yIP5Z5yqIi976BQ42c1QIVnR8wK9lRbUoWNB
	FKX7yaLE5GCV54FgbE3UGR1dav80RPreNL91oP/tD42Q2O31r24GOv0XesqVXDc/qmmPKsebrYMRF
	eU+mN5qrhM9Kk3GL7iIIDJqZX75uaRhF0ISklKQx8vRfJi+kOtg5wZifTZzLZ2AOPJbh9Qyw32I3X
	PRFa5z7bf+NXNJOP6pV90py8m89jtzlfRWBH5N2QoRaUt0ULk2p3kaiJOB+mD07a925IyqlLGKBYK
	PvU47mzpTIP0d+j46Ftg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewmL-000000054XO-1xmX;
	Sat, 19 Dec 2026 15:55:25 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlu-000000054JF-37ON
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:55:04 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1242778a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695698; x=1798300498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=kIyIkHclwj24s40LyXDgwojbgbSIDKMytYdgbnVYJAZm7qRt81V/ajKz41dqgZxhhO
         hf2FQwjIqPy8zH70LAAzib8cgshSot6J6NUB24NbFPSjW3Gb6cSGiyCJBrGxw5GWaw7O
         bxhGw2EPPO4y8nvGtcXy7TkfdDwhU9Mogw9E6uEggVx6A6puulBkeBB7IMX3F+ioz5g/
         pQNRRYINYxiDhr/dUXlcaYIVxdyYN8+KaEApcBzx7v0aaNXNefdfcWWKL4DZN5m+d08j
         n7prQFIFQKM650pa06lZpnrE5fPaW4iJZ1dM1gvrwq7DaqSkIsdjNLFZvAe2HkkTo4/s
         58JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695698; x=1798300498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=hqaH5hqvNTN4GEG+6poBYSKlkNKm9+iJiRMAOYQO38tBWVT6g6oMRPTs62fRR8cjTV
         BQgrHN7rBr9bTcM0eU3DrJ0JRxQVuCtTt6LKaYHb6MTU+JOdSmTURsye9oQLSAQmBRfy
         AfQtLzxGO4eVztmqobQWiitSM299Se2PK2dNgksDDuQMGQy64HXo3VefTCNT7UV712Zg
         tXLTBC6WV/OIqX5+IUjlajOy9pORlEGz9zJjNoUxNF1gwgTZO+7XxkCvwiUeeAeyCs7r
         pPYqybMPxJHVVZaPdRDNq4J8sUNYw3b++wZat7Swz4l32ga1B7+dzzNgMwvkKgM3UPbH
         pTpQ==
X-Forwarded-Encrypted: i=1; AL+hErEuaPdGyBHYdMqFYURGy2Cc6EkbOYmlN+3ar8/DUmkRVbmJz2Ql2gGsRSJsxjb/n2Gzq51TgR7QKi3wwe6/IQ6Z@lists.infradead.org
X-Gm-Message-State: AB4q+uFDmDpZRh597wG75kwCDv3a1i+iQ2D2y6a/DUkWrsMFUawuNPLy
	PEwUmupip2I00dHzNCRJG9gCCINF/eXoSMqiJ3JV8SacM1Vh7EhfdxTC
X-Gm-Gg: AZFdTZf19MlDRynlxbEYLu3bDMkbkW7s7cEm3GDtN/rxNCunut2u5AIn7aOQK+OOT6L
	Vo+TsULpCzU+WutzICPvpcw2ZPWzjaS6glvhmv0nXQAll+0V2l1Xa2OVLbI+RtWyL2J5LaoVwbL
	jMf39WUQUQC2qwwoQ7ZvavrhqMErwQKr2ApxlISojgWrO05bH1nArsQ+P2GJ3xHveSHo9Mtvoap
	YoImkDzr4a+QZvc60PlOAcUPJwK/xXX/qdd6+Op/dCt2Lyw7uFYQUFRvLjkAz/MnCydBl3a2aRU
	y4R3Ia/gbxL880d7Q9z6IfUen4XT9J6eZn8M8rtwwrbM3aBKaRdSw6HyLuD3OL4vSqi6o4rqe7M
	BkqbpFMizpN2keY1YJxcZudj0F+zLdX4QHkZPtmMTxXQxkokOvOn9QNYU43WKh30aSTndnoxeAH
	vu6Fp5tc2NVgRaNGIxfOPOAIPPns1j1nrh0RaI29oNUow2J36oXjDPsX7PyDuFbcjxAGfR0ZAPZ
	2Eu28lNw0XrxoVUrPMQ4/V13+rFu1bbRbswZfo7zK8Vb02ihHfRwA8LEw2uFc/o2NFBF0CApVOD
	y9fSWq+NXtzmU+/mY045OfbopbNlNRW5rHyMvwhej9OtLBtCn8bhIm44nRg=
X-Received: by 2002:a17:90b:4ad0:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b9b35f174emr1925245a91.6.1797695697723;
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 5/7] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
Date: Sat, 19 Dec 2026 23:54:03 +0800
Message-ID: <20261219155405.37268-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075459_121483_A4B7A9BB 
X-CRM114-Status: GOOD (  15.90  )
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

Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
SoC and Phytium Pi V3 single-board computer, describing the big.LITTLE
FTC664/FTC310 CPU topology, PSCI, GICv3/ITS with PPI partitions, ARMv8
architected timer, memory node, and PL011 UART console with its fixed
100 MHz clock.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..4605ba7f0fc8 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -28,6 +28,7 @@ subdir-y += mediatek
 subdir-y += microchip
 subdir-y += nuvoton
 subdir-y += nvidia
+subdir-y += phytium
 subdir-y += qcom
 subdir-y += realtek
 subdir-y += renesas
diff --git a/arch/arm64/boot/dts/phytium/Makefile b/arch/arm64/boot/dts/phytium/Makefile
new file mode 100644
index 000000000000..e7d9cbff5710
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v3.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
new file mode 100644
index 000000000000..fbd6915f9266
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V3 (PE2204)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V3";
+	compatible = "phytium,pe2204-phytiumpi-v3", "phytium,pe2204";
+
+	aliases {
+		serial1 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial1:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		/* Populated by bootloader via standard FDT memory fixup */
+		reg = <0x0 0x80000000 0x0 0x0>;
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 000000000000..aecf8d3cfd2e
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Include for Phytium PE2204 SoC family
+ *
+ * Copyright (c) 2021-2024 Phytium Technology Co., Ltd.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	sysclk_100mhz: clock-100mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu_b0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu_b1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu_l0>;
+				};
+
+				core1 {
+					cpu = <&cpu_l1>;
+				};
+			};
+		};
+
+		cpu_b0: cpu@0 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b0>;
+		};
+
+		cpu_b1: cpu@100 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b1>;
+		};
+
+		cpu_l0: cpu@200 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		cpu_l1: cpu@201 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x201>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		l2_b0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_b1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_little: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-line-size = <64>;
+			cache-sets = <256>;
+		};
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		dma-coherent;
+
+		uart0: serial@2800c000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800c000 0x0 0x1000>;
+			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart1: serial@2800d000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800d000 0x0 0x1000>;
+			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart2: serial@2800e000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800e000 0x0 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart3: serial@2800f000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800f000 0x0 0x1000>;
+			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@30800000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;
+			ranges;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <4>;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			its: msi-controller@30820000 {
+				compatible = "arm,gic-v3-its";
+				reg = <0x0 0x30820000 0x0 0x20000>;
+				msi-controller;
+				#msi-cells = <1>;
+			};
+
+			ppi-partitions {
+				ppi_partition0: interrupt-partition-0 {
+					affinity = <&cpu_l0>, <&cpu_l1>;
+				};
+
+				ppi_partition1: interrupt-partition-1 {
+					affinity = <&cpu_b0>, <&cpu_b1>;
+				};
+			};
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
-- 
2.54.0 (Apple Git-157)


