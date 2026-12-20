Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3F2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNAvOqoB;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=pS1BBHjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ADEu73MAoB5sVRpy53tl7smW5RNcLNgpAqP+HuweseE=; b=NNAvOqoBg5AkSm
	fpKR6BF6in4OU1FMPg0WNGhQIowWECjaFKtyZLew0Cv06QZ0Ji4Xx4bqn2Wuydn4ubMt0XFlgzzMu
	iUZS9paVTVPAJf/9e7fOkzH5a0j3quIRoHV+8gaRSK9xG+B950RtgmQuNQdaOIxctEpJ0c/tD491a
	os7L0pcHdXy+4KsY/Tkx8qaAhcmKLqu13f4ljlyrcGEa5oY2enmWZZ41QotPG7yM/XyeJrxupcyCN
	7bfggq3a0kgdJ8X3v0ujbJ1D/zzii4GVdILx9+yxqFCKQBv0EUBM50luVHNUJ3ZLCAfxB9Za0LGIB
	AFhNIusNF28+fsztEutg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPSs-00000006qHN-16Qb;
	Sun, 20 Dec 2026 22:33:14 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPSn-00000006qFj-2qhC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:33:11 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id CF803405B6;
	Mon, 21 Dec 2026 09:33:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ADEu73MAoB5sVRpy53tl7smW5RNcLNgpAqP+HuweseE=;
	b=pS1BBHjlrsfyNGYKbBOtA9kYgarR2QUFHYb4aXpTDKw9Mdh4ZMW9WEJGaD82HziIsEjBgs
	T1GtMlsm3NyGQC+ldF6Aj7gwWUrdqaDSj9yejSgVATVmMvKXH21OJmYowxYFJ2Y8W+S9iW
	Cu90qIQLBQYlSwPTsttoxoRdmF2gwmS7g5ScJbtRnm8t+Bg3plKl1Z6lGtOV9VMI/f1axY
	UNIPBDKya+GqWSYqDCt91VMv3NtJFHLaLRQrP/x3dx01R/n3GSu1W9k1JKEK6wAYvOJGda
	+m9St8YrtcOyUlJ7HlEy5zBdBoxaX4CVceRExCGHtFOqK8Uw8MqMeTvvhdz8Bg==
X-GPT-Reason: Legitimate technical mailing-list email: a Linux
	kernel devicetree patch "[PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI" sent
	by Alastair D'Silva <alastair@d-silva.org>, which matches the personal
	address alastair@d-silva.org on this server. The only URL domain
	shown is devicetree.org, the expected destination for DT-binding
	patches, and there are no marketing, urgency, credential-request,
	or brand-impersonation signals. Body is plain technical description
	of EHCI/OHCI controller clocks, resets, PHY and MSI-Lite2 power
	domain, with a Signed-off-by trailer matching the From address,
	consistent with normal kernel development traffic rather than
	unsolicited mail.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Date: Mon, 21 Dec 2026 09:32:47 +1100
Message-ID: <20261220223254.3478569-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143309_894946_D6439007 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
controllers.

Each controller uses its peripheral clocks, resets, PHY, and the
MSI-Lite2 power domain for MBUS DMA access.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../usb/allwinner,sun60i-a733-ehci.yaml       | 78 +++++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 73 +++++++++++++++++
 2 files changed, 151 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml

diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
new file mode 100644
index 000000000000..51d46b576b2c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
@@ -0,0 +1,78 @@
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
+  clocks:
+    items:
+      - description: Companion OHCI AHB bus clock
+      - description: EHCI AHB bus clock
+      - description: Companion OHCI 12 MHz module clock
+
+  resets:
+    items:
+      - description: Companion OHCI AHB bus reset
+      - description: EHCI AHB bus reset
+
+  interrupts:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+  - interrupts
+  - phys
+  - phy-names
+  - power-domains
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
+        clocks = <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_BUS_EHCI1>,
+                 <&ccu CLK_USB_OHCI1>;
+        resets = <&ccu RST_BUS_OHCI1>,
+                 <&ccu RST_BUS_EHCI1>;
+        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+        power-domains = <&msi_lite2>;
+    };
diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
new file mode 100644
index 000000000000..b8f23e8e532c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
@@ -0,0 +1,73 @@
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
+  clocks:
+    items:
+      - description: OHCI AHB bus clock
+      - description: OHCI 12 MHz module clock
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+  - interrupts
+  - phys
+  - phy-names
+  - power-domains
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
+        clocks = <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_USB_OHCI1>;
+        resets = <&ccu RST_BUS_OHCI1>;
+        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+        power-domains = <&msi_lite2>;
+    };
-- 
2.53.0


