Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167A3606A689
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 02:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EvXzQSyF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdi6wcD9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BTSUuS0Zda4WS35zgg9BdacZfWByKnT9NRKGsKajVug=; b=EvXzQSyFJZW3xgmwbQJWzvQkqd
	QoM2FTCyzX30ZOhn23mLreSJAANhpZwSG3v7T38pmVG2Kh4coQi3IbsCwP9Zn6xseLpzVMNyfMMvU
	o5FMsv4YaDkBex7ry56kI94e9gFb61SaVQIPB5BXw7z8Qp793LOLC4zzklMf6JCM9DJcwAV1YQ0RB
	bye1hSAiWCEmQDNdX48PgGk6x9CcyGMOwmoFTCi5fHrZP0iIiW67o44t16hnw2vUTH8PKeh1pyWfO
	+ub95eS2NMzIylkCpSeTfF31jjN5wG4sMfIgAjo+c5x5Y7iCepSHTTfZf6Snt0ATM8Rybh8MfEYRl
	nCXVfQXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjoW0-000000023We-1PlO;
	Sat, 02 Jan 2027 02:06:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjoVx-000000023VR-2bN4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 02:06:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D296244350;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855595;
	b=GAmjrhm6hAaA3o8dy/c/StNbvKAwyYpSi7L5l4NQvCTgysi7iTc0wjR2EsFHdUUOc7sm
	 7NxTxdPLty9y22oQpACauOdElE8FPI4/4vtiIQxAS2kK4dysd58vj1fqR1UQv/CYWa6Jb
	 2+PnJpneHARnZTs8oyhh2k33wVTaoJEnVSQFdaefZE3GVLh6gn4JT63K8MWOKTWoqs1Z5
	 AGQRZuXhy1ZbXykXhdMjQYnvYEgcGdyyYzMU8BvjtOECfFHy6Q04TZ8rl93fewuIJ0o7k
	 eC0uviOUmzt4lbLSE7iRWcvRFICK1r/qnvUiUxv+PDD4WWqwvhryrE7Up/Sc+geuQwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BTSUuS0Zda4WS35zgg9BdacZfWByKnT9NRKGsKajVug=;
	b=WJpprPvTLJP2dkDxHf6SSD8HO24UVz+4MOqWQH3oTlH+r5ZtA5t6LnLMZst0A5x4u5HY
	 XJc9T+tBaAxpeOjP/+XuymRW4ggc/opQufLwkmwZlkLHl2JTm7gAUNxekbmc7mWT2Qz2f
	 gVnDeVImcCE2r+zXS3BFxuawIgMIP2NlOC/vKpKL08dOGvAaFqeEh5wUMSEatKY/RNKmH
	 +9mA4H39FojBU8AE7PSBfAgVMFekX3eUDYOZS4Zim42pGa6rEJ3xWzhxJyDJ32HiYHccb
	 QKC6Qcuc8Jd/OxTSchKPJz/5ptER2oE79jPC3Uux79sDLEXqY7NkilXH+PRh3nTbqyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1944C1F000C4;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855595;
	bh=BTSUuS0Zda4WS35zgg9BdacZfWByKnT9NRKGsKajVug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cdi6wcD9+GLSA0y54b6w3Os2nS2eAgP/gmbRPO6+7k6LevlxkXqzs/l6MAWZ2EtJn
	 x44Sdqqo/EYlR4GhuoJlpmiabJ0a/7jg/cKiRLZF0ko25p70tjdvIg+pNu6sQLtKb2
	 125/EGGIf5hQrOi2Iy5/lKQfW/XGu6zScwlVJDYzj2u6lnRMDCbjY6JMHNsRYKODSk
	 FjA0DIqh02wxP3fefM25iun8M3Nmu8QOQonM3IEo+qv46UNAmvhSpHvu0pVsI40d27
	 y+uDEtlP7f1ImFlcZqgWujVcMy4uXnv9lB6dTBAKpOd8E5YFJUh4Lueg/53inyPw4r
	 2imtGwT6dOd4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98C9B593E2;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:06:33 +0800
Subject: [PATCH 2/4] dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-hi3516cv610-soc-v1-2-266fddf12163@gmail.com>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=5414;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=H0iSlxAQZqMoHx03UKwt19WXQw0CgMecMz048QmDvEY=;
 b=mnpqRykT4D8z2cr9eFuticuIn9lh79cs2BDCbca7R3PJjbGUFXr2dMBWx6dtvgCeZVGNjEkPb
 JzTqWE2GsPuBwmyBoG/eqbf62Vt4KlWts+qjQlvZlCGH4dDl0cSnh8/
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: lyf98405@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Liu Yufei <lyf98405@gmail.com>

Add Devicetree binding schema and clock/reset ID definitions for the
HiSilicon Hi3516CV610 Clock and Reset Generator (CRG).

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
Supersedes [PATCH v2 1/2] from the standalone clock series:
https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/

Changes since standalone clk v2:
- Drop the osc24m fixed-clock provider node and redundant soc wrapper
  from the example (Conor Dooley, sashiko-bot).
- Order #clock-cells before clocks in properties, required, and example
  to satisfy dt-check-style --mode=strict.
---
 .../clock/hisilicon,hi3516cv610-clock.yaml         | 54 ++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      | 84 ++++++++++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
new file mode 100644
index 000000000..f3d16003a
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/hisilicon,hi3516cv610-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon Hi3516CV610 Clock and Reset Generator (CRG)
+
+maintainers:
+  - Liu Yufei <lyf98405@gmail.com>
+
+description: |
+  The HiSilicon Hi3516CV610 Clock and Reset Generator (CRG) provides clock
+  muxing, gating, and software reset control for the SoC peripherals.
+
+  See also:
+    dt-bindings/clock/hi3516cv610-clock.h
+
+properties:
+  compatible:
+    const: hisilicon,hi3516cv610-clock
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: External 24 MHz reference oscillator
+
+  '#reset-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - '#clock-cells'
+  - clocks
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@11010000 {
+        compatible = "hisilicon,hi3516cv610-clock";
+        reg = <0x11010000 0x5000>;
+        #clock-cells = <1>;
+        clocks = <&osc24m>;
+        #reset-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/hi3516cv610-clock.h b/include/dt-bindings/clock/hi3516cv610-clock.h
new file mode 100644
index 000000000..f88a5906e
--- /dev/null
+++ b/include/dt-bindings/clock/hi3516cv610-clock.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Liu Yufei <lyf98405@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_HI3516CV610_H
+#define __DT_BINDINGS_CLOCK_HI3516CV610_H
+
+/* Mux clocks */
+#define HI3516CV610_CPU_MUX		0
+#define HI3516CV610_FMC_MUX		1
+#define HI3516CV610_MMC0_MUX		2
+#define HI3516CV610_MMC1_MUX		3
+#define HI3516CV610_UART0_MUX		4
+#define HI3516CV610_UART1_MUX		5
+#define HI3516CV610_UART2_MUX		6
+#define HI3516CV610_I2C0_MUX		7
+#define HI3516CV610_I2C1_MUX		8
+#define HI3516CV610_I2C2_MUX		9
+#define HI3516CV610_ETH_MUX		10
+#define HI3516CV610_PWM1_MUX		11
+
+/* Gate clocks */
+#define HI3516CV610_FMC_CLK		12
+#define HI3516CV610_MMC0_CLK		13
+#define HI3516CV610_MMC0_HCLK		14
+#define HI3516CV610_MMC1_CLK		15
+#define HI3516CV610_MMC1_HCLK		16
+#define HI3516CV610_UART0_CLK		17
+#define HI3516CV610_UART1_CLK		18
+#define HI3516CV610_UART2_CLK		19
+#define HI3516CV610_SPI0_CLK		20
+#define HI3516CV610_SPI1_CLK		21
+#define HI3516CV610_I2C0_CLK		22
+#define HI3516CV610_I2C1_CLK		23
+#define HI3516CV610_I2C2_CLK		24
+#define HI3516CV610_ETH0_CLK		25
+#define HI3516CV610_FEPHY_CLK		26
+#define HI3516CV610_EDMAC_AXICLK	27
+#define HI3516CV610_EDMAC_APBCLK	28
+#define HI3516CV610_GPIO0_CLK		29
+#define HI3516CV610_GPIO1_CLK		30
+#define HI3516CV610_GPIO2_CLK		31
+#define HI3516CV610_GPIO3_CLK		32
+#define HI3516CV610_GPIO4_CLK		33
+#define HI3516CV610_GPIO5_CLK		34
+#define HI3516CV610_GPIO6_CLK		35
+#define HI3516CV610_GPIO7_CLK		36
+#define HI3516CV610_GPIO8_CLK		37
+#define HI3516CV610_GPIO9_CLK		38
+#define HI3516CV610_GPIO10_CLK		39
+#define HI3516CV610_LSADC_CLK		40
+#define HI3516CV610_PWM1_CLK		41
+#define HI3516CV610_TIMER01_APBCLK	42
+#define HI3516CV610_TIMER01_CLK		43
+#define HI3516CV610_TIMER23_APBCLK	44
+#define HI3516CV610_TIMER23_CLK		45
+
+/* Resets */
+#define HI3516CV610_RST_CPU0_CORE	0
+#define HI3516CV610_RST_CPU1_CORE	1
+#define HI3516CV610_RST_EDMAC		2
+#define HI3516CV610_RST_MMC0_CRG	3
+#define HI3516CV610_RST_MMC0_DLL	4
+#define HI3516CV610_RST_MMC0_SAMPLE	5
+#define HI3516CV610_RST_MMC0_CARD	6
+#define HI3516CV610_RST_MMC1_CRG	7
+#define HI3516CV610_RST_MMC1_DLL	8
+#define HI3516CV610_RST_MMC1_SAMPLE	9
+#define HI3516CV610_RST_MMC1_CARD	10
+#define HI3516CV610_RST_ETH0		11
+#define HI3516CV610_RST_FEPHY		12
+#define HI3516CV610_RST_UART0		13
+#define HI3516CV610_RST_UART1		14
+#define HI3516CV610_RST_UART2		15
+#define HI3516CV610_RST_I2C0		16
+#define HI3516CV610_RST_I2C1		17
+#define HI3516CV610_RST_I2C2		18
+#define HI3516CV610_RST_SPI0		19
+#define HI3516CV610_RST_SPI1		20
+#define HI3516CV610_RST_PWM1		21
+#define HI3516CV610_RST_LSADC		22
+
+#endif /* __DT_BINDINGS_CLOCK_HI3516CV610_H */

-- 
2.53.0



