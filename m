Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44690606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KfZ1ADPl;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2s799CGw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kACoiev3I5xDQcw9L0FSVASObVouHfg7AIY29z9Ne28=; b=KfZ1ADPlEzyjHN
	WVP7RZGDP7TuH5aq44NY5SsCFdbrD5+3njNDttXx4dar03GGlGtVEvvPtLFgdsbwP2X9OV9xoVgi+
	HsALNwLk2SMzb8Sl3YEYkQccsE1XomwKSNSTf38TH7R5l80UmcWEFjIxgf30mAcEEjTOu/naf6e0M
	PpTaA2u8SUanABDHeRBWhpjGugQjq3D7pZTizijehQN49RtmfBYoVFLZlwnSdmt7GCZVfzxf9MHE0
	6glKG9WIjZL10b75uhmwJCT2EYiw1DH5A4Vxym0P9DAOu+DCphRdfIU/qS/cBZ4FAKeDBE7Vh5N5f
	tI5ycxB9VaacOMxy1a6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRI-00000003qJ6-2QcC;
	Sun, 13 Dec 2026 01:31:48 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRF-00000003qHH-33v4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:31:47 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2894A40374;
	Sun, 13 Dec 2026 12:31:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kACoiev3I5xDQcw9L0FSVASObVouHfg7AIY29z9Ne28=;
	b=2s799CGwmIEVyq9mJ2aiFTk0LFZ/w9KC621XeAoKH6CoVDqUPdyszQ5Dfzv0pwokOGK7iT
	9OZYPRa03HApibUDeplUlzxi/w1qArhgwP0n6P9WdClng5gWXN/ndc6W2VCI9AqNB9RNN2
	eE4522IuHhf0+lNtK/V8hspoAtu+/KlFzF4RIzDuv1Dp0E6AXbkVyd7US9UiudfaIdus06
	xu2YP2FpbcAThY10MW9s7JMZeNUsApMCiqlTIUvNPEHAm548ewMssO3ygBJnYVZv5C/D1h
	RDoG8Ah96IRaFgYqLgG6GaL19eL5Igu/zaiMQz9Q690q2KQ73Oee2sisjozkeg==
X-GPT-Reason: legitimate; this is a technical software patch notification
	regarding Linux kernel device tree bindings; the mailbox
	(alastair@d-silva.org) directly matches the From domain
	(alastair@d-silva.org), indicating a personal or business-aligned
	communication; the content is specific, technical, and lacks any
	marketing, urgency, or phishing indicators; the URL domain (devicetree.org)
	is relevant to the technical subject matter.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Date: Sun, 13 Dec 2026 12:31:20 +1100
Message-ID: <20261213013127.3204917-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173146_013548_1CA64AA5 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
controllers.

The A733 EHCI controller requires five clocks (USB subsystem AHB,
companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
DMA) and two resets. The OHCI controller requires four clocks and one
reset.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
 2 files changed, 149 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml

diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
new file mode 100644
index 000000000000..44bae0bf1ccd
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
@@ -0,0 +1,77 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB EHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ehci
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: USB subsystem AHB bus clock
+      - description: Companion OHCI AHB bus clock
+      - description: EHCI AHB bus clock
+      - description: Companion OHCI 12 MHz module clock
+      - description: MSI-Lite2 MBUS DMA clock
+
+  resets:
+    items:
+      - description: Companion OHCI AHB bus reset
+      - description: EHCI AHB bus reset
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200000 {
+        compatible = "allwinner,sun60i-a733-ehci";
+        reg = <0x04200000 0x100>;
+        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+        clocks = <&ccu CLK_AHB_USB_SYS>,
+                 <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_BUS_EHCI1>,
+                 <&ccu CLK_USB_OHCI1>,
+                 <&ccu CLK_MBUS_MSI_LITE2>;
+        resets = <&ccu RST_BUS_OHCI1>,
+                 <&ccu RST_BUS_EHCI1>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+    };
diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
new file mode 100644
index 000000000000..72c82c89a3f9
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ohci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB OHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ohci
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: USB subsystem AHB bus clock
+      - description: OHCI AHB bus clock
+      - description: OHCI 12 MHz module clock
+      - description: MSI-Lite2 MBUS DMA clock
+
+  resets:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200400 {
+        compatible = "allwinner,sun60i-a733-ohci";
+        reg = <0x04200400 0x100>;
+        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+        clocks = <&ccu CLK_AHB_USB_SYS>,
+                 <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_USB_OHCI1>,
+                 <&ccu CLK_MBUS_MSI_LITE2>;
+        resets = <&ccu RST_BUS_OHCI1>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+    };
-- 
2.53.0


