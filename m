Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725FA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCqZrQaM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btzDpY6Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=; b=RCqZrQaMH3mtOq
	IE9HyH17manr5c5B0auBj9QILFiBEGXdM69u/1TNVQZIgET+C0MuwFWAkPYnnYe1o1Cg3GeefOuH5
	V74zLknk2P9yGKRZDfI/O/Hdn2cJ3V6ScvE5dj1aUsHpVRJ9xEEmcje5aNckqhhwoEnG88X80sJQN
	dk/nWvanttDvSBZIkqrh6OFyiW5CLZObHlq9OD7hOWnB1Z6JegeVXewT6s8InsXw5VV3mCPQg01/k
	17iMDGX8TA2RSxvgvQyVawAP+toGzAKjC1yVU8t4OitrHl/KdQwy9eCyt+/q0KSa4lmSeR49sThPZ
	tgGjzgwkSwAxP8n5fvwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCe-0000000D73W-0CwH;
	Wed, 16 Dec 2026 09:21:40 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCW-0000000D71P-3hms
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:21:34 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so17877035e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412891; x=1798017691; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=;
        b=btzDpY6ZRRQoS5/mdQDB90IXClrPTEbh82X1yzecOjH4Zs70Ru/8hG6yptYN7sXpYc
         m+1gKS0MSQATLDrRR82FhVMPYa49DfGW8d+jslidGQZ5zHMMlR/QWXGnOJ32nNUV93/3
         KsN/ZNmgng5FB06GhPkgOjxz1mnc2HcoXrgTwiKVca4OJAW94CK8OEzc3PCX2kflB2VC
         7L0AdTqm6xZrgPMxT023cnYtFlw6NOVH3wWK9RZGt+PzMb+ASDxXq4RXTaVCokFbzwWm
         ngIBwGmPTOnSWTiD3sVIssO921dIKCB2TEI8WMcfjz+Q0jE8qO8k/O6/U46H2xX8EtKn
         5JJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412891; x=1798017691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=;
        b=krBSgq7/+wiJj/w0U4VHJ9VL3jS1r41OlunF79UZwfhKZ6kE6GJc2sQQw0yMR9sUwF
         73YSwvd5ZQnPL58/tD3QQQdkRssxjbCMCILUSaWNZjfbKFAtr3kRHGvffThT5f5qiTh8
         o6j56KouagQWfa9dTpElavgIcrGJUsNN6F3WMKgLXrzBpehDIxybQxPH2zfph4WXwezC
         PJ6/UQLpb6apLUeYgfPM6yViWr8jT+LrqSN6CNuI7dku6tDRDM5FtztjgysgPMxmnFHz
         5h32pUxAoKfw9CHY3+Pr0pqePI02v3MysZSFgvFmVT3y+z/gjbl4riF732Y42r1inEsZ
         Fc8A==
X-Forwarded-Encrypted: i=1; AL+hErG7HGrscaIOtb6yOQjEUcFg1cyu5oP4qk4EnrrOV/d5AmHQZTSczkskkiAYxNzdvEV1YCvKQqLUpUZrKQqy9+xJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHi/JBwBD3PXrgx/UhG4JECaZ4ZZ6cVvM7DN6OEYqj/9Hpe85w/
	PBntralZgh2bZG+s7vry53gV/SbBmXRaxonmP27MoEuh+KP7pMyT3nwb/HJY77lH
X-Gm-Gg: AZFdTZe37CsMoaWElXoK98FWL70yLPGutL+hKVOjrnQ9EqYr91yY3foFyJHtCor0W3P
	f/3aYZe8p1hKTGj705vxrvzsTAPoxaW8QVNeqYSj3MSZJwHPukvnWuyscakrYH6wRsF04Xqo1E4
	jfZhT3c9E9pEqJnMS1if6vqr2csZ0/kEmsnON/H55r4Qz2xPYs0g6vFe8g+bANC7adLB/+r091a
	+8T7/xMtMYbIlz/tNAcP0FdsfU/n9kz35cf5ytO0ZP7I6YplQxUSbGiLOOyHXuQgLM9aXtiymED
	hz3jLzYFNyvo+yvX9yva4Di07p//YwKuQzXGeRE7fJa+L2sMVDrtFwZrf+55OkJKH7qdGr+iZkG
	VhusNajfGEgPhWeNdgzr8gJlLskHTxUuXH/Xh1Rh8GKtgiiIS54xWhAvnmhg+j+6Bt+0U6uQDPc
	YLO6msSbhaS3HjoaoHXfNXec5mAsW6bQ52TOddfSadFozIqXSDL4/YL7stUbahDk8Ip/EU+7FKZ
	LaSbU1J8BQirdAVbZdmsPaA/gfY1y8gc/4Vxo/tDR8vxJAsgoQzx2nOgzi0OQzq1H+OIsTx9fXa
	LQ2KKS5juNjSS96FuyINRB84NJs9VNLSoqNBkFWgFQGkTq339M1z06mtAPscUlZu0xLggUcW80w
	=
X-Received: by 2002:a05:600c:698e:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bd936aba30mr34472865e9.15.1797412890797;
        Wed, 16 Dec 2026 01:21:30 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Date: Wed, 16 Dec 2026 10:21:26 +0100
Message-ID: <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012132_958217_4A197C66 
X-CRM114-Status: GOOD (  19.64  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provides
the clocks of most peripherals. Each clock has a gate and a mux that
selects one of the MPLL outputs or the 12 MHz reference.

Describe the block as one clock provider. It takes the MPLL outputs and
the reference as input clocks.

The ID header has the clocks of the UARTs, the SPI and I2C masters, the
EMAC bus and the memory-mapped window of the SPI flash controller. More
IDs can be added at the end later.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio,
sstar,ssd20xd-timer and sstar,ssd20xd-qspi. The SSD201 and SSD202D
report the same chip ID and differ in the DRAM in the package (64 MB of
DDR2 and 128 MB of DDR3). Their device trees already share one dtsi, so
a compatible per SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the clock of the memory-mapped window of the SPI flash
  controller (SSD20XD_CLK_SPI).
- Add the files to the ARM/MStar entry of MAINTAINERS.
- s/makes/provides/ in the description, as in the driver help.
- Explain the family compatible in the commit message.

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  | 80 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  | 22 +++++
 3 files changed, 104 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h

diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
new file mode 100644
index 0000000000000..d479c73db23dd
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
@@ -0,0 +1,80 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/sstar,ssd20xd-clkgen.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD clock generator
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provides
+  the clocks of most peripherals. Each clock has a gate and a mux that
+  selects one of the MPLL outputs or the 12 MHz reference, some of them
+  divided by a fixed factor. The clock of the memory-mapped window of the
+  SPI flash controller can also select the memory clock.
+
+  The clock IDs are in include/dt-bindings/clock/sstar,ssd20xd-clkgen.h.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-clkgen
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: 12 MHz reference
+      - description: MPLL 432 MHz output
+      - description: MPLL 288 MHz output
+      - description: MPLL 216 MHz output
+      - description: MPLL 172.8 MHz output
+      - description: MPLL 144 MHz output
+      - description: MPLL 123.4 MHz output
+      - description: MPLL 86.4 MHz output
+
+  clock-names:
+    items:
+      - const: xtal
+      - const: mpll-432
+      - const: mpll-288
+      - const: mpll-216
+      - const: mpll-172
+      - const: mpll-144
+      - const: mpll-123
+      - const: mpll-86
+
+  "#clock-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/mstar-msc313-mpll.h>
+
+    clock-controller@1f207000 {
+        compatible = "sstar,ssd20xd-clkgen";
+        reg = <0x1f207000 0x200>;
+        clocks = <&xtal_div2>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV2>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV3>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV4>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV5>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV6>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV7>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV10>;
+        clock-names = "xtal", "mpll-432", "mpll-288", "mpll-216",
+                      "mpll-172", "mpll-144", "mpll-123", "mpll-86";
+        #clock-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bd762641de1df..0ec8c35e772dd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3346,6 +3346,7 @@ W:	http://linux-chenxing.org/
 T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
+F:	Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
@@ -3355,6 +3356,7 @@ F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
+F:	include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
 F:	include/dt-bindings/gpio/msc313-gpio.h
 
 ARM/NOMADIK/Ux500 ARCHITECTURES
diff --git a/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
new file mode 100644
index 0000000000000..f0a978297cd92
--- /dev/null
+++ b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Clock IDs of the SigmaStar SSD20xD CLKGEN
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
+#define _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
+
+#define SSD20XD_CLK_UART0	0
+#define SSD20XD_CLK_UART1	1
+#define SSD20XD_CLK_UART2	2
+#define SSD20XD_CLK_FUART	3
+#define SSD20XD_CLK_MSPI0	4
+#define SSD20XD_CLK_MSPI1	5
+#define SSD20XD_CLK_MIIC0	6
+#define SSD20XD_CLK_MIIC1	7
+#define SSD20XD_CLK_EMAC_AHB	8
+#define SSD20XD_CLK_SPI		9
+
+#endif
-- 
2.53.0


