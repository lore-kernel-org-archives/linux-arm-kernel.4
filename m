Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AAD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQ8mW8uB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzOBOPsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0ThsxZr23gLNz9EAZVzlTIizgKAIC5hyeLnMuChWqS4=; b=aQ8mW8uB7FzX3H
	hob4j3CQrm5T1Rmjyj8qd1E4+HFe6TT7ZbzSBZA0SJ9vzjyv/Y0sH5wyKpAmEAv1tNP2YDiioWFBl
	+90Uwl0VlCqUK1xTOvzNiD+s7GNa5qPKYL1u+RTDzfuOFMaRH8Wewx0vDXfNqLFkLC9tqtyaYoFH1
	JFgBuclOJgdrHpN0T3mh4a01bJJIV93R1mZ0/t+/zz+R793JHkDkz1q6UMMZzjORLUmDNLXSvHEjx
	QMd8VS9Rl9kmMa2dp+lo3OOqS89fnYmJydLz98R0Af7zSmd+dEskuaXyzwT5PtJnu9sPNPHZqsklo
	w6wNQlMmTArVZkefBPJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdArs-00000008ZqB-3zb1;
	Mon, 14 Dec 2026 18:33:48 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdArp-00000008Zo1-32Cf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:33:47 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd84544573so10323195e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273224; x=1797878024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ThsxZr23gLNz9EAZVzlTIizgKAIC5hyeLnMuChWqS4=;
        b=HzOBOPsJNfkTAop0A8kpzb6tJVieiEdz08Det7f1v8ajZ6GwMGgUOUHIbECF9ChJn2
         wcZxg5U38L3w0O7kO9i6Jz0bfSv694+o7/swISc62rSFpg4x6JX2gZZOWfNEOwj+g9Jd
         r38uZFng1RbGxe7TnQxcgZ9zGWSaFRYm1TkEWEo1ZyzJ01O0z8wBaR4jZQ9udIo31ajw
         uwTtHBymorP5Is/3tRClCRhbpNm8X7hp32chSacwdWKNBJoulLRgocyPlIjmqLmnzPqL
         tK75gk7D6VwykWdBLq214q5x0eisKn7iD3c8rogr0PdJ/dbpsvvkcxiXV2cYyDdzJnx9
         W6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273224; x=1797878024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ThsxZr23gLNz9EAZVzlTIizgKAIC5hyeLnMuChWqS4=;
        b=eTy/rEjv/WUo0L/Z5frOCblYBUhopflQjEbYKtXn9HANkSLmDLiLtA596eab7PFyEn
         EgHfjpLAz1ESAIMFAUIEuX1dblkCovFFpwpNp7J5X0nKHnu2sQIXTQ2a4whWpgUPU9+D
         r4Y4NfvC/yau5q3jeiGXHRoInB6+yYurOOSTIy4+loJVhGhA+afTeJ+2JsowynfNdcG4
         vW4TlZAIBecEwZb4m/jW1Sz2aKCx+llZfjUrElHFvyFG9qiRY2IBzY9jxCpMLqcCTxaD
         S5XInzJ0ZvWXAKBg8Q1q/dvZ+rWEqLokSWRZSaJsKzciXCGeACZUJpacnZuMhZdW9Law
         brrQ==
X-Forwarded-Encrypted: i=1; AL+hErGBlJ3o+YI6K+v4eqDgPtfdnr+QtQbPWVbMlpGk8hcmLGrj5sH2hB2tKssEhYz7wpKRJSpNToHY/AEFzuX1BcMe@lists.infradead.org
X-Gm-Message-State: APuU4Z/kUP9ey6MXamb+fp/cc2khawRyDkPkca+VlbAJYjN8K6LixWl4
	azXrydqMYkNfM7v+Ne3R/Cd8LcPFtBUkG7ND3gTwRR7ks46YpQ/33+8=
X-Gm-Gg: AZFdTZd5blRhadCJlJHUXV0+WGJfBibGjJgzc94EzCJMSViIu3Tqwh+HMOrmEkzIsz+
	oXA9bZ7Bm2D4s9CnItvKEG+kmtKNXJm1hZgHDSNTBMtmzcyR0F33nl0jo1a7LWz15klhbAqt97h
	3Tnr1TeqiMhD4rdDUl5bAXYsr9h/mEceGd8AVtdrjxK0ewL+JTAqMp6GLEnlqeWoNAzmnU+AvUH
	SKLwgu+yitVtWIldnEj2CrjSSmpthI1qNhSXFETlkREVYWpo99O/eRYRqV3mYdM+Cma6eARp5id
	StBkbZGsiMlZMyjaguKZbN3C+hliIcXR2rN4esp9SQLY3SFQYLHHEx/1Tof7BwkM/LUyLspVrTa
	jXdXY1dy0blcIL+9LkYyZq09b9rm9HxREXXChrE9NXeGs3a34TJyz6S9Tff4WpmfL6zEEHMHTOz
	hF8YCu0gr8nTFk7uqQaHZAfr2j87Sgt1xBkF0/fQDHiUt0IUV3KzMq1lYlz5aeNfqTJ3Mv4yyOw
	NPn5N3t6k1y7DwtW+yUwD10aEaDzoCdhNPjlRtGFkdo5xR39pQNeumNt34z1kZLilJw4z4TFi5e
	c5WtZ2Jp1aONBxBEJZozIl1c/pAN4oQoIiQXBFagwJ6AdZORk5RYzmeY+VDUkSP/6KQmvjiH
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc34d1a350mr175949125e9.8.1797273223497;
        Mon, 14 Dec 2026 10:33:43 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:33:43 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628 video interface bridge
Date: Mon, 14 Dec 2026 19:33:33 +0100
Message-ID: <20261214183334.133780-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103345_826521_CFF154CA 
X-CRM114-Status: GOOD (  17.18  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Rockchip RK628 (RK628D and RK628F) multi-interface video
bridge and scaler IC, including power supplies, optional 24 MHz
reference clock, interrupt and reset lines, and OF graph ports for all
hardware video interfaces:
- port@0: HDMI 1.4/2.0 input (HDMIRX; requires HDMI TMDS framing, raw
  DVI is not supported)
- port@1: Combo TX PHY Channel A output (LVDS ChA, MIPI DSI0, MIPI
  CSI-2 TX, or GVI)
- port@2: Combo TX PHY Channel B output (LVDS ChB or MIPI DSI1)
- port@3: HDMI 1.4/2.0 output (HDMITX)
- port@4: Parallel 24-bit RGB / YUV / BT.1120 input or output

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
Changes in v2:
- No changes.

 .../display/bridge/rockchip,rk628.yaml        | 253 ++++++++++++++++++
 MAINTAINERS                                   |   8 +
 2 files changed, 261 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml

diff --git a/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
new file mode 100644
index 0000000000000..5186a20da7124
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
@@ -0,0 +1,253 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/rockchip,rk628.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK628 Video Interface Bridge
+
+maintainers:
+  - Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+
+description: |
+  The Rockchip RK628 (RK628D and RK628F) is a multi-interface video bridge and
+  scaler IC controlled over I2C. It integrates an internal clock and reset unit
+  (CRU), a line-buffered post-processor (scaler, timing generator, and color
+  space converter), two video input paths, and multiple video output
+  interfaces:
+    - HDMI 1.4/2.0 receiver (input)
+    - Parallel 24-bit RGB / YUV / BT.1120 interface (input or output)
+    - Combo TX PHY Channel A (LVDS Channel A, MIPI DSI0, MIPI CSI-2 TX, or GVI)
+    - Combo TX PHY Channel B (LVDS Channel B or MIPI DSI1)
+    - HDMI 1.4/2.0 transmitter (output)
+
+properties:
+  compatible:
+    enum:
+      - rockchip,rk628d
+      - rockchip,rk628f
+
+  reg:
+    enum: [0x50, 0x51]
+
+  clocks:
+    maxItems: 1
+    description:
+      Optional 24 MHz reference clock if driven by an external oscillator
+      instead of a crystal across OSC_IN/OSC_OUT.
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low GPIO connected to the RESETN pin.
+
+  vdd-supply:
+    description:
+      Regulator for 1.1V digital core and analog PHY power (DVDD, AVDD_1V1).
+
+  vccio-supply:
+    description:
+      Regulator for 3.3V I/O and analog PHY power (VDDIO1, AVDD_3V3).
+
+  vddio2-supply:
+    description:
+      Optional 1.8V or 3.3V I/O supply for the parallel RGB/BT.1120 interface
+      bank (VDDIO2).
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          HDMI 1.4/2.0 input port (HDMIRX). Requires HDMI TMDS framing with
+          preambles and guard bands; raw DVI streams are not supported.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Combo TX PHY Channel A output port (TX0..TX4), configurable as
+          single-link LVDS, dual-link LVDS Channel A, MIPI DSI0, MIPI CSI-2 TX,
+          or GVI.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 8
+                uniqueItems: true
+                items:
+                  minimum: 1
+                  maximum: 8
+                description:
+                  Active serial data lanes when operating in MIPI DSI (1..4),
+                  MIPI CSI-2 TX (1..4), or GVI (1..8) mode.
+
+      port@2:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Combo TX PHY Channel B output port (TX5..TX9), configurable as
+          dual-link LVDS Channel B or MIPI DSI1.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+                uniqueItems: true
+                items:
+                  minimum: 1
+                  maximum: 4
+                description:
+                  Active serial data lanes when operating in MIPI DSI1 mode.
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: HDMI 1.4/2.0 output port (HDMITX).
+
+      port@4:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Parallel 24-bit RGB / YUV / BT.1120 input or output port
+          (VOP_D[23:0]).
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [16, 18, 24]
+
+              pclk-sample: true
+
+    dependencies:
+      port@2: [port@1]
+
+    anyOf:
+      - required:
+          - port@0
+        anyOf:
+          - required: [port@1]
+          - required: [port@3]
+          - required: [port@4]
+      - required:
+          - port@4
+        anyOf:
+          - required: [port@1]
+          - required: [port@3]
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vccio-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    /* HDMI input to dual-link LVDS output */
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@51 {
+            compatible = "rockchip,rk628d";
+            reg = <0x51>;
+            reset-gpios = <&gpio1 1 GPIO_ACTIVE_LOW>;
+            vdd-supply = <&reg_1v1>;
+            vccio-supply = <&reg_3v3>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    rk628_in_hdmi: endpoint {
+                        remote-endpoint = <&hdmi_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    rk628_out_lvds0: endpoint {
+                        remote-endpoint = <&panel_in_lvds_odd>;
+                    };
+                };
+
+                port@2 {
+                    reg = <2>;
+
+                    rk628_out_lvds1: endpoint {
+                        remote-endpoint = <&panel_in_lvds_even>;
+                    };
+                };
+            };
+        };
+    };
+
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    /* Parallel RGB input to HDMI output */
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@50 {
+            compatible = "rockchip,rk628f";
+            reg = <0x50>;
+            interrupt-parent = <&gpio3>;
+            interrupts = <20 IRQ_TYPE_LEVEL_HIGH>;
+            reset-gpios = <&gpio1 2 GPIO_ACTIVE_LOW>;
+            vdd-supply = <&reg_1v1>;
+            vccio-supply = <&reg_3v3>;
+            vddio2-supply = <&reg_1v8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@3 {
+                    reg = <3>;
+
+                    rk628_out_hdmi: endpoint {
+                        remote-endpoint = <&hdmi_connector_in>;
+                    };
+                };
+
+                port@4 {
+                    reg = <4>;
+
+                    rk628_in_rgb: endpoint {
+                        remote-endpoint = <&dpi_out>;
+                        bus-width = <24>;
+                    };
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf..0e0caed96838e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24599,6 +24599,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/rockchip-rga.yaml
 F:	drivers/media/platform/rockchip/rga/
 
+ROCKCHIP RK628 VIDEO INTERFACE BRIDGE
+M:	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+L:	linux-rockchip@lists.infradead.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
+
 ROCKCHIP RKVDEC VIDEO DECODER DRIVER
 M:	Detlev Casanova <detlev.casanova@collabora.com>
 M:	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
-- 
2.25.1


