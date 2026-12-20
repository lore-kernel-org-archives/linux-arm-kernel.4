Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E45606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1z0AgTj;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=VZTFKt5o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PvOLn5ejf3RpDnLifCuHOyJrPCzAQWI0vG8wxls8j8o=; b=F1z0AgTjkpvnZS
	396/CH+KR5QMWpPrUypUXX6AyE41WT4pfGCKS9Rp9F+/N2pwYZpkYnnr1MlmiBeqsBNkbREA08c+L
	M+ZUXQbwINmdNkEho1qVxRMAezR8JV5nbtot6Q8LMkTB/FFZ4CLDEolGqM54iFBAjAF91JU0DJDSm
	VHUTzbW9jh608AohhJrCGdE8R+TzBMilhNAA8ltge3Im4OzZB6AO8ZsKVg2UlCanWwF8LZoDd7paA
	tNRClgEC38LDlbQb1DQrZSVIe4OnSSeMcxwuFIE5GWQyHxS7jeBdrpqnmjFmB5+WJ48kyxfPhITI8
	0OgSLpZIlWxkLOy/onlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPw-00000006pp7-1ZNX;
	Sun, 20 Dec 2026 22:30:12 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPk-00000006pkQ-22hk
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:30:02 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 60ED844678;
	Mon, 21 Dec 2026 09:29:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PvOLn5ejf3RpDnLifCuHOyJrPCzAQWI0vG8wxls8j8o=;
	b=VZTFKt5oEidffGubrVU7zT4VY2wyJUye0v1heKyU+faG7Zr/P6MR1CswwQQCIPolUfrFML
	E98HFOEVEEotLHpLCtXZ6pU988QjrlveB1JrJ74YRnszjnw8dyupCe/2gc6MCVmYoNDG71
	jQGSiQjnIqFO2lwJ7SCNb9ucA67he66lgah8HmvOvL9JTuAcbYl7pfnDhtgmcgAov6nwlo
	w3NuZboVuXIpp0LYt9Ethda3QENsKcUomTIKIjjLLQmj2EG1Ghs/p/1F1XJUyaRnwFx7ii
	qIDqKYDUhAvG5KcHTmK+ru/mDvHOAuA7zevFJvvp7PPa/iIUorj3+9IYjnz7zQ==
X-GPT-Reason: Legitimate technical/personal mail: this is a Linux
	kernel patch submission ("[PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge")
	sent from Alastair D'Silva <alastair@d-silva.org>, which is one
	of the designated personal addresses, and the body contains a normal
	patch rationale plus a "Signed-off-by" trailer rather than any
	marketing or call-to-action copy. The single referenced URL domain,
	devicetree.org, is exactly the expected upstream domain for devicetree
	binding patches, so the link target matches the claimed topic.
	No urgency/fear tactics, no credential or payment requests, no brand
	impersonation, and no Reply-To/From mismatch is shown; authentication
	results (SPF/DKIM/DMARC) are not shown but nothing in the content
	suggests a spoofed or bulk-marketing campaign.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge
Date: Mon, 21 Dec 2026 09:29:35 +1100
Message-ID: <20261220222937.3460442-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220222937.3460442-1-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143000_754214_B74516A4 
X-CRM114-Status: GOOD (  13.33  )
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

Add the devicetree binding for the Allwinner A733 MSI-Lite MBUS bridge
power domain controllers. Peripheral nodes reference these domains so
shared MBUS bridge clocks stay enabled during DMA.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../power/allwinner,sun60i-a733-msi-lite.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml

diff --git a/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
new file mode 100644
index 000000000000..e65b3ff4e404
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/allwinner,sun60i-a733-msi-lite.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 MSI-Lite MBUS bridge power domain controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+
+description:
+  The Allwinner A733 SoC routes DMA traffic from peripheral subsystems to DRAM
+  through three MSI-Lite MBUS bridges (MSI-Lite0 for GMAC0/DMAC0/CE, MSI-Lite1
+  for storage controllers, and MSI-Lite2 for USB 2.0). Each bridge exposes a
+  4 KiB MMIO register region and has dedicated AHB and MBUS clocks and reset
+  lines.
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-msi-lite
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB register interface clock
+      - description: MBUS master gate clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: mbus
+
+  resets:
+    items:
+      - description: AHB register interface reset
+      - description: MBUS bridge reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: mbus
+
+  '#power-domain-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - '#power-domain-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    msi_lite0: power-controller@4600000 {
+        compatible = "allwinner,sun60i-a733-msi-lite";
+        reg = <0x04600000 0x1000>;
+        clocks = <&ccu CLK_BUS_MSI_LITE0>,
+                 <&ccu CLK_MBUS_MSI_LITE0>;
+        clock-names = "ahb", "mbus";
+        resets = <&ccu RST_BUS_MSI_LITE0_AHB>,
+                 <&ccu RST_BUS_MSI_LITE0_MBUS>;
+        reset-names = "ahb", "mbus";
+        #power-domain-cells = <0>;
+    };
-- 
2.53.0


