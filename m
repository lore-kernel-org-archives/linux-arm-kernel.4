Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECB9606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=udAStYk9;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=XurIYJW9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I8ERtj1cQVd2PtqvH3ubBXgUjeuHb8imH1o8gM3Koag=; b=udAStYk9H/2rso
	phy/lSml7GEOrysgZ9S4WjpNjUhWgtmjIdTKO+6gHnmcPwK9H9vdG5iGRbDfx/u6yXWWnFRC+QmHb
	cZsNoBpBynMgHF8kwfp+r9psaUMJWhASAgwNfJK57sNW/bRRY6qWaICny8x3WQ7jKCPLErvl8xrug
	q/wYZ/jpUdyctcL0wVkU7s/KL0G0TNVeGpgh7kw6Vcp2d3cDdHLFpFiHUzFMdUSlgKBFfFR24xGbW
	wVFBOz/LlYVeeDfRrc/kHlc7YeZ1LnL+lmF5RVr5SnPQVsmaAPP6oFX5B4Uq4R3dq3Cd6nQsOEOav
	udbX1vouIm5kcLb1r4FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIS-0000000Cy1b-01I7;
	Wed, 02 Dec 2026 22:59:32 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIN-0000000Cxxk-2Bd6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:59:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=I8ERtj1cQVd2PtqvH3ubBXgUjeuHb8imH1o8gM3Koag=; t=1796252367; x=1797461967; 
	b=XurIYJW98ZkQg4rMcYWRRvHEgQn0NF4OOj8I4z2EL40I5Be7DXp9RdxII4xIApQt+Os1fGvWkn7
	RCph+1Pkw8NOlIPPPNOy/kltIuEzlCZxpl0tkuHdM8IAUIYbfgTGjthxett35LpVB6aZ2DSCP9SFm
	runolm6TSpES9/ytTQE+nQ9E7HEtly3J4vrDLLt/0F+LIKjpvEB3sJobptJDKzZOeuXAFr93PtlRt
	FTJRtbYOylT/uLzfk8C4WH9mscETQHGeproG8nr2XJ6abotmR0PBDtBenQ21hCDUPDxCoZgWoqbjP
	u47p1H1TTP3gUvax6iujLCnkZtYhevQLcmyQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:36 +0100
Subject: [PATCH v2 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-1-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2951; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=trYHONCjn2yg5l03mvGRbYlA2VMHYdAnk4cLev8bQ7c=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKJ/AHI/tiZh06fYeKvuSdKXWDYwoNRuj9hPm
 fqowsXrwy+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCifwAKCRCEYUX6QCjc
 8VCvD/0bzK42tZSSS4Y1G7D1eKNLE+GejAz1zN139RY4zUTUdjR6qBvYahulTMXp8okSEkRdAUF
 SeC2bGDv6z+ab+geVzK2rzB5CgQ+bfgrdrIhWnMfG+DFIh3hVCDzcXC8eOFmTYFFk8aWo9e8VUs
 8v3r621l5q/gwEDyv9mHVqZwmmcxyo0nPDqtsPfrJgHcniFRmJX8k+x3f60CyzTtf103M7OaRXA
 xEsxrgHAt3vOYCrx6gChFj/PYwb7Q/jnt8+pKDr5EWcLP3TFm0h6o6r8qurf0Ao2puHG6WBqm+D
 XBF8IWwyqRcOen3PczW+kwlJ3DumZP52UhtrOpwwf8Sp25CIaCzt8p1TJxQa6pOHd8Htw0a3itN
 5WoX4rzUxwRo5GoWkH+J83Zo8CCFOlPHBEt1pP7IG3nLxqEy2Ctoe7i036GOWWF/kMEWiCG7ECa
 SNS0zv4YxWafjNBP4ee4hz/8qTO2vhVF5l/QFglViPOlZ8mS9pYvOIZLnTaPFhF+XXHPYyDEZwg
 L6ORN383YFQu5ksBxbEVRYbUEt+uDRBOGosU0Z3V1sEZqQmj9IZ+LE4asuh9spq85VSYfMsXFXS
 TJzm/bt75atcX6QHU1L7GPKF4k6xEWvBZ2lawh3JiGhXUDo/dZoKAH4ZzkzwJYKwTAPItt/o5ug
 pzKkQlpma8jvutQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145927_569316_8A12CFD5 
X-CRM114-Status: GOOD (  10.38  )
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

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 98 ++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..07a0149c6fbc4
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,98 @@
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
+allOf:
+  - $ref: common.yaml#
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
+            default-brightness = <100>;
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


