Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176C1606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nbJvVMTP;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=c5X8LM7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5gypiBXSCC16sM7p9w31DaZ8Nkri5Nqh8RhmldHQNsI=; b=nbJvVMTP/e/lxt
	iTPSU64KCidBF1LqVgmn70WR8cPpTvt7fn1E597jHnP8dVJZFP16rZBuSZTE2d8hr9jiel+VSlMzX
	kSyKRprL1w++oD5zJRAKioN5zOlTaZ1n7afa0/PTLuXWzljwShodGqwhkTnU3z6dWh6mC2RezFSmE
	Ka3ypNu4VA4fxQiE18qVpgrBMAR1SsUhPs2Bqj7BdJ7dpS4fIWWm7u1JVtEMczOig+LQvNjK81THp
	pLFlKKw0T6RkP3avGwdj0dgjiQOlG3UiMYrklxwjoO64DjI/dAcjYTe5wSbhOIL1u/odkjVrvRvwM
	1ijQo/Z38GLaju3WADjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDV6-0000000CJyU-41hB;
	Wed, 23 Dec 2026 03:58:52 +0000
Received: from mail-m1602365334.xmail.ntesmail.com ([160.236.53.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDV2-0000000CJwE-2cgo;
	Wed, 23 Dec 2026 03:58:52 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ecdf1bb;
	Wed, 23 Dec 2026 11:58:41 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v11 1/6] dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller
Date: Wed, 23 Dec 2026 11:58:27 +0800
Message-Id: <20261223035832.3903082-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223035832.3903082-1-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a10d214503a8kunmfc93c332313409
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSkIYVh5JSB5KHUJLTUtIGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=c5X8LM7+aseB0g3b7BcnFKP+oeSriqJurPSQvUlh+sWiT6W8TtQR3zgPS0Gyepf/ZdTC732v1C13XnK/uYXLRLlGFfKlcKWysNftrekVv+NXr0cJUEu0Q78R8NL536v0egsFtmBHkbQVTxE6f9qV2ZMTpitWHuFvGkb4ep+Fz2E=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=5gypiBXSCC16sM7p9w31DaZ8Nkri5Nqh8RhmldHQNsI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_195849_318433_F7EAC1C4 
X-CRM114-Status: GOOD (  23.73  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rockchip RK3576 SoC has a newer PWM controller IP revision than
previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
several new features, and consequently differs in its bindings.

The PWMv4 hardware is a multi-function block: PWM generation, capture
and other functions share the same register range, clocks and
interrupt. Model the shared resources in the controller node; only one
function may be active per channel at a time, selected by the
"rockchip,pwm-mode" property.

The controller can use the "pwm", "osc" or "rc" clock as its working
clock. And the interrupt is used to signal events of the individual
functions, such as the end of a capture.

Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
takes over maintainership of the existing pwm-rockchip driver and its
binding.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v10:
- Add Reviewed-by tag. (Rob)

Changes in v9:
- Align the "#pwm-cells" description with the schema: the property is
  required for the PWM function but not forbidden for the other modes.
  (Sashiko)

Changes in v8:
- Simplify the "#pwm-cells" constraint to require it only when the
  "rockchip,pwm-mode" property is absent or "pwm", instead of
  forbidding it for the other modes. (Rob)
- Put pinctrl-0 before pinctrl-names to satisfy dt-check-style.
  (Sashiko)

Changes in v7:
- Drop the function child nodes and add "rockchip,pwm-mode" to select
  the channel function out of the six hardware functions (default PWM
  generation). "#pwm-cells" is tied to the PWM mode in the schema.
- Drop the now unnecessary #address-cells and #size-cells properties.
  (Sashiko)
- Describe the hardware only and reference pinctrl-consumer.yaml, as
  the channel node carries the pinctrl of the active function.
  (Sashiko)
- Move rockchip,clk-src after the standard properties. (Sashiko)
- Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
  remaining files to it together with the patches introducing them.
  (Sashiko)
- Drop Nicolas from the maintainers of the new binding and the
  MAINTAINERS entry; he is welcome to be added back if he wants to
  continue maintaining Rockchip PWM.

Changes in v6:
- Model the PWMv4 block as a multi-function controller node with
  function child nodes instead of a single PWM controller node.
- Add child bindings for the PWM generation and capture functions.
- Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
  "ROCKCHIP PWM".
- Describe the clocks as controller working clocks, and select the
  source statically via "rockchip,clk-src".
- Drop the Reviewed-by tags, as the binding was substantially reworked.
---
 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 121 ++++++++++++++++++
 MAINTAINERS                                   |  10 ++
 2 files changed, 131 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
new file mode 100644
index 000000000000..559cedbd884e
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
@@ -0,0 +1,121 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip PWMv4 controller
+
+maintainers:
+  - Damon Ding <damon.ding@rock-chips.com>
+
+description: |
+  The Rockchip PWMv4 controller is a multi-function hardware block found on
+  several Rockchip SoCs, such as the RK3576. It supports generating PWM
+  signals, capturing PWM signals and several other functions that share the
+  same register range, clocks and interrupt.
+
+  The node describes the shared resources of a single channel. Only one
+  function may be enabled per channel at a time. The function is selected
+  with the "rockchip,pwm-mode" property, which defaults to PWM generation.
+
+  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
+  The interrupt is used to signal events of the individual functions, such
+  as the end of a capture.
+
+properties:
+  compatible:
+    const: rockchip,rk3576-pwm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Working clock of the controller, from a configurable PLL.
+      - description: APB bus clock used for register accesses.
+      - description: 24 MHz crystal oscillator clock, fixed alternative source.
+      - description: 400 kHz RC oscillator clock, fixed alternative source.
+
+  clock-names:
+    items:
+      - const: pwm
+      - const: pclk
+      - const: osc
+      - const: rc
+
+  interrupts:
+    maxItems: 1
+    description: Used by the individual functions to signal events.
+
+  "#pwm-cells":
+    const: 3
+    description:
+      Makes the channel a PWM provider for consumers to reference. It is
+      required when the channel generates PWM output, which is the default
+      function.
+
+  rockchip,clk-src:
+    description: |
+      Select the clock source of the PWM controller. The "pwm" clock comes
+      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
+      RC oscillator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, osc, rc]
+    default: pwm
+
+  rockchip,pwm-mode:
+    description: |
+      Select the function of the channel:
+      - "pwm": PWM signal generation (default)
+      - "capture": measure the durations of high/low levels of an input signal
+      - "freq-meter": measure the frequency of an input signal
+      - "ab-counter": count edges of A/B phase signals
+      - "ir-tx": infrared transmit
+      - "ir-rx": infrared receive
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
+    default: pwm
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+
+allOf:
+  - $ref: /schemas/pinctrl/pinctrl-consumer.yaml#
+  - if:
+      properties:
+        rockchip,pwm-mode:
+          const: pwm
+    then:
+      required:
+        - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@2add0000 {
+            compatible = "rockchip,rk3576-pwm";
+            reg = <0x0 0x2add0000 0x0 0x1000>;
+            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+                     <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+            clock-names = "pwm", "pclk", "osc", "rc";
+            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+            #pwm-cells = <3>;
+            pinctrl-0 = <&pwm1m0_ch0>;
+            pinctrl-names = "default";
+        };
+    };
+
diff --git a/MAINTAINERS b/MAINTAINERS
index 479a7247f94b..6de17b066071 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24411,6 +24411,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-rkisp1.rst
 F:	drivers/media/platform/rockchip/rkisp1
 F:	include/uapi/linux/rkisp1-config.h
 
+ROCKCHIP PWM
+M:	Damon Ding <damon.ding@rock-chips.com>
+L:	linux-rockchip@lists.infradead.org
+L:	linux-pwm@vger.kernel.org
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml
+F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/pwm/pwm-rockchip.c
+
 ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
 M:	Aurelien Jarno <aurelien@aurel32.net>
-- 
2.34.1


