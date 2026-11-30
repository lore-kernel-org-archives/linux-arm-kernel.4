Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE302606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsgV7vmx;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GIdvrsjK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dRotjc3J2CqN+Q+1SFab0rcLNkJObBPh6dSXSd0YB+Q=; b=OsgV7vmx3Yl8kG
	SnrXcxpKxNOuLjizVNFeGnu75U0ViFR7jFtap+4NcV9StwcPWHT6X88KodYuMkmNNiX+m1IQbnlsf
	J0DVet5Gv0A2Joe6dG7MQlttoaaZal+QV57kUBbAgO5KwyAEA4mBR6zA9LOkuhl2ErXjNeq6mTahN
	HL8h4xq3NFPpPAJJN8iVKdaVvF/7qpl01lVoU+CeGszbKs2evwrIdlMZTfcYYWF50C4wKbD8TF2Qj
	wM6ZVJtRbMoHhOmtxw2SfPoPbKvkYYTJEQY2ygt5hW6mIPAVv4QB9l8wze0zbiHAJx1KqJ0ako6xw
	UqMHWIgx2JcPOMw1z76Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXttX-00000003Gaz-22n5;
	Mon, 30 Nov 2026 05:25:43 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXttB-00000003GOU-1KGO;
	Mon, 30 Nov 2026 05:25:23 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 4D69D4B6B7;
	Mon, 30 Nov 2026 16:25:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016312;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRotjc3J2CqN+Q+1SFab0rcLNkJObBPh6dSXSd0YB+Q=;
	b=GIdvrsjKrtS+mgmGDpKrTXmHVvmVAQgu0RiHJVh4ny5ep8DmA4PcRDVMlmvlhmMMNDzAXV
	7Ao5/pae85gYTBkAE78qBW/NwRD1R1m1/CjWEKpj8eTgXUis1zaR8WAtjgicIehbdgN41h
	YXRbtTEzTufmm8+5PhMff9UOSJ0JfaP4H+I7iS8mHzPO/V8lk0LejvPzCUGXOqix7TrlRS
	Pq5yD6/KR/aOGi6S3Q1PTEtR8sefmCSQhzYlmitlLTKgk7JFWS+iHWYI57E7QXj7D9LyUG
	owRrobEDKC0GvBgRF5JAFiUI0l9xgqWwHcqKgKhwpM4n7gehq84PZiHGUMlllg==
X-GPT-Reason: This email is classified as legitimate personal/technical
	communication. The sender (alastair@d-silva.org) matches the intended
	recipient mailbox (alastair@d-silva.org), the subject line describes
	a specific technical patch for a Linux kernel devicetree binding,
	and the content is a standard developer contribution with a "Signed-off-by" footer.
	There are no phishing indicators, urgency, or marketing elements
	present.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add binding
Date: Mon, 30 Nov 2026 16:24:44 +1100
Message-ID: <20261130052450.177136-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_212521_874279_59C1545C 
X-CRM114-Status: GOOD (  14.87  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
Root Complex controller.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../pci/allwinner,sun60i-a733-pcie.yaml       | 187 ++++++++++++++++++
 1 file changed, 187 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml

diff --git a/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml b/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
new file mode 100644
index 000000000000..71ff657d15c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pci/allwinner,sun60i-a733-pcie.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 (sun60i) DesignWare PCIe Root Complex controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+
+description: |
+  The Allwinner A733 (sun60i) PCIe Root Complex controller is based on the
+  Synopsys DesignWare PCIe IP and inherits all common properties defined in
+  snps,dw-pcie.yaml.
+
+allOf:
+  - $ref: /schemas/pci/snps,dw-pcie.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-pcie
+
+  reg:
+    items:
+      - description: Data Bus Interface (DBI) registers
+      - description: iATU registers
+      - description: Allwinner application registers
+      - description: PCIe configuration space
+
+  reg-names:
+    items:
+      - const: dbi
+      - const: atu
+      - const: app
+      - const: config
+
+  clocks:
+    items:
+      - description: PCIe auxiliary clock
+      - description: PCIe AXI slave clock
+      - description: PCIe ITS/master AXI bridge clock
+
+  clock-names:
+    items:
+      - const: aux
+      - const: slv
+      - const: mstr
+
+  resets:
+    items:
+      - description: PCIe controller reset
+      - description: PCIe power-up reset
+      - description: PCIe ITS/master AXI bridge reset
+
+  reset-names:
+    items:
+      - const: core
+      - const: pwr
+      - const: mstr
+
+  interrupts:
+    minItems: 1
+    items:
+      - description: Application / SII legacy interrupt
+      - description: MSI interrupt (when msi-map is not used)
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: app
+      - const: msi
+
+  allwinner,serdes-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the Allwinner A733 SerDes subsystem syscon
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: pcie0
+
+  power-domains:
+    maxItems: 1
+
+  vpcie3v3-supply:
+    description: 3.3V PCIe slot or M.2 power supply
+
+  ranges:
+    minItems: 2
+    maxItems: 3
+
+  dma-ranges:
+    maxItems: 1
+
+  legacy-interrupt-controller:
+    description: Interrupt controller node for handling legacy PCI INTx interrupts.
+    type: object
+    additionalProperties: false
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
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - phys
+  - phy-names
+  - power-domains
+  - ranges
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/phy/phy.h>
+    #include <dt-bindings/power/allwinner,sun60i-a733-pck-600.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pcie@6000000 {
+            compatible = "allwinner,sun60i-a733-pcie";
+            reg = <0x0 0x06000000 0x0 0x00010000>,
+                  <0x0 0x06300000 0x0 0x00100000>,
+                  <0x0 0x06400000 0x0 0x00080000>,
+                  <0x0 0x20000000 0x0 0x01000000>;
+            reg-names = "dbi", "atu", "app", "config";
+            #address-cells = <3>;
+            #size-cells = <2>;
+            bus-range = <0x00 0xff>;
+            device_type = "pci";
+            ranges = <0x81000000 0x0 0x21000000 0x0 0x21000000 0x0 0x00010000>,
+                     <0x82000000 0x0 0x22000000 0x0 0x22000000 0x0 0x06000000>;
+            dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;
+            clocks = <&ccu 224>, <&ccu 225>, <&ccu 49>;
+            clock-names = "aux", "slv", "mstr";
+            resets = <&ccu 91>, <&ccu 90>, <&ccu 0>;
+            reset-names = "core", "pwr", "mstr";
+            interrupts = <GIC_SPI 152 IRQ_TYPE_LEVEL_HIGH 0>,
+                         <GIC_SPI 153 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "app", "msi";
+            #interrupt-cells = <1>;
+            interrupt-map-mask = <0 0 0 7>;
+            interrupt-map = <0 0 0 1 &pcie_intc 0>,
+                            <0 0 0 2 &pcie_intc 1>,
+                            <0 0 0 3 &pcie_intc 2>,
+                            <0 0 0 4 &pcie_intc 3>;
+            max-link-speed = <3>;
+            num-lanes = <1>;
+            phys = <&combophy1 PHY_TYPE_PCIE>;
+            phy-names = "pcie0";
+            power-domains = <&pck600 PD_PCIE>;
+            allwinner,serdes-syscon = <&serdes>;
+            reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>;
+            vpcie3v3-supply = <&reg_vcc_3v3>;
+
+            pcie_intc: legacy-interrupt-controller {
+                interrupt-controller;
+                #address-cells = <0>;
+                #interrupt-cells = <1>;
+            };
+        };
+    };
-- 
2.53.0


