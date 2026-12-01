Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88647606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GFoq52HB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUpEwavj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ArazswV+VHdeM/NQtkHG9leZFPeYUJN2lZDgzSqZYYE=; b=GFoq52HBT+fk/iEhmD3OmLFNQA
	Z0T7f+uLWCOdTuYqE/yjiNw+aQqHXGsjJgZsL9dALe1DxQsbN+jqSovGZMTU1OKNLPB0sZQeRtxh+
	7ElBFXJe8tEdM2aFzW2nx02UwrPQQEmvFPPSlIgyfy0FhI5pUXop5JMvZWmmImjGrqH3Dp8eU/TlP
	GTRYmL+Oy/QizR5M+YqP61w3MgUe95NRZx3ZhA+iOF0lv0dvDX+teiQtm2WSxmsFjUZ4RqqfrQIbu
	Gou/wm+XZUBsi8/efZE7lwP+XLiqrelnLWDJRORiyP6NYv1j2zwY+Wga2KXWfZOcglmOYTTjMYcck
	9XMoEorg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHqr-00000006qyl-2FOm;
	Tue, 01 Dec 2026 07:00:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHqo-00000006qyC-2PTJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 07:00:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9E4860F3E;
	Tue,  1 Dec 2026 07:00:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796108429;
	b=avRCHhrKegqFTkF9ppu59QbfbNzPQCkZHLm86fo2Qmgzuh+acIEmhw6h1UCRFqM718Pz
	 iw3Wmtqx1Uo3uiMPLrJXkno4ed7V6wLID7KWJufFYen7V1fPruk/x4gCAVlnNh+6M3wxF
	 h17Kns1Y2noQLOcwshQ9TkgHG5PRC9xMOE8ODaQ0hE8xE/1/NehwZQJ49JSk2dCXDo4Ev
	 ngcopf5FlUWk1JGDP4r4UnYkhXoZzUJ4kZv7zVGJnanZtHs1KRlC1wyBUJaVD2PYfmyGn
	 z7S7zW7Caa/dgo9brlFnvdu2yT1iG1XTW72U3IDmoZBuDp6wnDnkan2oMcIoUlqswxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796108429;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ArazswV+VHdeM/NQtkHG9leZFPeYUJN2lZDgzSqZYYE=;
	b=irPKOL2jLwUpBZBpM3f7uzF2iOXhly/JacQ5JrYk8uIoVKfEmgiEM93un1TZ5y1nKx43
	 WmgZ0fj6CMQIXSQlHu+LhIlAt5hV74K9FbwsLjPq/fiDIqTaNnK27IeWIA0nMRrSl08am
	 VeDxazwR/KSiJa/9F9+kn1td26oXRuN0wd68zqyOQklknu2hyICP5pvMsZyrNv68aCNxt
	 ZPIxbS48JTSjxF87l6I8cFtHdg2ImL9ELiVlI0GQZLmRfKLoUcriirYQwHJGrJomYMteb
	 aPvU+uo2wzDMGtQLhXnWWTCjVnV3vcrp3KbmAT92xnnTSyeNENEltHMAA5uwVYYRjXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5575D1F00897;
	Tue,  1 Dec 2026 07:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108429;
	bh=ArazswV+VHdeM/NQtkHG9leZFPeYUJN2lZDgzSqZYYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GUpEwavjsqJLzX4vWVQXGdrHSGxrwyLEUB/cyxj2F/QWlHB6ujFTP/t1YlAmllJEz
	 Rrasb5cXAzDOVdyJA/x/AiZtjTqRiKpglosR2g+4BwxOz7ujyM0/VCfrK6CPYzaMUu
	 bxrXDEMe7/emB1w5H3GOJQE2QW2f8NDRKxFX9ArgAvbdTEjKt+Y+wUNFd17HO3FItF
	 7TmwVGbj3+x+OxfcDtIhMNZukOv/hPMevO7UHVVcSWCtkEadGbu+WPcv9pg4SO3rRN
	 1Y0j33qiGjdq3ceTvxn3KtaRpPjO0sNRcejTPl/avqi91OAS6bQQeSksxFUTQTDVa+
	 Fg3qFK1VAPldQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D865F4EC21;
	Tue,  1 Dec 2026 07:00:27 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Tue, 01 Dec 2026 02:00:26 -0500
Subject: [PATCH net-next v2 2/3] dt-bindings: net: Add Siflower SF19A2890
 GMAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-sf19a2890-gmac-v2-2-8d2c513db496@telaak.dev>
References: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
In-Reply-To: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Jose Abreu <joabreu@synopsys.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Chuanhong Guo <gch981213@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, linux-mips@vger.kernel.org, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108426; l=5552;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=Y4tDZmeP9+kIiKEtr2ki+fGAL4Vjg0LyLZt/UFjolQg=;
 b=LqggZ8BbzwL4zfBON3AdTF5rJYTlImwnzHpo0wivZnhQZYfVpF6OFZxlH463LpyibPKH+LYh5
 Ay48v165+qvARwCj9q8S/gU9B5MJWQexqFYRYXpLZVW7jkeFbRLBnN4
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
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
Reply-To: joseph@telaak.dev
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Telaak <joseph@telaak.dev>

The Siflower SF19A2890 has a DesignWare GMAC 3.73a whose interface
type and RGMII clock delays are set in a configuration block of its
own, next to its clock and reset manager. It takes a fourth clock, the
RGMII transmit reference.

The delay lines are calibrated per unit at the factory, and the result
is stored in flash in the lines' own steps, so the delays come from an
nvmem cell, rgmii-delay. The delay of the TX line at its lowest setting
is not known, so rx-internal-delay-ps and tx-internal-delay-ps are not
accepted: a value in picoseconds could not be honored.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../bindings/net/siflower,sf19a2890-gmac.yaml      | 119 +++++++++++++++++++++
 .../devicetree/bindings/net/snps,dwmac.yaml        |   1 +
 MAINTAINERS                                        |   6 ++
 3 files changed, 126 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml b/Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml
new file mode 100644
index 000000000000..f42276c25d2c
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/siflower,sf19a2890-gmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Siflower SF19A2890 GMAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Siflower SF19A2890 has a Synopsys DesignWare GMAC 3.73a. Its
+  interface type and RGMII clock delays are set in a configuration block
+  of its own. The delay lines are calibrated per unit at the factory, and
+  the MAC adds the delays only where that calibration is given.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: siflower,sf19a2890-gmac
+  required:
+    - compatible
+
+properties:
+  compatible:
+    items:
+      - const: siflower,sf19a2890-gmac
+      - const: snps,dwmac
+
+  reg:
+    items:
+      - description: MAC registers
+      - description: Interface configuration registers
+
+  interrupts:
+    maxItems: 3
+
+  interrupt-names:
+    items:
+      - const: macirq
+      - const: eth_wake_irq
+      - const: eth_lpi
+
+  clocks:
+    items:
+      - description: GMAC main clock
+      - description: Peripheral registers interface clock
+      - description: PTP reference clock
+      - description: RGMII transmit reference clock
+
+  clock-names:
+    items:
+      - const: stmmaceth
+      - const: pclk
+      - const: ptp_ref
+      - const: byp_ref
+
+  nvmem-cells:
+    minItems: 1
+    maxItems: 2
+
+  nvmem-cell-names:
+    minItems: 1
+    items:
+      - const: mac-address
+      - const: rgmii-delay
+    description:
+      rgmii-delay is the factory calibration of the RGMII clock delay
+      lines, four ASCII hexadecimal digits giving the TX setting and then
+      the RX setting, in the lines' own steps.
+
+  # The delay of the TX delay line at its lowest setting is not known, so
+  # the delays cannot be given in picoseconds.
+  rx-internal-delay-ps: false
+  tx-internal-delay-ps: false
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/interrupt-controller/mips-gic.h>
+
+    ethernet@10800000 {
+        compatible = "siflower,sf19a2890-gmac", "snps,dwmac";
+        reg = <0x10800000 0x200000>, <0x19e04440 0x10>;
+        interrupt-parent = <&gic>;
+        interrupts = <GIC_SHARED 32 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SHARED 34 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SHARED 33 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "macirq", "eth_wake_irq", "eth_lpi";
+        clocks = <&gmac_crm 0>, <&gmac_crm 1>, <&gmac_crm 3>, <&gmac_crm 2>;
+        clock-names = "stmmaceth", "pclk", "ptp_ref", "byp_ref";
+        resets = <&gmac_crm 0>;
+        reset-names = "stmmaceth";
+        phy-mode = "rgmii-id";
+        nvmem-cells = <&macaddr>, <&rgmii_delay>;
+        nvmem-cell-names = "mac-address", "rgmii-delay";
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..225aa597a012 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -99,6 +99,7 @@ properties:
         - rockchip,rk3588-gmac
         - rockchip,rv1108-gmac
         - rockchip,rv1126-gmac
+        - siflower,sf19a2890-gmac
         - snps,dwmac
         - snps,dwmac-3.40a
         - snps,dwmac-3.50a
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..c279b28bce86 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25820,6 +25820,12 @@ N:	sifive
 K:	fu[57]40
 K:	[^@]sifive
 
+SIFLOWER SF19A2890 DWMAC GLUE LAYER
+M:	Joseph Telaak <joseph@telaak.dev>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml
+
 SILEAD TOUCHSCREEN DRIVER
 M:	Hans de Goede <hansg@kernel.org>
 L:	linux-input@vger.kernel.org

-- 
Git-155)



