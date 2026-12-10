Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E5760A2606
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uX5Qv6BQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QQzSBs10;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HcAMd69x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=; b=uX5Qv6BQKEfOFl
	CqD5+rTEcuvpiTga65tfzAo5vQKeTv7t98oz40yreigtQ5sFLU2lArlsBxbFkMVD4Zxdt2mowxc4H
	Z1dOlbjnBnQSWLseTcNCHof8df1hePlcw4YLBwauJb7LliI7PiOPEB43UbQooE1EPzVo2wW14JKVo
	JRZsNIUks6egRAIC5/Z7w/30/zU0PFcS/dyH0luW5SyyMYDm4+Ns+elCRUJmkDnagAy8x7oyVNvbe
	MoY9Uz90v46M4YRLUcEatWbu+LukRLYUvgWNolNqklDwfTiWHdWlYO01ZtRWbqvxfFEYz0yGSUIvf
	gql8E4ex7+ubLjR31pBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbp-0000000FdS9-2MGk;
	Thu, 10 Dec 2026 14:59:01 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbi-0000000FdKj-2nWL
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:58:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=; b=QQzSBs10i9iQ0LFB7ZcCpZkaoz
	wYfDUjxsElbzyS2Y7e7EVE+I87W/AEYwNYQ6Xi30inssQsmVcdMnqj8MDHTZhxiSizex3TWTKjPEh
	uFXEmMxENLxq7+YJJPq1o5lx+Bu1brCNepVD7wRS+tGqknklicBUK5/kmlvFq93fPpH+qHb3UVQ3F
	IMIgd/s/e3kOOljAbGf1PpyibU+pTQFpVDR7nk3j3wSim0yV5lbsuRW4OXpsZsWo6wSIMxwYTu9aW
	2Zo73UKk1nApB9uVjRC0IWdCzbtf5rh/ElEhJ3eQAubcWrsiXAPD2x75Ys6czJB9/8tayQ4Kz3BK3
	V6iQpNeg==;
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbe-00000001mY6-2Eyq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:53 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so6702175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914728; x=1797519528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=HcAMd69x3Ays1OBtKIHEj5v/1XnSehNwafknaZ4CKdy+JfkfxsVzd8tJfBjR2yvMUx
         qr+3qPSNZD/eO6PbE5dM0OdqvBVOZVMIusXoWgt2MamfodScSOS51yryau4ijnlE1CZq
         3pRJHp0Ma6rSzOq5yWzkvuE+Jnjhj4BDDxmfmnvO11dsESBFUx+WCewPu2aT3MXcFPkr
         sEm9VdvxF78wkQEaLr9wyKOb4oBGwRqp4JVTacyCY4UKS3P0y3XF+wXjB0BEFuw8iKf8
         LOhuRrR/Dj9KNQZyEpkZOvu28mmmnLE248ll54Sxt1kKS5ckEE7adoDBj4SPOU3+IARC
         H71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914728; x=1797519528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=FnOT2QwB7mV3obXSQ6pZ3G9NKlyq1Qh6dqr0Flx9xsFe7ETnTLP9uLgTmFyrO0W0+C
         2to9DW/9lPAIKCgbrsZpXGQtIQRKq0KT6vJnVnT7qGEgiRn0Sy4I4tbRtcWo62Om56vZ
         gSQtlkprV02lqNSK2J+bNNHLfgxsDliaKz7mzPf98WSwTJTjcp5WCpc29aqMsIVEHzO1
         wv7v4UpqtP/tEm0ttP0K/BHkHV07eZFukdw+I5jX7lM/RHNcYnPxsY9oK5jyAzLWmJFj
         br8e0vUj8BUwjskJJjlLHj/edNRV2pgHWOxjVlIQr5BKLp99ZGM60wFjs3ODvI+Aj6w4
         LNCA==
X-Gm-Message-State: APuU4Z9WoUPzBZf2tuyrUC4YbijZIqrJCsrD98chteFoWXqDKfeDGn9g
	+QNyAIgw8G2W2egG6qXaPBNWSAz0l0ZMw53XMaldA/MQKYSBaAPTg9zLP+SrlY8Ghiv1npPPhKL
	Prvctkg4=
X-Gm-Gg: AZFdTZe0/QbrTm+O3cIF531ARZkLedE3X/AaVvJiNLRWngXNkCjnTtvTnw9phpAr2rW
	o74bSE5ITFeMJzodd1g74EMtT424C5CCrRodb8pjBXgip4ciyzy3AN1QdFEbVNWokXv+DWq+oqa
	ptC1TiF7v5WluJM6e4nFCWzRRykj4/348L4bp8JXSE37Fr4WtpF7V5BN+N5OSIKbGNZfLvnBodK
	9gnKlgiOZy2n0PpuWFg49HDT//o8tMkmfnFGLwYTvK/ECePzUALrlz0DPi+hwq3HyWyqh+tRp1b
	xPY46l8T05NVems7X8dvk8C2A7mSe3GmrOcDmOHJ21nvofL2bAUJP7Voyo62juNdIE9kCHWigg7
	219eyT7dKDBdWsO+ExPhOaZR5zvq38JsNy+/QSCxcjFhReSe9PFXqITIY6M9ssbdUz0tnfdRFWA
	Z+ay/XB92tDNqJkpc5vqYtL0N4CZo0v3LwoXImD3oEpAQxBEaZaOKm8Dm3GOGnGVgOI8YytN3oy
	tKEQq9GjLon621+RiGI2NDhbHDn3px4vMagUr56nbldLpr7/ONs+ZuiYtsoJ7PYeJESN9AXyHQt
	SqMr6wnWJphGtS/IAcjMnZEnc7PEnM/rWu4KP1xvUsecLNakO7hNWi4QFvBnT96KJQYnnk6laJl
	4Za3Z0/f04sLdi+LchQjw9Chp7Us7LkJcSYgz+J6VXeR0LkcMyEUg/xCg0w==
X-Received: by 2002:a05:600c:1d03:b0:4bc:1cf8:7e26 with SMTP id 5b1f17b1804b1-4bc1cf87f1cmr37777875e9.4.1796914727946;
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:37 +0100
Subject: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_145850_487520_E95BCB4C 
X-CRM114-Status: GOOD (  13.91  )
X-Spam-Score: -0.2 (/)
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

The firmware of the Amlogic S7 SoC family exposes the clocks it owns
over SCMI. Add the SCMI node, its shared memory and a header with the
SCMI clock IDs.

Acked-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 +++++++++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 29 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
new file mode 100644
index 000000000000..1e3c8e7c5530
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+#ifndef __DTS_AMLOGIC_S7_SCMI_CLK_H
+#define __DTS_AMLOGIC_S7_SCMI_CLK_H
+
+#define CLKID_SCMI_DDR_PHY_OSC			0
+#define CLKID_SCMI_USB1_PLL_OSC			1
+#define CLKID_SCMI_TOP_PLL_OSC			2
+#define CLKID_SCMI_HDMI_PLL_OSC			3
+#define CLKID_SCMI_USB0_PHY_PLL_OSC		4
+#define CLKID_SCMI_USB1_PHY_PLL_OSC		5
+#define CLKID_SCMI_USB0_PLL_OSC			6
+#define CLKID_SCMI_ETH_PLL_OSC			7
+#define CLKID_SCMI_ADC_PLL_OSC			8
+#define CLKID_SCMI_CPU_CLK			9
+#define CLKID_SCMI_DSU_CLK			10
+#define CLKID_SCMI_GP1_PLL			11
+#define CLKID_SCMI_ACLKM			12
+#define CLKID_SCMI_PWM_G			13
+#define CLKID_SCMI_PWM_H			14
+#define CLKID_SCMI_PWM_I			15
+#define CLKID_SCMI_PWM_J			16
+
+#endif /* __DTS_AMLOGIC_S7_SCMI_CLK_H */
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 64440df4f542..69dec312e7d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
+#include "amlogic-s7-scmi-clk.h"
 
 / {
 	cpus {
@@ -109,6 +110,34 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	sram@50f6000 {
+		compatible = "mmio-sram";
+		reg = <0x0 0x050f6000 0x0 0x100>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges = <0 0x0 0x050f6000 0x100>;
+
+		scmi_shmem: sram@0 {
+			compatible = "arm,scmi-shmem";
+			reg = <0x0 0x100>;
+		};
+	};
+
+	firmware {
+		scmi: scmi {
+			compatible = "arm,scmi-smc";
+			arm,smc-id = <0x820000c1>;
+			shmem = <&scmi_shmem>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.56.1


