Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51169606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=InR+8A4J;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiLnuVos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=; b=InR+8A4Jviollp
	YWx7rzaX0vtUjHu6HWyyRkx+JcRdoc8SUKyLdzny30DHeFFHzmM/6SJ6KjNpnS1GDkdponUUakRvH
	So5Yg7Lvf3YJjYZ+7zci+/q10TP6GCDdeHSa/9of1/CSv0Xw0tVephquLbqQgCp9MWVKZYkwfiDJn
	yMfkW5Ol1k3fhO1gFljjIS21+avZPhxyUOyqJZ91bQBVwc2QI/NlP3Xe1CZv+WkJ/Rir4h0C0gJYN
	BJJoss6ds2noTYs//lqDYYJUHyLtsTGC4O7frONFHCZHYdGapQey+j5J8FBRBErPP6gc6Egbl4yDc
	yiMJPE23OKHkRKFcFYRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSN-0000000HacZ-0rfV;
	Fri, 11 Dec 2026 07:54:19 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSJ-0000000HaZZ-37RV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:17 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso5024875e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975654; x=1797580454; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=QiLnuVosNTcaWJkVcwoFm6g7Dv2rMTjHS/zdIf/L+uOKbPNrCm06IgUgOx6OI9+JpL
         7wlReRczm9lscDEJsqCOMOtbA44uPWbfY2gFIC7feKm0o5vvsx88XWstUkeAFVwpaWxB
         akqyYmgKu0lUBr06qYBiX9crckbxycEMYXohDqFSZbFLm7mo5AHc7zDgHl5vq7cMacbI
         Rf48y/7bIJokQ5HULwzUp7VASMey0S/7tQLVHc8+IOnDMhpMwxEc57bR+l+gehCUq6v3
         pBw4zP/ySn2BE+XDq3Q84dk+PhiuYPOWe1yv6iEE1kcCmrJJpjPQnvlg+4O2mrlSHvCh
         GGvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975654; x=1797580454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=BmhQJC/teh2//9WRbtTcGfOzPsdpE/XMgwFdkTHCgGEP/eaKcV3CaUz18NMYpKt0vh
         B4tsdW8z2SiG2e7XQJZYHa6/LozVaDgjGtQtwxCBCBEY9BQeVZ7mHqAUfxY0p7zkWTI8
         vNJIeMUpkQeGzV6+4ARKVwwdXcs3bKN23RxRZEIuVc2lmzbj2d7HOL6LP01CaFyk65CU
         vbPXtYjNi0SLukZ1Ivv73krniyDGjpcn1/RmlFnP6UbULc9JpIgGe3HAh9OALeca7FGI
         6D+HbfmtLUQ7yYBh1Y8VYjrJ2nG+VPLyISDi4xEw1Lxx1v+71nqAbT4dHwCJQm8IQqfK
         PF4Q==
X-Gm-Message-State: APuU4Z8/THoIcRxr7ZnDAv0CT1jWD2DQ717nPUFcMKYW1ygXmiPQJRdK
	9VssB4m50Ik6ODGADWz7v1k7zMpK/lOG4mr0iXVftHaQmWjr2QXDMAhxsxOWpX61DIU=
X-Gm-Gg: AZFdTZeX6x+kSSgzS4f72td796BMKxWrwhbYxXVav1+Kt0Mrka8qC0ea4jQz+KIA8hX
	7b74Gky2/izsCDZA2AqdlUKqvOXu5hNucJ9cNNqSLjESJ0zqmx3NPybzZvrM3PI9r/nAgFAewlV
	T+/fgIbiCQTxfs24Tfta0gBcdEihQAT08nkM7Qt9ht5iN1EYib/zKl+Makf9OvngV04JH+xEpit
	J1trkARMSweMDDp2mp8kCfgWJCg7w6yq1IPi3ZfeYxN9KVLpgn93YAq0FP/bMVk87tlzdkdJx5s
	4wx7m1QLFFUafI02eA+0WIpOj/V66P2wj/zohpESKhYzhKQG9g6osEfbFv9476L2n5DDmFTNO0L
	rv+HLRkaVi9XCuRi16E0k0qzszcVimFy5eebWuHsj3q/aUJ8vn28fcr/3sal2LkpfDT0UzfSCaj
	ZA0BwiqmqemF1ZwWJfWokbnqwpX6RV59sE0U7SsHUGDiyLNfETVZj5r9cR33NIJiVzuuEJjfEud
	fIlpMk2p8urV2jlh73XVdClg5f53kV5T7PQiLBT065dlEECHUzzqGU0dWhcrTg3GA8YmOpv0KYK
	MSTZ1wcWEK7vU6zbzBUZnnjRiiOc5v10rQYiUxPZ55r5xsimXqRv0MxNiF2ggEwS3jjiKdOQhZO
	HrinqlTQTepcaR0obe2HYOt3agsTu8Ps=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr27643775e9.28.1796975653725;
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:03 +0100
Subject: [PATCH v3 1/4] arm64: dts: amlogic: s7: add the SCMI firmware node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_235415_792734_BF2A496B 
X-CRM114-Status: GOOD (  12.72  )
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


