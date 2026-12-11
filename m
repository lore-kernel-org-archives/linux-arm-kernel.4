Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5420A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QW4Nealv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFSNSbrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=; b=QW4NealvERQoNWp4aCL9uAhLae
	q8Q7yS+wBi+JXLsJOpPLy9nn8ILur0zIv8H2aeUFSqsQ6HwaDlQEW4U/08Ra0Escag44GmrVoiPK8
	EQxwLv6ZU4gL4zCR87x5I/CJyg9mCsH3GehWwIZoOR8JhUzB2iCpKBvHC+wGGJF5RDg6d87WXNLM3
	uyee1OIlh0vT5BRoNgQGERDJ6uUx2hCCIQKVCclNGHMZ2S0hcNF2SdO+s9SBCXwhLysovWzhx751f
	o4WDyNPWux9EG6voT1N55JE1bUIcZC05+6W10VCunxRJpepA5tMuueropDfOyW199IPYdtKnt9Ot7
	IhuZZurA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2cy-00000001Aqv-14lT;
	Fri, 11 Dec 2026 15:33:44 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2cv-00000001Apc-00k1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:33:42 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a357b1c649so471396f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003219; x=1797608019; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=;
        b=UFSNSbrO8CsPSx2/VDTawEifXQtLCFr80jzWBUJR7xR3R2dv0PSt3k0TN82CDtGzgP
         NzX4/lP4s/MF6lCWjjVC2q3lK7oOZnw3eQQm0viLtDS5MSjQxCRolQugmhh0SMlpqa96
         9B9Xuy9D58jSZ+ZxA4OdpORRoZxljbd5wzwfUf8/dvtb2mW6qrolx7GTXU4QrgYg12Ke
         LUHEtIDnuLDcLvuRCMroLgwYysZ/0HdZJM8uj7PE6NIzPAGNH+uqMfCaKgEGn7rqjVvk
         oLV7WGr6p7VMqmQwlaRrfep5W+ZJnLFcutebS+zvN0YphVoK8oyxpODs1HmLeYPo7bcR
         X5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003219; x=1797608019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=;
        b=pxWCWmq6bmgiG3Nd1wt/a1Arbdatg6+ocCgS4GcG1oDwZy66njyHFIhkshCuRT/Sf6
         iws0tUd5djfXZvRAOO1Ltl57uGUS8PeL9LrjI2w8IgkYUv7bHDh0hCK+Osjml9OL/dcL
         VygS6K9hZ87nXkd4LdYjyi1FcdxLlKcsCdEekWsIPQIR3wGDeSFoNr3NWrR8G96SwpOx
         f9MUSB8B2kORIZJmnVAyDWMD2pqQEysVYuatcdXvsZhmW2m3rn4AofYOcg6F2crTFyRZ
         FYsyblwM2NGKqPhy4E/kL7ACORg+9M3b5Mlpqgd6N/5McFAGmVhtvVIfr5vZHw3q+D1M
         NWHQ==
X-Forwarded-Encrypted: i=1; AL+hErHBS2CQ6U2KAJeGDoU16z3mn12KsE7cR6A4fy0eXBs2SWSENqBxwSlHeA3PDzBwYNM/OsAey6HGlsC1h9QG/sIJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/kDoWWPE4UfAocTLoKZ4BJZB0BPAzOF8WJEJm9JhbG9RMaccGD
	TyAKCODuO+wQwYzxr8pGVXa9J7YYfRBujQKd0DPe3fH1pmUsu4invItk
X-Gm-Gg: AZFdTZeiVChD+p2DKjVMkX2llPk14XDbOOdDaDeJ+QwT8XNcxZpSHxbV4B7y0yqUb2U
	TcqmN/NKfZ66RIntt3gKv6aGm3qTvs6C80ISEUCguX9pJKi7QJXeWnSHiEq1bQ3l2L1jY0L4t5Q
	+g2ntf9SBprJVjl9k7al4qu7n+QlFfo4nmEHOhIz3d9ynfcfX5EeabDGO1hWLPRKCoW06kGcS0b
	Y7GnV88PLm9XjeB5pb9eTLB11ovoHZdwM5Uh8SofbTZ6+f25HQhcTSP+cnAn2lw2vM4MMkCIC3k
	XK7yk6v1a2Uq1fvTg1YbY1jHVJYcywbq2ik7wJDZ7xdgEMW1dywdmr19mndHq0AAkfWpVLwN/Mo
	sDugkv2ogtsl4D+72JVeCErfJGStqNMvltnOS3NLdQzz8+qJbe1vRDAiygeOoQwyMloejjNmbJR
	N39zS/yNaZLGAkJsRKOjNwvEyJzOV6AqRymDxjbICdCNyyS6UHgW2qKad/IOVXlO01+eQHK2ZML
	bh+2GaZ41ci4/WkmxDi2/PlxaHkLPr+Th1g9Ovs/gfjpCBpUSek/lzwUI1+QBgWdAUO06ER/vqy
	t1TvF/R6GvP4Pl9E1KIUjN27ZE+tYL4xzjWrKry6MrpIo2i6ExE=
X-Received: by 2002:a05:600c:3e88:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc27a543femr62869595e9.34.1797003219116;
        Fri, 11 Dec 2026 07:33:39 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6613466f8f.49.2026.12.11.07.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:33:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Date: Fri, 11 Dec 2026 16:33:35 +0100
Message-ID: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073341_066603_F295E07E 
X-CRM114-Status: GOOD (  14.20  )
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

The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D makes
the clocks of most peripherals. Each clock has a gate and a mux that
selects one of the MPLL outputs or the 12 MHz reference.

Describe the block as one clock provider. It takes the MPLL outputs and
the reference as input clocks.

The ID header has the clocks of the UARTs, the SPI and I2C masters and
the EMAC bus. More IDs can be added at the end later.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  | 79 +++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  | 21 +++++
 2 files changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h

diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
new file mode 100644
index 0000000000000..5afb12e98e1c4
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
@@ -0,0 +1,79 @@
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
+  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D makes
+  the clocks of most peripherals. Each clock has a gate and a mux that
+  selects one of the MPLL outputs or the 12 MHz reference, some of them
+  divided by a fixed factor.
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
diff --git a/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
new file mode 100644
index 0000000000000..cdf709820da8a
--- /dev/null
+++ b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
@@ -0,0 +1,21 @@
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
+
+#endif

base-commit: 417432d5d21879d31b198426adf54c10e27e5f96
-- 
2.53.0


