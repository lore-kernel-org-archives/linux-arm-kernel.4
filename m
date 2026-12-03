Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B704606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n9Ffbtwf;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=f7tcRBI2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QSwgAHVk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=n9FfbtwfPsL3tD
	Jyr61SLeI5mt5b3eieKGXVRqY2idYkbOVtAM6UteLo2+J3t17XZjzKRx85CBXma+y49gWT1vt03yo
	1UeLaJqCjeeCebMLQwKpm8IghQdg5WfkP8/dkRlpwOzw5UBp6cPETe4e5+QPtxCqZijAzZCTD9N4K
	DKoVMmfrDqvmPsJ7iRn0vC2hFfiYPmet/tb78dVEgbMkbTaJBirY4ihZjv2NjDNn0XBx5EcX/VmiK
	G+W4WLnOKvepbgJcPHPrAmLCax6JvzUOM4ZjTjLR94nmNwKTFIyYkwiVuE+Hb/1Vq7kmWJga3kYCV
	bD1IGE1Q98mpO1vgtKJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89z-0000000F0wj-1aUC;
	Thu, 03 Dec 2026 14:51:47 +0000
Received: from flow-a7-smtp.messagingengine.com ([103.168.172.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89u-0000000F0tH-1hLM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:51:43 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id A898A138030C
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 09:51:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 03 Dec 2026 09:51:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796309501; x=
	1796313101; bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=f
	7tcRBI2oceKxvk4fKCCUjncVRFnpclmkrvLhrCwpJETfnt1JjA5kBGS92RsPpw8c
	mTVQYXtxCXXqr3X+qNs4e1oXs3MRiDNAYqMN40/wFj+o8MdzVgpAeTTrqv4vQiB6
	qOVp6ThckpnJ7hggVezyqTEmSus/lkj22QDTUphAhM8P3GR+YLOWnJfoF2kcbgzV
	22UFUmWyrAWYDehrOa5b5K6/SMiDemFywGBPqFEP/HIH7NJQswSGCPmbnQGFzxfZ
	nItq2kJdyVUpQ94wfjC70innEmij+FEwVTuDUiFxy7iwAtq+ywvufb4VCJigCnIm
	QS+29y3rQSP/IRHGa8ZGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796309501; x=1796313101; bh=M
	BoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=QSwgAHVknwROUNQQE
	gmoA4DsBl4dcEv1+m0KAsa+ap1WUHW1QGKrk42NxQJtFu1ZwGPGOKq0js5qHkcQ4
	fEhCPrbzSUQJhiYRk1JCpEjdx2d5ke8rS3bxvkfM7jqjVAENeNfojs8Epnj0xWyD
	jSRuHbS+9TD6BG08sVCTXD8qmMPssqXEBb+FGHYd8cwwf6YVtoe6pw5wo1+vPUcX
	XmS1xuB4bftjzPQvdSlit+DnOxqQmmek2xx1iVLriZjF0aVldviaZzx/OmIt+kWy
	ZOxkp/RZB3AxuYtZTAV5gN5T6vBFyomyvJ+eICgmVmn9C4CBMtlsHesxt4HeEm+B
	GGnXg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309501; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:QKvmm12IXPUebv77sBDlDxC5kdMuWZjN4UIZaJyintMKEqs
	htrbv621M/maN88kFmJl7bMwJRT2SnpaRByBbpsEbZi+8YQSOcOriUmHUfNbZTOb
	7Bm1oc01gMO7+fnT4DhzVP23gP03VeN3Ks5ts2EYoaVNeVzZoTM5FmDiWUmjaCEi
	2XIpYpbSF8Z60QFrvw9mXbYrRF65vZpDnH7HoBKOsimWQHOaeoQvqFgQTZEhF+MY
	tJZHtxoZuW42NnJZIyP4subo3izEeALq8/LJpQ35Lh+OzP1vmQ9WKbGlg9yMS1Y0
	Qhs3wj18Z2LwntlkZ/ESgaZGN1pTYmdYS2JK53g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:skjYcV0DI9/n5XWXxbAPGnTYKyvth79LpCTN3eIJuPQ=:bLSf1S3ZIXGiWcfcdfFitRqzrXsAUYRKJyqAMuWm/ek=;
X-ME-Sender: <xms:_YERa_aSZEnj1PX17vav7rVa3bV-bL-W_ZZvAFoQmsdKxGbbCQO9-A>
    <xme:_YERazneI5sJOQMOnSW8VQ6Dfd632V7nGNUcfOwfGpWQzmhMIh5zy08YuMxHExTf_
    KfNvUxg6GnO6PEqtb0L2YAA1MlWYlMBxhTypkBiDMHhu1miDi59vexkMA>
X-ME-Received: <xmr:_YERa1Vc47HPSsQLeJ1yAE5uiw2CWRFFdTW5Bqy_UmmdoWF44JqvIZ8oCcSR-g>
X-ME-Proxy-Cause: dmFkZTG0BLMsA+YfKssGsgBlN457DuaE8gizTCpsChHYOKRRpv844oC7Iu1Rj4F+APpETl
    vHhByPYDUevAED5dDCI42D/YxHMxqZWenrKJLFdMYXuKCSAJhFduVRFGAABOHoZZ7g/mU5
    0EbA9BRYvTipf+o455mM+LI4+G/x3WJfIgtXqn6BbPUljSPkiNiR1NPiZbAux1aPuH3L6P
    iKxU0MWcwzc7g2lyXs691XlyHQGibaxkNUCC+mi9VuVs5iC/Erbb1rI72Foa5mHvC1fgFH
    zlM4ZMQzCkujpgah1goOQwkeo+9ncHOv0txiYBaQNmDgNW/r7Fz3KcT6ZWO3Im4d1LphXc
    9yOiSFnCEutT8WRHhW294l2p+qJG3axC7PA+J9ogg3kjy7l76vRPuycbtkNQt2m/2jnW50
    646bWe0CCopn890laBS0ySnrxF1uiFMcH2TvnMVeYddGe/SPcvdv+l5smRykFxhtAsIsOC
    rzWjO06x3H6UnFTw9RUhKPILZT57EAjP9hUBVqy4Eh0Jff+Z9x9jsIO6SevzTWOBwNQEqd
    z6tp5RIcSHC+tlFdvPNuGbNTGTeEl+PCeE4rj9i4nt1FmHyKRPilhg8ShMLY1+npkaBR0A
    BBcPh9Ri72vCQwbaWFGd1MQJR0KHVJ4u5xWGA2vq8YsXenof/7hpZeudiDdg
X-ME-Proxy: <xmx:_YERa1LtPHXfAgAE5WNnWaE54jtGUNbTvJZ6LY1dwGp6D4XDhGDXsw>
    <xmx:_YERa1tLPG4oFfF8U53gICBrQ6mqbpIi62SwnMeZszZcQ7iz9-TchQ>
    <xmx:_YERa61XJL7ujtjGIauR22GmAfcQMv0Ared3gioUpSZOWTG5XCVMRw>
    <xmx:_YERa9NTdrjdj0zNx5KbsiZ1RexNpsTlcwn4WHwCi4PuRyCHnh6iAg>
    <xmx:_YERa7q0WN_bGFdJyyQ8iyKSZb1U4ZobmvGiyw5fn87QFnTCeAImy-UU>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:35 -0500 (EST)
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
Subject: [RFC PATCH v2 3/4] arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
Date: Thu,  3 Dec 2026 14:49:50 +0000
Message-ID: <b5886dd91f26313c3ccddee2769f75e7bd16f45b.1796308246.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796308246.git.evan.zean@fastmail.com>
References: <cover.1796308246.git.evan.zean@fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065142_601507_F4135314 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

