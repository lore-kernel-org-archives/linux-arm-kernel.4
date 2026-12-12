Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7F0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyEQ00VV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsQVEoTc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FozkuXtQnwet5IxThUGKaDOT5NQScFuP93oDOhCeVC4=; b=vyEQ00VVeRLMO60pcULty3Wfuw
	Xi3O8cacjN7UVWUDbfF6d4axkFBtUdR9nojaMt1iTGkZUCd7hynW7AGZs7KDvgnpzZeTNCP9MiP0+
	2sSqXtuBfpDlN1RjX4/tWmwf44Jt8MkAdCNJx+JalDsOmR32idKosLQt7hx5zc3Hov/I076ZqS216
	55aLO2u4Q7uxdX50IaQq7bwLtU74hYzW1C0c+6MawGnhRP+5FFMtT7WtgFZQTc4dZ4kjK5+SZy321
	UmPjv4aqAiNuop7CHybs/HpYqjtjQQ4rxApmGEFx00syl28HjKEj0vaI3X9wAjD004YQdlNUEqdW+
	+N+CyGbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIL1-00000002g2n-2cml;
	Sat, 12 Dec 2026 08:20:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKg-00000002foQ-2MgX;
	Sat, 12 Dec 2026 08:19:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50B9641653;
	Sat, 12 Dec 2026 08:19:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063594;
	b=WzFRnYZB4Azp64+oT8JQo+WH12XkhWSScGxydJAkLkSazML1y8ZRTDBwh+9bPLJwwORz
	 rE7N6A3qltrcVvDJeTYSn965dqJaJyY+W6pOMnwJvr4L9IPE9D9AQv2R+WiFxOuQH1Yt5
	 Tlf8CJOxX4vKWjC2CFRWX4QAWM+LPijceia1a2xE387yISVgoeTpPG2JGGAiPq5+cbdZM
	 5jUNVmo1osnzcmG2y6sDzgpB6xasksHL7jfUubggxcZDIIjyyulr4zTmba3va+20tPNCn
	 X3/j279WPfAbXswKff1p3jpHVFyt7RLexKjy8eYKpTDWDWssh4nC8iRoGE2kxrHWmxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FozkuXtQnwet5IxThUGKaDOT5NQScFuP93oDOhCeVC4=;
	b=xSMbtDkpGAyaU3yO10i+8sDYYv6TuGt36QqoyoxLHDDcfWPXGxr0b4Yw72XWa/FBTvAl
	 Q663a6xD9B9mw1yxe2Dd9XE7sl3M72Nj7THoNSVcfDgTTGnruPg9Ee3ZkWg1M7ohapFse
	 bHlVGxGpjYdFwbyExnI7em6BheW5+WHLeqzVHa0lEItuzrXt8HLJkSbJJ4MQCXyqG67mU
	 lPpe5GGDR/dfqFWwc/AyKk26ktOWZOCegu7mxqtsQoFlHNqjFNurgbj07vQsh5x+XFa0k
	 b98KN+NIp5dJu1zNQ6fXkQL+vKRXS3wKHwNh2dLFsRjjyUXsIi0tjazaoFMzCRYdxZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C33121F01562;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063594;
	bh=FozkuXtQnwet5IxThUGKaDOT5NQScFuP93oDOhCeVC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QsQVEoTcgDGbmOZE5DGGj150Ja1OfgMPkgj3h2r3AnxUyi9y28yNMw+ujZWBiRrHP
	 RRkRa8zzpORBv6Q8a7ECyU7dc9Du+BkH3FyuwY0PI4fYY/a89d2AevQFIhhZosho5J
	 xiMzUcGCttk/vXVgM7CQeyCrp1N1LBuLdd5BTfAqobsPfMk5rL67nXAAsQcit/PLn3
	 57bgGRjwTNVW68Eygg5DCsZfkTtHaUgHCusDJlEeueQ4fZwu1ki+GWE9XvYg/c1ipT
	 kYM7XwF7VTCfIr3QoXyO29ZsoMXPOl487yC7UyApe8sOxTJFKr2cUycKpi6Rdtgl4Z
	 +P4mgo8dSt1Jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8B5A52D4B;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:53 +0300
Subject: [PATCH v5 5/7] dt-bindings: PCI: Describe the CS7542 host
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-pcie-v5-5-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=4765;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=rCU17Lj4R0/zkFaXBqARfDzCuhrspTKczGFk32dy5eE=;
 b=AfCV3DR060kj6ZdRuYhL8WhRkKMkgPnR4CgScmJbzdP2JcX+vtwHlq3aP6UwV/zM4d2wTcsF9
 W7q4hJ8HOa0D6uWVHSPDLDF2qU4jWRH120JdRxDR/XH0OFdpIH3d3qr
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the DesignWare host wrapper, clock/reset/PHY consumers, combined
interrupt and INTx domain. Document the root configuration access limit.

Describe the shared endpoint GPIO on each Root Port that uses it.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/pci/cortina,cs7542-pcie.yaml          | 165 +++++++++++++++++++++
 1 file changed, 165 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
new file mode 100644
index 000000000000..dcf24e723c69
--- /dev/null
+++ b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
@@ -0,0 +1,165 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pci/cortina,cs7542-pcie.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 PCIe host controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  DesignWare host with a Cortina application wrapper. A single interrupt
+  multiplexes four INTx lines, the internal MSI receiver and link errors.
+  Root-port configuration is accessible only below offset 0x200; the
+  DesignWare private register bank starts at offset 0x700.
+
+allOf:
+  - $ref: /schemas/pci/snps,dw-pcie.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-pcie
+
+  reg:
+    items:
+      - description: DBI registers including the viewport iATU
+      - description: Downstream configuration window
+      - description: Application wrapper registers
+
+  reg-names:
+    items:
+      - const: dbi
+      - const: config
+      - const: app
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-names:
+    const: msi
+
+  resets:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  num-lanes:
+    const: 1
+
+  reset-gpios: false
+
+  interrupt-controller:
+    type: object
+    additionalProperties: false
+
+    properties:
+      "#address-cells":
+        const: 0
+
+      "#interrupt-cells":
+        const: 1
+
+      interrupt-controller: true
+
+    required:
+      - "#address-cells"
+      - "#interrupt-cells"
+      - interrupt-controller
+
+  pcie@0,0:
+    $ref: '#/$defs/root-port'
+
+patternProperties:
+  "^(?!pcie@0,0$)pcie?@": false
+
+$defs:
+  root-port:
+    type: object
+    $ref: /schemas/pci/pci-pci-bridge.yaml#
+    unevaluatedProperties: false
+
+    description:
+      The single Root Port of this controller. Endpoint PERST# belongs to
+      this port, rather than the host bridge.
+
+    properties:
+      reset-gpios:
+        maxItems: 1
+        description:
+          Optional active-low endpoint PERST#. Ports sharing a physical
+          reset line refer to the same GPIO.
+
+    required:
+      - compatible
+      - reg
+      - device_type
+      - '#address-cells'
+      - '#size-cells'
+      - ranges
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - interrupts
+  - interrupt-names
+  - resets
+  - phys
+  - num-lanes
+  - pcie@0,0
+  - interrupt-controller
+  - interrupt-map
+  - interrupt-map-mask
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    pcie@80000000 {
+        compatible = "cortina,cs7542-pcie";
+        reg = <0x80000000 0x1000>, <0x80001000 0x1000>,
+              <0xf00a0000 0x100>;
+        reg-names = "dbi", "config", "app";
+        #address-cells = <3>;
+        #size-cells = <2>;
+        device_type = "pci";
+        bus-range = <0 0xff>;
+        num-lanes = <1>;
+        ranges = <0x82000000 0 0x80200000 0x80200000 0 0x1fe00000>;
+        clocks = <&pcie_clk>;
+        interrupt-parent = <&gic>;
+        interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "msi";
+        resets = <&pcie_reset>;
+        phys = <&serdes 0>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0 0 0 7>;
+        interrupt-map = <0 0 0 1 &pcie_intc 1>,
+                        <0 0 0 2 &pcie_intc 2>,
+                        <0 0 0 3 &pcie_intc 3>,
+                        <0 0 0 4 &pcie_intc 4>;
+
+        pcie@0,0 {
+            compatible = "pciclass,0604";
+            reg = <0 0 0 0 0>;
+            device_type = "pci";
+            #address-cells = <3>;
+            #size-cells = <2>;
+            ranges;
+        };
+
+        pcie_intc: interrupt-controller {
+            #address-cells = <0>;
+            #interrupt-cells = <1>;
+            interrupt-controller;
+        };
+    };

-- 
2.53.0



