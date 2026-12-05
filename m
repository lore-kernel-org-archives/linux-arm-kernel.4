Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49082606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 20:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4hrtIGT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+XwJ9e8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=; b=u4hrtIGTQMjXk7V6Fmb6LRP+OS
	W2pnvYCgNWKiyEvln4c6OoozcOJNWq/AjnRgoBd7MVajkLjoQG1gihiusK83qkTcf/74rHvabNXka
	23i6Q96xW86KcHx4pe6ArX9hNeK55vcPJENuupcq40hoft8snesuvuMXMvIzPSmnRnuZgAafBrpnv
	TP30Pde+/pkTka10pMBGUtmDyzvxLc3O4Oorhi0kVwZkpw7jqH3ls2EAgS11QDudgXqqYsnB6PJfl
	9FhPj5w0r3eomWuG86pY92W8HFuzDCgCcDbBR03ow0FNID9vivi5K28sDUhUcINchYDm7I73ay39C
	RCBl6Hng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZvvB-00000002q9r-2X8P;
	Sat, 05 Dec 2026 19:59:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZvv5-00000002q6c-2J1o
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 19:59:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84A0461389;
	Sat,  5 Dec 2026 19:59:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796500782;
	b=TpEZ3j1zMBdPrYsFu9d3+nlm5KRhYUSOPaPw0FIhPueyb7FC2B0PTTv/XsTCZzraMfcB
	 g22t0TlISd/s+I8xXLEDm71XNBvQPDMOtibMqpxKFCBuVceZI8F8e2e+EJNCgTGlB9Sjf
	 94vW14nbHPuexo4m60yX/hs9YU4VX8/1NIyWwLGpA4DO+ZWtWqdp4bddNUFottIQCitIF
	 HUSMQrUT8K56Xh1fpOz8+Wd3iU6uWYjK1oHbp3fpQObdRkkncz/NWdaxbxVllCBUudT7M
	 gJnrmJ8DS9h/t5jl/KmVb6S/Z9PVoCCBakeGXl6MowC9GZN5I9hL6FlahrqFsUKSJlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796500782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	b=TOVNagGVePv7P8maPwJlsw5K28B7QdbmLNI7zCDTWPR9avNRI5byky3rZKzvU7S5szgz
	 1Iky7Stz/TIyF9qrg9KFlyuIYVFNjO+cXar2jtziSCus7nI4/riekZnt76iwOGUY0yITN
	 LBl18lpFuERlOKkVYwAFSSaVRmBWoFuDUxdDt+7UJ7Qa6jixTbOnRJxOJZitZZzPoFh4W
	 ekcDqoS4BeHroyYmZjY/90/FwfV4FIaajz7CWLEHEgTDhrg50AVpmXVrFdzCwMlykQ7Rc
	 URxhF7VXNFesvLsAbMC8kqjUkKoo95AJMdiqPcqWaJyMohSwQmboVOeOKoOv8WK6qhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52CC21F00A07;
	Sat,  5 Dec 2026 19:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500782;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l+XwJ9e8iMTBeWcNLXOYqYl71COOQFgveK6r6MvWa1Tpm43x12AqjOLwhnH2qgPY+
	 0FxmwVk6jeARUMw5o81/I/mLtnbf+vNDpgv9J8BL3z768bT6GT+nk1/RBZ1AOeiPus
	 6TGlpvqOzMrdf2qly7WbDFiOYO92cCU+e24xbQcnjfKiYoYg32P4LXJvwAn91Q0jvi
	 6NYxPQ8vGTwwGiLvmrEOwznp0PGow790mplTnA+Bmr6kRxkhYkeh2bpuSvfj1tYttp
	 D/ogDxz7dFEcti4SDPQ+ZCRWys/71ZksisbnpwopkYK+rwB1KDTwMw8bcFrRfxXGcU
	 X30dVrTenG4pQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3A1E5047E;
	Sat,  5 Dec 2026 19:59:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:59:41 +0300
Subject: [PATCH v8 2/3] dt-bindings: interrupt-controller: Add Cortina
 Systems CS7542 peripheral interrupt controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-cs75xx-intc-v8-2-a8159d212d38@gmail.com>
References: <20261205-cs75xx-intc-v8-0-a8159d212d38@gmail.com>
In-Reply-To: <20261205-cs75xx-intc-v8-0-a8159d212d38@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796500779; l=2391;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=jD8hrhg8hRRxc3PKTmHsPeFKxEokD4uGAIkAKwH8FAU=;
 b=3Zm0du/4iXVCg6M9U2z7vD/Rp+Qjx5AGw8GMtSwE8BDrwJ1LlkwB9CrKTWC5KKGPvAQjfIdZO
 GtCQNJTF4bSDU6uTx0DiN+44QtsRzEMUfNI/zleQvH9piQKVAcTaeiG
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



