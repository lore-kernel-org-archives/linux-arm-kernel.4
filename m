Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8243F606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BMzkUNf7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hS2DhI46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=; b=BMzkUNf7Me7J0S/Rguvzvj/NNe
	beyz0bpVs3QHAq76vCcETRmKmqDrQGYQwwlTr1zZFso9sCMysOtXo5ydIg/9EIuUHpti3GiJWdCmh
	CFWuau2wBGc5RiLLYGkPszOhH9G4wOz1mayub7254NwH0ZR7756M+tyFan1wY05AEfAaPStoBxjnM
	rcVYO6Pg67f9znMSPZGJ8Gb0D+TEzjIzoCfdKRnaCpkfdGOjLatqKrp7Ih7K/Tu4xPpDUooMU+rm2
	dyL3YftjnWzkMxmia+yDYQxDJ4lqr014B0U2H8qY9Swzr8qdLCq0bywxxBNBnJPSu090X/FFFrdLf
	hI2Ou3ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQI9-0000000HPGB-2I5b;
	Sat, 26 Dec 2026 11:50:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHa-0000000HOrh-1Qgo
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:49:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1AF3244497;
	Sat, 26 Dec 2026 11:49:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285794;
	b=nv5IBH1xeTRcs2IaP/DEZPr/34EaiDvjnh/8QLl/utEIrzbw0UdcXC4hoPkXsOEy1HSr
	 krEPGKMuTiJPIWa0UJYJrgNgf5bmSfx4ia+Ys641SIaYmpfYo65QO+UBtl7FWUGRLIbVj
	 TlBJME1l9D3LUSGH/56pfX2J/jigw7+qJ9mz6mXTaC47qc++4W0vPAD6cleRsRGurakHW
	 usbiCmmXZx3+VOFrMWZDZ79xIrqaIT9I3hr3IRyJC5R5VRZyCEEcQ8d0Ovu8RQFy8eZS6
	 jgCcGZNjhmrTQj/rsQSLq1SmsVqUoy/gBKp1xa4o4k0J7LpICEQD/WvqiiJR3zv3QAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=;
	b=TJ72iwCrleym6PBWEaj1ImDl+bwi28pH6XwoulskU8976HmTrgrLFR2uvIP5nzVv8HQE
	 o1FuOdFH3jAwe/h2w4g5zgT3WqhIlm0Um4CD6Or8kNtwcn3GFtAYP0AoJVPPQzUsB9w4Y
	 Bf01+HXiIV/8nNwJgzimC6esnr1oNU5hVHHd9R19sKUTBaev185o62nNezMcSlzBA49xC
	 IGVNMakljSFHNvrI4+zk/hE2g6ieSIoD0g6KWflb9NwaEuCKNjvpoAlkxJqVTYZdRkP9z
	 lJRTGliYEY1gvFoQzj8eI7yIfNxwAeLxXweL+OhlEO/zVmdStJmBTg10x1LIUXPhTBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CD661F008B4;
	Sat, 26 Dec 2026 11:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285793;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hS2DhI46+e6dN0Pi7Clxxks3NsEucHd0jNUCSuMSZNIBxmK4NFoxntOMa7Zod6d35
	 Z0RxuY/VAPUhNz7AzGmzY0Hr1Cbt66rm1/duzc9iLfsp0520fG5W2DuL4fHcIfySf+
	 F6W33ZVPQ103n/VN/mREaFOQwtGon4k6N9LKwq3S2A2i1DJj5VBWLpAlbWqAz4+6wA
	 OlK7M6Wqxt08/3/F12ZRvB3NAVqsfsn46bYTzyA1HB1UtLvBTKKzv3wgCkLDqwNxj7
	 PuafP5DC9Z+oJebNbS/dPwZRrRMQPCnsbYl9htO75J3CxGVotMz1kC3f3FDJ8Jumqv
	 tgknex62MeGLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACA4E57C90;
	Sat, 26 Dec 2026 11:49:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:52 +0000
Subject: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
To: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
 robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285791; l=4815;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=YrV661nVPryTSwma1n5n9SsDWG5Mesd89TCyjs1zJiM=;
 b=Q/38HGuTsn+hnJXzIV+GLdGgbOEEJXyFgizkQ91YPh/uernucNNW23YOTscqAQ67zaB6BpuWi
 vnmISE/VF9aAFg+kiVYgOSJ0Rq++I6TyHYU5kpdyTFPmrCW/5d5uLFl
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
without reading a version register) retains both the LPASS TOP
(0x11400000) and LPASS-s (0x11500000) register ranges, matching
exynos7420.dtsi and sound/soc/samsung/lpass.c.

Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
3320-3332 declares the enum entry without a gate). For Exynos7420,
describe the sramc clock and the reset-only dmac clock (briefly
enabled around the DMA software reset pulse so ADMA can clock-gate
independently afterward) and provide a full example with power-domains
and child nodes. The example uses literal clock IDs corresponding to
ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
validates standalone.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 93 +++++++++++++++++++++-
 1 file changed, 89 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
index f154103..6aa6a76 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
@@ -14,3 +14,5 @@ properties:
   compatible:
-    const: samsung,exynos5433-lpass
+    enum:
+      - samsung,exynos5433-lpass
+      - samsung,exynos7420-lpass
 
@@ -20,7 +22,8 @@ properties:
   clocks:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   clock-names:
-    items:
-      - const: sfr0_ctrl
+    minItems: 1
+    maxItems: 2
 
@@ -57,2 +60,31 @@ required:
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos5433-lpass
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: sfr0_ctrl
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos7420-lpass
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Audio DMA controller bus clock (used around DMA reset)
+            - description: Audio SRAM controller bus clock
+        clock-names:
+          items:
+            - const: dmac
+            - const: sramc
+
 additionalProperties: false
@@ -117 +149,54 @@ examples:
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    audio-subsystem@11400000 {
+        compatible = "samsung,exynos7420-lpass";
+        reg = <0x11400000 0x100>, <0x11500000 0x100>;
+        ranges;
+        /* ACLK_ADMA (5), ACLK_SRAMC (8) from exynos7-clk.h */
+        clocks = <&clock_aud 5>,
+                 <&clock_aud 8>;
+        clock-names = "dmac", "sramc";
+        power-domains = <&pd_aud>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        adma: dma-controller@11420000 {
+            compatible = "arm,pl330", "arm,primecell";
+            reg = <0x11420000 0x1000>;
+            interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clock_aud 5>; /* ACLK_ADMA */
+            clock-names = "apb_pclk";
+            power-domains = <&pd_aud>;
+            #dma-cells = <1>;
+        };
+
+        i2s@11440000 {
+            compatible = "samsung,exynos7-i2s";
+            reg = <0x11440000 0x100>;
+            interrupts = <GIC_SPI 70 IRQ_TYPE_LEVEL_HIGH>;
+            dmas = <&adma 0>, <&adma 2>;
+            dma-names = "tx", "rx";
+            /* PCLK_I2S (3), SCLK_I2S (1) from exynos7-clk.h */
+            clocks = <&clock_aud 3>,
+                     <&clock_aud 3>,
+                     <&clock_aud 1>;
+            clock-names = "iis", "i2s_opclk0", "i2s_opclk1";
+            power-domains = <&pd_aud>;
+            #clock-cells = <1>;
+            #sound-dai-cells = <1>;
+        };
+
+        serial@11460000 {
+            compatible = "samsung,exynos7-uart", "samsung,exynos4210-uart";
+            reg = <0x11460000 0x100>;
+            interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
+            /* PCLK_UART (6), SCLK_UART (7) from exynos7-clk.h */
+            clocks = <&clock_aud 6>,
+                     <&clock_aud 7>;
+            clock-names = "uart", "clk_uart_baud0";
+            power-domains = <&pd_aud>;
+        };
+    };

-- 
2.98.0



