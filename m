Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93B3606A698
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2VwPEuBc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5FyNChU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=; b=2VwPEuBczCFk4sb/tqUC0HI7rh
	p0IXECXL3stUB5H8q5X0NSzqPbnWM9+D4bqwAT6zlSW4WFZFvqQ7Ec0GwtUzn94fj4AfVf1ZI0jVf
	0bxZuc7+8hTeCnKG6aXgtOL5jKRRhYnmmdEkw15JlWCBfz1dhvm5VuAMpAqr7a5SC+lX022YVaBvP
	81WZtJ+D0ilHj4bE0cHjYypcNyxNV4kKTWdkP+RLtMZegsuZqvaziWUIEUALjNyTWywFxPi8rWxT7
	pAf0Hn+JeRVyVsC9gJROSgMBmh9o7wHrtORwF+VMcl/uHLCm/oikidGJf4UoasLg6ewMdoTl7ounQ
	jE/GiC9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrH-00000005t5z-2kV7;
	Sun, 20 Dec 2026 09:05:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr9-00000005t1C-2Rkg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 587E044F52;
	Sun, 20 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757527;
	b=sWxK6mKiZi+gEea7urmJPWft11zYau82/d6z8NyeLxj2Bz40Sd5QvE+Laj91vH3pxINl
	 0BtQQNGY+PSG35Yn2OIus3qB2JM34fI3qcjOSk6yqbjmdAjU8vjHjW/DX4IBJ4ldZuZ4K
	 7hD+4/gRRCCQhOzeefCSTck8q6kPWIlceKie9UJvmoXgdMGzd9KG7wklZX7gguy0f/Y3u
	 TLBcm8TIlXNVyYiATaml5x+NIvnVkq45P2rLFF99IrkZb/mKUFdntp+EviZ1OR1+Z5oLj
	 6Ri3E3JBrr8CsUg/Rfbf69KBr4FaKcffBbIiJuOdZX50m6WhpauUFf71yVSE6vpST5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=;
	b=CLccgltToN4uCRCCI/XqMPM9z4+L2VpweA6U7Twy+lu44EfGMU9sH/fD/ZSg/nPHc4Yv
	 W6CZqpSX7AYt7JzPBuOP5Eei4Q3aG3c832w0FQ5OE57EwJlF6bYColFAaoOGSdVhsKi5H
	 W/Aaote3BG3c5CXAKe+UZWApTkVA/LVv5co66u6qIU0Ur1zAKSxbdKklEJfe7oNASP7ZT
	 CNdJkMVyzZWxfAWs0jcrvP+zmu6mCkd9wUb4IJXRcSUK86rGlBdUu9+KMdPShEuvH6GxD
	 sfVquQCkKyvoJ7ZOOOsGytzAytLAjB/bHWFaR87AyCL7F9iSJcceitVtLt+NWywXAKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B52661F000DA;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757527;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S5FyNChUQJUkmfoxATx2MFsorS4cG1SDhot53J4yYJtVKrUxfPjBalrfN7SLnqQIN
	 WABKpy8k6BZGkuQt8hFlbDnywSajz6twWlPH/rRM6cR3brqisAp3+ZfZ8sWb8kyeDb
	 qYIBXPq5632ilbHGvNFevFUaDakBUBhZnWhNpNaLEdxTYf8Phd/AwwnE5stiu3GN3v
	 Aj/osIirHeJQFGXz4lUwTZvaSDOdVMuPCpH6mN8ezXqpIoK/h+sC1h/Qg8yoRlSXqu
	 MLcTs6cFWqobqBvstxINlEBGkh4nid0EQqDd1WbC560MC69SzUhj7E+DsEDbBTPzfg
	 ucLWlSzNvAkYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4115F55C03;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:25 +0000
Subject: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe
 Exynos7420
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
To: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
 krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org
Cc: mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757525; l=2993;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=1ho6m5Jrkd2cvixH9VE08qVznJmiqSw9beeCzEmDl8U=;
 b=Xpon43ue92dQVM6U7N0mK0XjCZ2VP8Ji9j/SPp8LyI3a92WZFBOcpCNeN84S4aCf2A+XvP5sW
 ZS2MMNpTEFqDQl7DcAxBk8spkGigCwYjuuiMMu6R/HLySZ9jeZg6oIZ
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7420 has a single LPASS TOP resource. Use the audio DMA and SRAM
bus clocks during reset. Keep the two register ranges and the sfr0_ctrl
clock required on Exynos5433. Child devices describe their own
registers.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 58 +++++++++++++++++++---
 1 file changed, 50 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
index f154103..264391e 100644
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
 
@@ -32,3 +35,3 @@ properties:
   reg:
-    minItems: 2
+    minItems: 1
     maxItems: 2
@@ -57,2 +60,30 @@ required:
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos5433-lpass
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: sfr0_ctrl
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        clocks:
+          items:
+            - description: Audio DMA controller bus clock
+            - description: Audio SRAM controller bus clock
+        clock-names:
+          items:
+            - const: dmac
+            - const: sramc
+
 additionalProperties: false
@@ -67,2 +98,3 @@ examples:
         reg = <0x11400000 0x100>, <0x11500000 0x08>;
+        ranges;
         clocks = <&cmu_aud CLK_PCLK_SFR0_CTRL>;
@@ -72,3 +104,2 @@ examples:
         #size-cells = <1>;
-        ranges;
 
@@ -99,4 +130,4 @@ examples:
             #clock-cells = <1>;
-            pinctrl-names = "default";
             pinctrl-0 = <&i2s0_bus>;
+            pinctrl-names = "default";
             power-domains = <&pd_aud>;
@@ -112,4 +143,4 @@ examples:
             clock-names = "uart", "clk_uart_baud0";
-            pinctrl-names = "default";
             pinctrl-0 = <&uart_aud_bus>;
+            pinctrl-names = "default";
             power-domains = <&pd_aud>;
@@ -117 +148,12 @@ examples:
     };
+
+  - |
+    audio-subsystem@11400000 {
+        compatible = "samsung,exynos7420-lpass";
+        reg = <0x11400000 0x100>;
+        ranges;
+        clocks = <&dmac_clk>, <&sramc_clk>;
+        clock-names = "dmac", "sramc";
+        #address-cells = <1>;
+        #size-cells = <1>;
+    };

-- 
2.56.1



