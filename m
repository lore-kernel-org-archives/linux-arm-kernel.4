Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CD8606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tT3VJX/u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOHK+bdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5Us6Z/zLDb76CR/1GX3K97VzlvSCXdCuZqF7lvm1wAA=; b=tT3VJX/uTomjDe
	f4k6D60X17vhL/pIsTlurwX4f3HjuWENA/Lbpt+RCt1Q0McSF4DE4vtodrE88tiyesPE/x5dlk6dc
	Gh4ntRhQpBbpxFKPMYjKKKEW6ZyoWph50BYYW4JEqU28wJKb12m61b7j6Fe3nsmIPranbVSsakqbn
	KBvNf9oUwA1100D4vZvR2s5EYXOot4L37EmSpWA0tb1lv8uQW+fMlfrYmZEN4vUryah5c9ZZN8GgV
	YagzswfHn4hO14OKU/yJhri7Oyou83XjKnmEKw2Lmsq/rpWaN8G4PqwmSuZ9oGla332/ixqDWGA9w
	tx0CE5irkKXwmKbE+Bjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSXu-0000000AcpV-05o0;
	Tue, 15 Dec 2026 13:26:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSXp-0000000AcoQ-1Lup
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:26:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF11D62446;
	Tue, 15 Dec 2026 13:26:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB5D1F00936;
	Tue, 15 Dec 2026 13:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341176;
	bh=5Us6Z/zLDb76CR/1GX3K97VzlvSCXdCuZqF7lvm1wAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOHK+bdTcDOaDZ4q9ruM27Lt9aBHFZ0GmmvsKzHKTSGDhmOrIGx/nCVByCD44sb6a
	 QWQkyo57hS9SBRy1TbxmYLjZgvp4z4EofH1EP/0biNzJp70Jn4pe7mwNlWr/o3KIdi
	 Ur3Up4AHIlGl+75nPzhYIbQ5yIJ6fLZJpMDcPEkSdo5YZ0uqVrdWOCKxMKZT/nLsLN
	 UtdKWHlkWhZdyAnN8Cq8grdEWGxp94GZ/qeKlZpSX4/z8/Jd6TUZQd63zOkVE5y+CR
	 ss38PyhZUQuiuBidpUNRd1dScwS80GVKGwppmD0aIy3CU3xvnVABPRATGiK5va7BNf
	 PV2Vr7jN6ynbQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
Date: Tue, 15 Dec 2026 21:05:40 +0800
Message-ID: <20261215130541.17085-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215130541.17085-1-jszhang@kernel.org>
References: <20261215130541.17085-1-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the Synaptics SL2610 integration of DWMAC 5.40a. The PHY
interface mode and the routing of the shared MDC/MDIO signals are
controlled through system-controller registers.

Add the compatible to the common DWMAC schema and show a PHY connected
to MAC1's MDIO bus in the example.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 134 ++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..619c389d8838 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -120,6 +120,7 @@ properties:
         - sophgo,sg2044-dwmac
         - starfive,jh7100-dwmac
         - starfive,jh7110-dwmac
+        - syna,sl2610-dwmac
         - tesla,fsd-ethqos
         - thead,th1520-gmac
         - ultrarisc,dp1000-gmac
diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
new file mode 100644
index 000000000000..8c21139f9c10
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
@@ -0,0 +1,134 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/syna,sl2610-dwmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Synaptics SL2610 DesignWare Ethernet MAC
+
+maintainers:
+  - Jisheng Zhang <jszhang@kernel.org>
+
+description:
+  The system controller configures the Ethernet PHY interface mode and
+  selects which Ethernet controller drives the shared MDC/MDIO signals.
+  The Ethernet controllers share one external MDC/MDIO interface. Only
+  one controller may contain an enabled MDIO child node, describing all
+  devices on the shared bus. Other controllers reference those devices
+  through phy-handle and omit or disable their MDIO child nodes.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: syna,sl2610-dwmac
+  required:
+    - compatible
+
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: syna,sl2610-dwmac
+      - const: snps,dwmac-5.40a
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description:
+          MAC CSR clock and reference for PHY-interface clock generation.
+          The CSR and MDC logic use the undivided clock. SL2610 divides
+          this clock by two only in the RGMII/RMII clock path. In RGMII
+          mode, the DWMAC IP automatically selects the transmit clock rate
+          according to its speed selection bits. This clock must run at
+          250 MHz for RGMII or 100 MHz for RMII.
+      - description: Peripheral register interface clock
+      - description: PTP reference clock
+
+  clock-names:
+    items:
+      - const: stmmaceth
+      - const: pclk
+      - const: ptp_ref
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-names:
+    const: macirq
+
+  resets:
+    maxItems: 1
+
+  reset-names:
+    const: stmmaceth
+
+  power-domains:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rmii
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+
+  syna,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: Phandle to the SL2610 system controller.
+          - description: Offset of the Ethernet interface control register.
+            enum: [0xa18, 0xa3c]
+    description:
+      Phandle and register offset used to configure the Ethernet PHY
+      interface mode. The offset also identifies the Ethernet controller,
+      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
+      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
+      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.
+
+required:
+  - compatible
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - phy-mode
+  - syna,syscon
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    ethernet@f7a06000 {
+        compatible = "syna,sl2610-dwmac", "snps,dwmac-5.40a";
+        reg = <0xf7a06000 0x2000>;
+        clocks = <&clk 13>, <&clk 45>, <&clk 15>;
+        clock-names = "stmmaceth", "pclk", "ptp_ref";
+        interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "macirq";
+        resets = <&rst 6>;
+        reset-names = "stmmaceth";
+        phy-mode = "rgmii-id";
+        phy-handle = <&phy1>;
+        syna,syscon = <&chip 0xa3c>;
+
+        mdio {
+            compatible = "snps,dwmac-mdio";
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            phy1: ethernet-phy@2 {
+                reg = <2>;
+            };
+        };
+    };
+...
-- 
2.55.0


