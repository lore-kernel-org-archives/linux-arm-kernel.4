Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0D8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xPohCVA7;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLg78S4l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=; b=xPohCVA7IefoZK
	agTG89W+9ExVSezQMuhPgSe/dJ0Tdnp42t2OkdJfhUtnAKdSVl2wYaQYkEWB2Yq0Tnxl6+QDHK9YL
	JpMUsRVRel15qz1fIWRtVKMUHjElI4hpqY+0X0tgx3KwsjYyg2qIQ55Xinw6naEtAIi188oGqNNcy
	7lgaJoazgL2X4wDXhlLuxJlh1HZz+s4kU7+zjdDhu5erTpd5KGKmiXLCwnSBgI9DBTQ8xfqXnES4H
	vt5b+4NYYN3e+DeNKBNp9NF1yOiGWhcfHymJwAHTs6ntCO6uBI+O/BdETs8kSivtJdhQQ8xdyUD9l
	IXW9bKuTs3ESBWsKa8uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0B-0000000H9Y9-3i2Q;
	Sat, 26 Dec 2026 08:19:43 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzj-0000000H9Ai-0B8s
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:16 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4550612a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273153; x=1798877953; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=aLg78S4l34vT/ODuLEl7qS8I2s/iy72k/qqpRpkgWm0iOCXFW422AMCx6+id3JpnAa
         ICYV+7B6XPFfZGHZoDmObHgH/RKFtVCyad3a86IAz935Dz1SMDs/CAnmMI5uNkcVyTAp
         vc5kHnUPxBbk497BQ7TwvHIpnsIc3EhdNMNSoi3xnvNcBnXNb2NbZ81ouVPDCVmITIOz
         JbJGjOZXCc8btcHZ1f3Iut+YtzsJE0xqp8GSjXt++2VOERlsUWvDRaee8D1+L0jGztNS
         Y7jFznyY7EHIdEcb96VQmZ2ViMZq2JxqPAsCNJalnvIzHmHSGfttCFkSz0YqcCXuB0NO
         QZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273153; x=1798877953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=Q/YjZaJrmbPbjleiDtfDmpTQA0Hur4A1sD0cMlFQ9Cy62GlJa/RZD/pfFn+UCPzD8q
         kXBWsfnA8GxcolkCkdadZQVuoWB/RPeaj/VnSFBdo7+THyEKi1FulCjxuCoBCzYc7e7L
         0F83T6yKR7xkc6vXs55qc1sZZshvf/fhIGvKZTdLjhKveekwOXOTwOafknX0KF9TIyEm
         x6eD7YQEC860dlSbG+l3MKvAaE2/0e1S1ajjPjXjkrmSYaNUeVXbAAGOh79UNBFPX5cg
         Z915vbSSqPwFcvUg2BKWIsGEu3IYn+SMdBgOQZT+pgOU/Ot8QK4KuadnjXB1QrW27ZvR
         mNFA==
X-Forwarded-Encrypted: i=1; AL+hErHpoMUI4NYulBcJbPQs+AOGGTMZIXXIQEO8luG9zogc/u7YLb0N1opNuKrNP7h3jkBvJHR9ps0YaUNS+cczNliC@lists.infradead.org
X-Gm-Message-State: AB4q+uHMS0/49RcwiRd/nf6grwdGY9KBsDwO+3L59lM7JcnA+p2gU9Ta
	VPDaf8SyLIl+NnbHHT6kwtdoAN28BgC2hji/gJ3pM56yTKpDenTMoaSBuzNWnm2M4tU=
X-Gm-Gg: AZFdTZeX6ALBZkz1+13Ah4wzbxK1tmirmhD7t4q2jN3VCP0FxJIyJWPxxQa5oCwzkx2
	EvJcerZallDWj+hse32if4f+o7fAqNL9icuA3kwrEJw7nWrA0GNtU0CBEvQojD8gvh628BpjIvt
	hJwiOM6FlbXxsa70XDF+IgZTK9VwnGOR6qUaqyiJDOKkJa4jVeV4UBoSUSZJGH0hTXiyWHBQyRW
	IDl2vQedJsp6JsWq2bGHLH50B9BTKObVygqMEd7mIOQFYO5nr3voMLkry6G7N4c+Adxfu6OiDoC
	idZpn9tgPOsyHQCAA44m9GX9oljspRfKoe0Lu12Kvla9onYyHN49cn6gL+3t3+1MNj6V4+UFVC1
	BZj3MG8a3Jh5eBuLnPRg0Zp9rfPUR5/7nQwbtjU6ZjRMhK2D+0K1AXOTOq+6b5G+PQr0c43k76M
	+INuP1yYn8+liwdevJr9G7X+iEs7IaoGpP3RX3lAZMeYWigipa/WDbrTihzt0mbQgaWOc+pckHD
	BdRdeuoTQp5+7apFzchylIjCPSh5iqURrlZATsYuj362yIJNTxCkGwKaROFXGijyW/FI/xlcMRn
	Ca3gb0SUgExO5jb2qw+lXbcefsTbp79X6ycsZWeWzPioA5/KZPQkrB8IDuXUHX+2P6dWS4bjEiN
	WfGkrXVPTb8v9uPmH2nBCUR24dg/+a5z5UmBh9is=
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr6266460a12.39.1798273153135;
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:00 +0000
Subject: [PATCH 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001915_157098_5B025BE8 
X-CRM114-Status: GOOD (  14.27  )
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

Add the devicetree binding schema for the Google Tensor G5 (Laguna)
Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
UFS 4.0 host controller integrated behind a Google wrapper.

As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
integrations of the DesignWare UFS IP, no generic Synopsys fallback
compatible is added.

The controller does not implement MSI-based ESI. Instead, it routes 16
dedicated interrupt lines directly from MCQ interrupt aggregation groups
0 through 15 to the GIC in addition to the main UFSHCI interrupt.

The Synopsys DesignWare M-PHY has no register block of its own: its
control bits live in the wrapper, its firmware SRAM is a separate
region, and its internal registers are only reachable through the host
controller's UniPro DME interface. Describe its reset, firmware SRAM,
and supplies directly in the host controller node rather than in a
separate PHY node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 182 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
new file mode 100644
index 000000000000..6cabc2f94c03
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
@@ -0,0 +1,181 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/google,lga-ufs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  The Google Tensor G5 (Laguna) UFS host controller is a Synopsys DesignWare
+  UFS 4.0 host controller integrated behind a Google wrapper whose control
+  registers are in the "top" register region. The integrated Synopsys
+  DesignWare M-PHY has its control bits in the "top" region, its firmware SRAM
+  in the "phy-sram" region, and its internal registers accessible only through
+  the host controller's UniPro DME interface.
+
+allOf:
+  - $ref: ufs-common.yaml
+
+properties:
+  compatible:
+    const: google,lga-ufs
+
+  reg:
+    items:
+      - description: UFSHCI registers including MCQ and inline crypto registers.
+      - description: Top wrapper control registers, including M-PHY control.
+      - description: M-PHY firmware SRAM.
+
+  reg-names:
+    items:
+      - const: hci
+      - const: top
+      - const: phy-sram
+
+  clocks:
+    items:
+      - description:
+          Reference clock output to the external UFS device, distinct from
+          the internal M-PHY reference clock.
+      - description: HSIO_S auxiliary clock.
+
+  clock-names:
+    items:
+      - const: ref
+      - const: aux
+
+  interrupts:
+    items:
+      - description: Main UFSHCI interrupt line.
+      - description: MCQ interrupt aggregation group 0 interrupt.
+      - description: MCQ interrupt aggregation group 1 interrupt.
+      - description: MCQ interrupt aggregation group 2 interrupt.
+      - description: MCQ interrupt aggregation group 3 interrupt.
+      - description: MCQ interrupt aggregation group 4 interrupt.
+      - description: MCQ interrupt aggregation group 5 interrupt.
+      - description: MCQ interrupt aggregation group 6 interrupt.
+      - description: MCQ interrupt aggregation group 7 interrupt.
+      - description: MCQ interrupt aggregation group 8 interrupt.
+      - description: MCQ interrupt aggregation group 9 interrupt.
+      - description: MCQ interrupt aggregation group 10 interrupt.
+      - description: MCQ interrupt aggregation group 11 interrupt.
+      - description: MCQ interrupt aggregation group 12 interrupt.
+      - description: MCQ interrupt aggregation group 13 interrupt.
+      - description: MCQ interrupt aggregation group 14 interrupt.
+      - description: MCQ interrupt aggregation group 15 interrupt.
+
+  interrupt-names:
+    items:
+      - const: hci
+      - const: mcq-iag0
+      - const: mcq-iag1
+      - const: mcq-iag2
+      - const: mcq-iag3
+      - const: mcq-iag4
+      - const: mcq-iag5
+      - const: mcq-iag6
+      - const: mcq-iag7
+      - const: mcq-iag8
+      - const: mcq-iag9
+      - const: mcq-iag10
+      - const: mcq-iag11
+      - const: mcq-iag12
+      - const: mcq-iag13
+      - const: mcq-iag14
+      - const: mcq-iag15
+
+  power-domains:
+    maxItems: 1
+
+  reset-gpios:
+    description: Device reset GPIO (active low).
+    maxItems: 1
+
+  resets:
+    items:
+      - description: M-PHY reset.
+
+  reset-names:
+    items:
+      - const: phy
+
+  vdd-mphy-supply:
+    description: M-PHY 0.75 V supply.
+
+  vddh-mphy-supply:
+    description: M-PHY 1.2 V supply.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - reset-gpios
+  - resets
+  - reset-names
+  - vdd-mphy-supply
+  - vddh-mphy-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        ufs@3c400000 {
+            compatible = "google,lga-ufs";
+            reg = <0x0 0x3c400000 0x0 0x10000>,
+                  <0x0 0x3c410000 0x0 0x10000>,
+                  <0x0 0x3c700000 0x0 0xa000>;
+            reg-names = "hci", "top", "phy-sram";
+            clocks = <&hsios_ufs_ref_clk>,
+                     <&hsios_ufs_aux_clk>;
+            clock-names = "ref", "aux";
+            interrupts-extended = <&hsios_multicast_aggr_6_intr 17>,
+                                  <&gic GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "hci",
+                              "mcq-iag0", "mcq-iag1", "mcq-iag2",
+                              "mcq-iag3", "mcq-iag4", "mcq-iag5",
+                              "mcq-iag6", "mcq-iag7", "mcq-iag8",
+                              "mcq-iag9", "mcq-iag10", "mcq-iag11",
+                              "mcq-iag12", "mcq-iag13", "mcq-iag14",
+                              "mcq-iag15";
+            pinctrl-0 = <&hsios_stby_ufs_refclk>;
+            pinctrl-names = "default";
+            power-domains = <&hsios_ufs_pd>;
+            reset-gpios = <&hsios_pinctrl 0 GPIO_ACTIVE_LOW>;
+            resets = <&hsios_ufs_phy_rst>;
+            reset-names = "phy";
+            vdd-mphy-supply = <&ldo_1s_reg>;
+            vddh-mphy-supply = <&ldo_24s_reg>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..9bc4a17418f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


