Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32109606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TQ71Y6VG;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=em0k4vlh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=pP59tx/h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=TQ71Y6VGrNjpKk
	M32un+jwV3LYeHuYf9SwVpJazOcD84FN095xUfBUlZQrOON55g93lrLv7wnRm4WmIjUX7FgDdyTKZ
	ONavKMSh7he8a66czBjk41gOoRKMkjHrzHPj1efrGtYA/A3yN6DV9IyELR3UprS2U/epKNkcfpybV
	DS/Rn42ci/02yE7vU0jvrvOaNcAv1RBpZXSuDPgTK+rKi8X8pd6AOwu/VCGExYyTzFf7nKxY7rLeF
	hvyL6r0kdjzU59fAimluDmA7s9JJUrmYc3h/V/OF0GUl6AMnzH6kjFrChNds5tU7mI8ybYbA6Quv7
	CpQK/06qL2CEgXQI0weQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rf-0000000FAHA-3CtG;
	Thu, 03 Dec 2026 15:36:55 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rc-0000000FADg-1mJr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:36:53 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id AD67413802D1
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 10:36:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 03 Dec 2026 10:36:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312211; x=
	1796315811; bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=e
	m0k4vlhXaIONT/aBoI8Rcy60lYIosiislqjB0ikH9n/ap1liaOoCMJPEK/JY8HsE
	fPipIhqibUZFKTDi5RjaNub1dXFGbmW9syug3jXltVrB6APLk4ILnEWOzbAmPySD
	boWj1pZGfTAcfSd/xis6Ffx81OpQDtBaafjJxYz3n6ZARmg3xYGEHzzvoamw9bbh
	qtZ45HGY4zGP9KaGLpp7LaPAHkwgYY6zPZLDbBKvDXVuKWI4H8NP+rNir2E2gApZ
	DXuMxpyhQjKrjJRdYgv8FtQJEvb3yWSio3+HwkVs1KSNvTmCVlw+Bd/n95COlVKP
	9xj0UkdBIWpa0rH9DcrWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312211; x=1796315811; bh=M
	BoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=pP59tx/hjVBaqLoaR
	kbb7RdLSv+mFb86QSLWc9qc5DaXSA/PA+UuT4yuC3MOQ9B2TyUMZFSBJfiHfY2K0
	9YDHNFeAQNuVz52cII1LdRNHCO0BzAUS3ZBl8VpMs/UopJleGTgG9FIMB9Cuarsz
	9Ndkjrw02nRIMU7017VSWB5JxXgjavmTPIWc3u/svcNy1lBllwZcA9L+D5a5a7Ww
	3dYPxgug9ee/V/ykfidwzWh3pairkcnH347UKcWyr9o5hSOm/KRzzsqZuQpLx0RU
	qLMhudHz8B3j5tJXKHaTtbhJYBR4TDn9PgG9KfjPoq2eTiqmJkB1/vOLvqxDjyu3
	/u5ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312211; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:CpmsxYIdZ7emH/BrPyV1qE2DW4JNAslZ3Yjey4NM1GOOgvv
	crEGZX2q6KCTXDLcWK+3HBeiIZMdGdmO4nSfo975l+mTnZeXEOfF4uLmaiWgbj/s
	+9KMXjvfN+utvUOB+ngNGp+0w4kUvVqPJnNnbosoHR+3S69cpTRlQcKyKO0LvPCa
	574mvQLNcchccl5K9tiW6sYmISiCYuiCxbWQXeHW9UbLL1Z50gBR0jKU6/ZmC1aY
	+5r1s+836LIYwsu2FBJi9Rgqhecq3otX8FjOcsB4ozrS5z0Ie5oG3sZape/niK5P
	J2sqANDd3AaFBei6b86HmHZMON+wQQcZRzRPJxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JKqO/BorAf2SYu54X/63Q1mG2Mopl2ZiRqI44ZoQpHI=:bLSf1S3ZIXGiWcfcdfFitRqzrXsAUYRKJyqAMuWm/ek=;
X-ME-Sender: <xms:k4wRaxtHuk2S2SmzNEnYTXuFKR2cmse9Ctoi9d0EAsU7QduI8IZSfA>
    <xme:k4wRa6DHNAnSVRFs1ySpmhtPODCrumUdvpcb1vPDx01GWgX3rOXw4VOEFVR-OoCPn
    v5sVEJOYmKibTAyaj-9Pb1MdE9TWjxuNQnIAvoQDslBIWWKnAB0EQ>
X-ME-Received: <xmr:k4wRa5FSzgDuPejtP8PpeRHD1LLECLbjM6WPFzXKweeNJRGJsjNnLUMx_po>
X-ME-Proxy-Cause: dmFkZTGRcEK4TgfhgJHAsbVy7Z/CQJJytXsil0IKgnvSstT6zR0l+THGB8ooiWfwXF2LuJ
    toQ//OTlslHb90D44zcaLqQaFFJj6MB7YG+fBzy9ZCBpnyznBDvtELQy85PjQRyqb2Nqky
    kAOxlXhis1etiZnVcAEifIi030FpR1XSPt+ZujusDEeYlLXhYk6REAIhSKEH2dpT8zQ6lH
    NbHiHVMiT+sMtucSEoWyjyHLq2fCw/4/nYqq+j0YcuZBT/rU/+vEusO7CifW0CRe19TzNP
    SO6JMHKqmbWb1Gk2ZFoa8reEvJtEHymSpz8BCExWCOQvdB07mkFjsGmTDuxQLZm65zzUG3
    etxxUuS6MIc3z/NrnvNDoBRFCz+K8d2TwJtSm27+7Sly/I7Ltu3BTIFEWExUoiigeSIZ2x
    C4x2Ddvsq71kxhW7XSmxhEb2CE8LJwWhlLIiIOP9TlcBUlawbQbsvKmpoEOjfRjaiEpPiP
    9iXwW/WMbP1/PSCCB/+OJnw+GhzllW11iWBwhIzc/sds9LEJoMhKS6kFFg6utXezyWLIxb
    4LqYOH9jkqV2bB8lYc2bNKb29XQQbwku3306TLXhqCLpOFE3qQe9L9TTqfp6SbmWkdbV/j
    8Dg6J6ZWHb74rfHBLlcV+QNGnPYNBGDzJa2Nlfk1VpIPQB4Gpq3w/SDhX2Uw
X-ME-Proxy: <xmx:k4wRa6vtk9K3CnC0RCHqgkHGjErq1J4VDK30v9E25Tzrinp1Hlqchg>
    <xmx:k4wRa_lk4zbeNXkEeDW212GZVaXTZz0teu9v_rsNaiKTQVfielfz3g>
    <xmx:k4wRa9PISjanJX2AETuhfgdAyWvQP72-fYoEqgN7EQHnQ_V9taSQdA>
    <xmx:k4wRa7yzjxfP0Tru-DP5JmWq_ZS3PkevwXdDAfwB5C5Bgw2n3MJngw>
    <xmx:k4wRa1CRtnkUYRV_99XKF7zTIQgm4nRP3Yg2k3qwxkajc36M_QECcgo8>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:46 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v3 3/4] arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
Date: Thu,  3 Dec 2026 23:34:39 +0800
Message-ID: <8b9fdf355b46f68acc49312fdd84132ed5103cc9.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073652_528044_5CFB566E 
X-CRM114-Status: GOOD (  15.59  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the shared Cortex-A9 CPU, interrupt controller, timers and
UART0. The NT98560 uses board-specific external DRAM. The NT98562
integrates 64 MiB of DDR2L. The pin-compatible NT98566 reuses its
description with 128 MiB of DDR3.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                            |  1 +
 arch/arm/boot/dts/Makefile             |  1 +
 arch/arm/boot/dts/novatek/Makefile     |  1 +
 arch/arm/boot/dts/novatek/nt98560.dtsi |  7 +++
 arch/arm/boot/dts/novatek/nt98562.dtsi | 12 +++++
 arch/arm/boot/dts/novatek/nt98566.dtsi | 11 ++++
 arch/arm/boot/dts/novatek/nt9856x.dtsi | 75 ++++++++++++++++++++++++++
 7 files changed, 108 insertions(+)
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/nt98560.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98562.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98566.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt9856x.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 42951d66a72c..5351cdc60447 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3374,6 +3374,7 @@ M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/boot/dts/novatek/
 F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
diff --git a/arch/arm/boot/dts/Makefile b/arch/arm/boot/dts/Makefile
index 28fba538d552..5165111e82f9 100644
--- a/arch/arm/boot/dts/Makefile
+++ b/arch/arm/boot/dts/Makefile
@@ -20,6 +20,7 @@ subdir-y += marvell
 subdir-y += mediatek
 subdir-y += microchip
 subdir-y += moxa
+subdir-y += novatek
 subdir-y += nspire
 subdir-y += nuvoton
 subdir-y += nvidia
diff --git a/arch/arm/boot/dts/novatek/Makefile b/arch/arm/boot/dts/novatek/Makefile
new file mode 100644
index 000000000000..a4e40e534e6a
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/Makefile
@@ -0,0 +1 @@
+# SPDX-License-Identifier: GPL-2.0-only
diff --git a/arch/arm/boot/dts/novatek/nt98560.dtsi b/arch/arm/boot/dts/novatek/nt98560.dtsi
new file mode 100644
index 000000000000..ee59c9a964f7
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98560.dtsi
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt9856x.dtsi"
+
+/ {
+	compatible = "novatek,nt98560";
+};
diff --git a/arch/arm/boot/dts/novatek/nt98562.dtsi b/arch/arm/boot/dts/novatek/nt98562.dtsi
new file mode 100644
index 000000000000..7f65ecb975a6
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98562.dtsi
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt9856x.dtsi"
+
+/ {
+	compatible = "novatek,nt98562";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x04000000>;
+	};
+};
diff --git a/arch/arm/boot/dts/novatek/nt98566.dtsi b/arch/arm/boot/dts/novatek/nt98566.dtsi
new file mode 100644
index 000000000000..58bafdb37ec0
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98566.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt98562.dtsi"
+
+/ {
+	compatible = "novatek,nt98566";
+
+	memory@0 {
+		reg = <0x0 0x08000000>;
+	};
+};
diff --git a/arch/arm/boot/dts/novatek/nt9856x.dtsi b/arch/arm/boot/dts/novatek/nt9856x.dtsi
new file mode 100644
index 000000000000..c2f1876ab595
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt9856x.dtsi
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	interrupt-parent = <&gic>;
+
+	periph_clk: clock-periph {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <120000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <0>;
+			next-level-cache = <&l2>;
+		};
+	};
+
+	pmu {
+		compatible = "arm,cortex-a9-pmu";
+		interrupts = <GIC_SPI 112 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-affinity = <&cpu0>;
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		uart0: serial@f0290000 {
+			compatible = "ns16550a";
+			reg = <0xf0290000 0x1000>;
+			clock-frequency = <24000000>;
+			interrupts = <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
+			reg-io-width = <4>;
+			reg-shift = <2>;
+
+			status = "disabled";
+		};
+
+		timer@ffd00200 {
+			compatible = "arm,cortex-a9-global-timer";
+			reg = <0xffd00200 0x20>;
+			clocks = <&periph_clk>;
+			interrupts = <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_EDGE_RISING)>;
+		};
+
+		gic: interrupt-controller@ffd01000 {
+			compatible = "arm,cortex-a9-gic";
+			reg = <0xffd01000 0x1000>,
+			      <0xffd00100 0x100>;
+			#address-cells = <0>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+		};
+
+		l2: cache-controller@ffe00000 {
+			compatible = "arm,pl310-cache";
+			reg = <0xffe00000 0x1000>;
+			cache-level = <2>;
+			cache-unified;
+		};
+	};
+};

