Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10F6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y3JUriRV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br3XR3fF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=; b=y3JUriRVnfMBCsFWm7yvdxJJyg
	n7q0THVGJRkIm9m5VjyUsETij2JLrzhQsZaq0Q+oeckvhGlJaEXr3al1T6ODv76es1Ab9K4xShXEx
	FR82MY+Z3dzKyRFIMjUjC8587oueMCnvP9eXLu0gvIAGdKoWxAjR4+2oYs8UCbIlj2ASqrDlbWXBB
	ytx/6oAns0GzjBAgeUoopte2quLfwUKyytzpNwQxjIcAvN1OONBzLDwUVXLDp8gPrRkGf0e1bXa3b
	VbTtSAy6JoknBJQuXD6ZYkvMrw6SJejerPvUYCX8ts4zGgGKjxywaM7tsA0+R6qakKxPynhqSDNHY
	UoHR4cZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZRb-00000001NRu-3fVX;
	Fri, 04 Dec 2026 19:59:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZRN-00000001NOG-3Yio
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:59:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48B3361DEA;
	Fri,  4 Dec 2026 19:59:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796414373;
	b=EvhfsnK05dUvsNZ/lXV3O/8jH3J4DSdgBIyDf/kOZuPLNPzdu8KlKoykQboWn7YaoRLq
	 bdtb8aEocFwqYWgDK+tmU943QqNlL9dj7jZGokjZylnq4LcNlJKlhP1Havy7rmeXgSkRJ
	 iubdztRY2yKyTBxj2RiwJIc7NrSheWW9KZFSytoft6lHji5dNnCUjmA71sL+bP3r/C9S6
	 9DfFEF2pwJTThgUKuUAkdhubxtslatjPqsmiVuPzendB0OTZtMMRP5DbjJW23eWLmUiEU
	 hROc6gD2rMT7mn86raukJBOGQHRdVh9iTJrStK3P8zk5xmkkFBmUkWGDRr7dXAh+8hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796414373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	b=kj5fRe4s9cA2dodOc6dnGGEEY9r8IqCM6NrHSyH+BzOfm2E6C06ScEitcIM7+KJU3sQM
	 /KJj+HlLMfSDYUNNTo2D+BWPAPA6f+KetLcAtm6bxnAHtUz2eYglPGOxZA8VUY5oegR18
	 5Bt4Fi1JR6XcVlSAOuSALeXWeeavDQR2A2z9TfMzdaM05hmTgVC1s1Dkp5NyyFjlXNPkJ
	 BQz1vk3OTaU4TvowvUpG8Jn66DnTm7HEk4dIqu0O0GLhOMLJirxphkOsVmdFhuKrF0RJ1
	 Gh9BzDjnQkfiKLqsef9F2JP+DTS95ydeF6OynYUbUjTCpfOI/2rrcPKvBD/miUyLKZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E544A1F00A06;
	Fri,  4 Dec 2026 19:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414372;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Br3XR3fFXfq9SQxKNLvbaKtq8jl7KNWNS127YqZ5Mx45SFN5+HUeKK6/XXvqq7TbN
	 SWqgBdDFMaL1LiVLMDcrFNWqi6yY5mhu2waRLXWFzrI/TgxAz9N4sMequyUk/KOCiz
	 x1vV14vwkkqgL5Mg5Ymzdbd9Q4C97uVa8KaaKV2XqT+48MikO2dI8j94Zhb+2TIqUr
	 4JYDkDlQ9rWRSuokBnpzUyCGZfZLfbF81GOqnnovORYiirsu4hXBXpEXxpvcCLzWQN
	 QRTZnwCF1Ww+KA4oDqbClw0QxYZfcblkZZh0PITeKvvR2KILFtSqEnSaMjeq0KZdOJ
	 rJ2v6vvjrQ86w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E8AE50010;
	Fri,  4 Dec 2026 19:59:31 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 22:59:31 +0300
Subject: [PATCH v7 2/3] dt-bindings: interrupt-controller: Add Cortina
 Systems CS7542 peripheral interrupt controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-cs75xx-intc-v7-2-c5e6e23a1a8c@gmail.com>
References: <20261204-cs75xx-intc-v7-0-c5e6e23a1a8c@gmail.com>
In-Reply-To: <20261204-cs75xx-intc-v7-0-c5e6e23a1a8c@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796414369; l=2391;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=jD8hrhg8hRRxc3PKTmHsPeFKxEokD4uGAIkAKwH8FAU=;
 b=vVbTN1o/0jC7G+ZPZ/mywRIJ7ErWobV8Xj3fJPsj0ZycaItTL/HG1yMceTQs6DnhjCPAicpWU
 D9QHk2pSVKSBbgxJlo001Fyhl/QYfV+gbzAgtr/1f3zCHe32tD7MdY3
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

The low speed peripherals of the Cortina Systems CS75xx SoCs share one
GIC interrupt. A small controller in the peripheral register block
reports which of its 15 sources are asserted and allows masking them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../interrupt-controller/cortina,cs7542-intc.yaml  | 57 ++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml
new file mode 100644
index 0000000000..2963acaf7d
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/cortina,cs7542-intc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 peripheral interrupt controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The low speed peripherals of the Cortina Systems CS75xx (Goldengate G2)
+  SoCs (two software interrupts, two timers, the AXI bridge, SPI, the five
+  GPIO banks, I2C, MDIO, SSP and the random number generator) share one GIC
+  interrupt. This controller has a status register showing the level of the
+  15 sources and an enable register to mask them. The sources are cleared in
+  the peripherals themselves.
+
+properties:
+  compatible:
+    const: cortina,cs7542-intc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description:
+      The number of the source, 0 to 14. All sources are active high level
+      interrupts.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    interrupt-controller@f0070004 {
+        compatible = "cortina,cs7542-intc";
+        reg = <0xf0070004 0x8>;
+        interrupts = <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+    };

-- 
2.53.0



