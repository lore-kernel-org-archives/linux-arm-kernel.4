Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41008606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gk2m3RNw;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=tS95vJ8N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NERoXMchpKeoyfmJ5mScbKaltYz87jKcGKI31g7dgj4=; b=gk2m3RNwt6dG+a
	nyjDdShxayPtk+YTiyOiF9K6JK9J4qJDkYnkbC8oRNQHDX8U1v5gSUiE28xvHu6odZNsrqCjVaflH
	zvQG3HtjKobyRk+Qp+FM130xvsJS5gGxxO4HrUVEJvlLNsafiXGrF/HtX6vyn6dp2xxQR/3D9g4ee
	IDt6BoWsXXf5xl/WTon32l/aPfd7bNG6jF00jw3X2WGKRdAXGHi0tAAR2IU01xuFPGOU1z7JrmxJD
	/xuGoZ+E463ZGwZBawG9iOaBJA7H4zFmFevw9ybe2ZcxHsv6XYweVfvUOhiTts9kEfppLhY+l5izp
	fLjmU8Cd2sPPx0awBdLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8dv-000000024U9-29LD;
	Mon, 28 Dec 2026 11:11:55 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8dr-000000024Qt-3TFO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=NERoXMchpKeoyfmJ5mScbKaltYz87jKcGKI31g7dgj4=; t=1798456311; x=1799665911; 
	b=tS95vJ8N0+QLdwzMc6HKVtBtrLcbU7q9pvVZZobbaCcxWIvuiJcqscHQqWZffwgJTfmJ1az9NHG
	d7n8aDtsv82okZMpByOLRTcAXU+WbaGDXL6wyrTVIdd2y1htV8BKrzc2f/BNTMseON38UeLtDWE0j
	FFjN+gDrok5YBH9W6B+qejdqbZAcC5n70CXG7f51NPu253gpDhZ6hIMk5JOrDKfip7kPKhE3JFJTe
	WxYfQEepI/aIaQFIB3fTxv7Q0nchp2SbX/TS/mJmeH31gP79ogjXFmbQyxacyrqETM+yaBDwHZQXj
	xq57EXO4HYXEdjUkAgdXc2V43p+vYE1dK+vA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:54 +0100
Subject: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for Epson
 Moverio BT-200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1789; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=s4GmiYw1CIBjYPKbhAiBryIM3tRNuADZgfsCtB2wvyw=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkORvlAx2Ql4rAPPHfB7Py0/t9lkScNMLAql6
 Si+nZ/t9a6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDkQAKCRCEYUX6QCjc
 8SwMD/0Ro1dz/OlUOWP4684CjEry0yjI5sa8B0PPKIu9W+rC9KUAcIachMk6kbkVqFUam/UDo3J
 5d8qWVf9YzUoO780V4PasM3tFi9Hn6A4B2qiqXvFoiQ6FP8jzALYAGIzkuyoqpBUQlKt5GPJ8oa
 rg1K/UMq+uAp/AmErdeNAkouRmSS+akCQhVLkjbLzlE6Coe+LHmUeqRgeYFK0qL3TYHxeWbLFhH
 O1O4K5ZBbPXvouDrRq8bGkM9M03uue04WoPXlXPDvrRSWBCBgRS1AKQkzntHnys71/qob5CaHuQ
 1fdmGrpCqT7RBpClBr++HPLnVN/lkpUKF9Lr9oxlGdXkCMZx9OCJxAjzU5HwtKN4Ozkx257XBw0
 rBJpixcdSP6wFC+7h/I30Bl+SkgPdZb22VPRTyYnUE4KIY4cKZgPaj+raqNK/WmatPt4WDsfhni
 gYWTLn+Y7GRvJRisdgq+AFLNJJUF2yC0Bu3n2T7gdU4atqeTri3xzO2JswthicXU3onuMoE1i33
 D2Yo0YPXU55oxIShepuNlMUlKzfGA512a2NMW1K4VUUHDwqGwepXcEl2WzjqevaTR0uWoa6C5w4
 t1xWyJRYn/QPThZ5QxvkHFF6aLsEfaiGxpUN+cs+BTH4Y5WVvENFMmI1U5ATF6bJBnrhgl2IG5S
 0igJBxQJtrIyg6A==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031151_913277_397808D9 
X-CRM114-Status: GOOD (  10.77  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Epson Moverio BT200 has two DPI panels with SPI control
input in its glasses. The chip is unknown and not feasible to
non-destructively find out more, so just add a more generic
compatible.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
new file mode 100644
index 0000000000000..18d85001f8d55
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/epson,panel-bt200.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Panels of the Epson Moverio BT-200 head unit
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+allOf:
+  - $ref: panel-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: epson,panel-bt200
+
+  reg:
+    const: 0
+
+  nvmem-cells:
+    items:
+      - description: calibrated display init data
+
+required:
+  - compatible
+  - port
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel: panel@0 {
+            compatible = "epson,panel-bt200";
+            reg = <0>;
+
+            port {
+                lcd_in: endpoint {
+                    remote-endpoint = <&dpi_out>;
+                };
+            };
+        };
+    };
+
+...

-- 
2.47.3


