Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B541A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s6B6kviY;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gLOr+ZVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zz/a9Sjg46t4bwC71T5AUscWepW5rrNL+E8PeLUekUk=; b=s6B6kviYeXkbRB
	DjgBCVTBX2tYsCQF4s+TTXWzwYFGLb7yRoMXcUfakZJ1vDJ81UohpGonnxHYmhrxCjK2rcN9VrmWe
	3V45c1Mqgr7pLW56mUF2iYdV19EtVniI5opSqaLg+AMDsyGj2yPzPs2DE6GRJu2ODh2m7Ew8m0/Er
	Hym1Xf/tQz5l/44fMre92An6OxZrI+Thhr9zOww9Jsi4Mn/ULwOhpEQqNcFoKaWtplHlechVDpavW
	sU2fjs33+iugSA25TuUm1q/a4QTxJdogs3N3SlXpEK8vQ8toBs4/7jHWvNJU+nEZW0Kkhs84NK4Dp
	gWKEG76iUZ1z2bRv1ywA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb81-00000001a84-2TKD;
	Fri, 04 Dec 2026 21:47:41 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb7p-00000001a4i-38MO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:47:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Zz/a9Sjg46t4bwC71T5AUscWepW5rrNL+E8PeLUekUk=; t=1796420849; x=1797630449; 
	b=gLOr+ZVNyfw0zNYk+JR9aowVhSz5Tj4NC0VzWNd9oJnPdFCZkRTk5kKjaxlkr2YDpjlhVhVq6kP
	zhMWcJuXXkp9y1wW2g2DXJ1XeFTMcNOZ5dpVIl7064gTSi05DI80mXl9cXzZ0JhfoXq1FBGLJZXaq
	IID8+oba09TSWkfTnVQoQtsWTlvI0zs06pd1pTXl6aPdsvgVWE+wfKStNaHA7VIkx4/PrW7EK7EAJ
	+yZnPVYwXXyFisTyj3eYpXk1Z7tLgzoscxFURNHODh/vuobuIELxARUmwKbdHBc+1Chf71mPLYK+M
	nVOEqVSOXAUQuBxgyohE8hZ/D/KZadKJWFwQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:06 +0100
Subject: [PATCH v3 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-bl-aw99703-upstr-v3-1-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2872; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=QveGzfjvIOxl2gg3Kb+HilqU1Q7iDkHJ+vwRR4PDvog=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzSNfF6p92M/Zx6Mq9xTr+9vE/xm93RpLCEee
 WvhiOtl2yaJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0jQAKCRCEYUX6QCjc
 8UWVD/9FGQw/JpnarPI9kJzhWwJTu+6tZ8/+UIyUHSXiK6wInn4uY1x438tsdw9n3628FffpHsy
 P7Y7rTAH8ZB+UpcmMuFRXo4Fy9Pb00dvqJfWsIZLVRX3XKbfAcFAB4BHGkMOGUE+JtO6MfJ+FMB
 2DDzxu/WbbvgC/K6ufITuvjrcBmyIMrASTgvGy6Yf+asLBtXN+h67s+EdGctD1hAUdemwSJ4q8J
 Eb82P/9CNF1O3u+d7FcrZBxbEVsHmmEJFMrFNGC9nJmJOvmc+vl7g5PMXR8CHNuKI7J+5vNhD6/
 2f+OKGY8asZz5BUJ31uofsXLxhih5eSj/teUDaTgMluyK3ZNMNZwZVjG4OQsay97cXEh2JDf8Kx
 sWMRNdFTkbPSvF74ELXifwI73zkdodgIcPEJ8CMY9YCDVZbAl+1nyWquaIqroPvzwRE7gsCpLHi
 667q/O932pkG/6oIaQ4NOoyp4g2YBxRDMMxeQFO+wxy6VTTIURciYF5RSNdmh9YJKWSuD6Cw+0u
 0cVLHzVueQ4xCbd4phRrFhM+8bwVaZAXvrrHpskAV7sXu3avXpTWlbLn2kJhuQglBkQLQllEQyY
 rOpwE10OAGa4LtjLsHHWPdCgH+TNxgDbxY/0aYWzXwP8yKYq2EPcTWKZfMFJgpoQUPZNBdBjHKU
 KWfnq1EOvA6OuUg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_134730_102882_CA4A327D 
X-CRM114-Status: GOOD (  10.60  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 94 ++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..ae2820f7c6040
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,94 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+properties:
+  compatible:
+    const: awinic,aw99703
+
+  reg:
+    maxItems: 1
+
+  label:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO to use to enable/disable the backlight (HWEN pin).
+    maxItems: 1
+
+  vin-supply: true
+
+  awinic,ovp-microvolt:
+    description: Overvoltage protection
+    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Overcurrent protection
+    enum: [ 900000, 1800000, 2700000, 3400000 ]
+    default: 2700000
+
+  awinic,inductor-nanohenry:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Inductor used in nH
+    enum: [ 4700, 10000 ]
+    default: 4700
+
+  awinic,iled-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,channel-mask:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Mask of channels to use
+    minimum: 0
+    maximum: 7
+    default: 7
+
+  awinic,map-type:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Map type 0 = exponential, 1 = linear
+    enum: [ 0, 1 ]
+    default: 0
+
+required:
+  - compatible
+  - reg
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@36 {
+            compatible = "awinic,aw99703";
+            reg = <0x36>;
+            enable-gpios = <&gpio1 15 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vin>;
+            label = "backlight_cold";
+            awinic,map-type = <1>;
+            awinic,ocp-microamp = <1800000>;
+            awinic,ovp-microvolt = <31000000>;
+
+            awinic,iled-max-microamp = <20000>;
+            awinic,channel-mask = <5>;
+        };
+    };
+
+...

-- 
2.47.3


