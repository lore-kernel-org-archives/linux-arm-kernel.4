Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B985B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGHhGLvb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IVjAmYVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=; b=IGHhGLvbJd2VPP
	kGL8HBo+EsLi2OAYqnAvPZeseJ8X7mZdOwNjse239MWhJ6JknHMwml4MUl+tmziDjDC7wpgRYWvlC
	+YUMPcSpsf1MFyRkTY26Opbtc3jt96e5uE/bHVEFEN3pRI1Fyj6QBaYxv/f6mJqAgyiSidp895f26
	QFCbObGsNGh/5YpzoS6PhXUTpq3Or88DR5PT61Lk74TltXrrdgfFFnZAOt9xttnbp9ph6YAqaT00A
	4pX6BrcqUk9CQFIVqL45+MJeTxjFxeF5GkKLvIV6Ut2qEpSuRdWNZEeK+AX4qKmt3vuegceRYor30
	G8Q/BU6r8eJJV6HFC3ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3F-00000000bzx-1Jo6;
	Thu, 17 Dec 2026 22:34:17 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK37-00000000bv1-102O
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:10 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c566eb60272so225598766b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546847; x=1798151647; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=IVjAmYVehTnuqTzpUfr36uzu/vogiFWDlJSDX2+L+mCmcX4x4qqGZhvmKWeRkJgb5w
         eijrHxFEhMJAAmUfrksAo58qJH5lcA8ttGohntm0mn2Km5H929l3Frpa3srIE233Oy9s
         U+8FxfKmwXBEmtI5nPxsLa2YnsZ8hZzk5cNUDWNNt+fvzp9ewZ2PGKQx7Giicm69861z
         9Yy9z9HW9VCmxzEjIuzCd4FyYFF4eMy/8LZKql5nUVDQPrGAZhn0EfznUwA7Y5age5jJ
         Nqrm4l9qO2ljsiuGQVhdrcx3Y8nymAuqPahoTj3pNj/6D0hEGNRKW6UwhQs679gxp8TN
         4YGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546847; x=1798151647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=OssB/9SDrw3ht4e+dJyf4jOqrjJjMDJiDcPz/D6xwvLYjQ1yZGckbXAr0FlGMSnosm
         zRxyZG/Odvg80zGuY9CK50fgtVo/R1Hj3cG9JEL7lLGGngWIfZNy78sLaEap2RqSHqKK
         ltSgET4nbp7X8x6IJ7djbmJqLhZBKIdrfRVXEoMi3MqoR6RikLBHkGlOVAwBLk6xygRu
         LXKVNQytJn3hJ+0Vea2W4HYmqN0031cs90Y5ervEHPzd6HCcr5BG0PPvgXl9/kJQj7SC
         mQI2ihLBqHvbD/Dc4/ms6NCADboEVtyDmDLiyHqPNXHGcNeSyskOz4N5fNFqyiIw0BZ6
         c0LA==
X-Forwarded-Encrypted: i=1; AL+hErFaaMfbUUCTQlPE5dtK9nEw868YykZgICwWBOWIyw+WUHvTFHJv/z6JAslBkX0Vd2NEKfg3e1VQa9Wt0AWG3GUr@lists.infradead.org
X-Gm-Message-State: AB4q+uE0shRd8sgE8KU4PAkCSihb8iY4rUPQjf+ghCB4WTAQYdfFRNbu
	2w8GqiqF3rQJ2gB9TtFyeG6fDsjzt/+WNhj13RIWMnFCTdjHTRSB47OxGbXYB1jtd2M=
X-Gm-Gg: AZFdTZdxunht13SX5dZwSW+qqccNyHGQCFnr3rL5val6Ls6p2v7FQirrOqpZr4I5f/R
	+ZMvOZLlMTVALMske5t4RSHN/ikm3nFIFESqfaCCvpvAHH0z3V1Jp1gSCioo1Z1F7XyzzhSGFZU
	jO3pmk9imwOjvb8ssTXQorOpsYNTKHW4MXwBJJLGjMmMKUgcrTszB27v/gqf1wkSKR9kVphKQlT
	5XI6MDJErqIMMsoPHhnaJQnaNRPGZONrDdICbaVYaAX3cLv/e+6Ve1Puf3Y2UKJETV2V6oTQuFR
	5g5NMpXgSX00JXhfea3/v6E4hdZe/KqtzwzfecL1JEz1TXSQbpRhcjinW7cQNWbmL6mwufcJSLl
	x0Y53Oc3PlkCe9LVOjBWrVAJd8/R4vhvqd28E2N5PlSB9WVJhaqma6rjzMuGJqXW+k0yiiKnRRs
	TT6N+AO3lmP82Sl3rihgCjIam3REPQZJSK1mgGptFUl36FeBmJbD2fm/delDwrCeZeWwdg7e+sI
	RLn+BfDtvdEaMpNn5LnwTUjR6Y8BTfoUQV2xngsTYZUE0GTx4ro0Ubi1z3kiP14V3k6Ydq7+Qmh
	fV9ZI0vB4aPpR60z4T0cTe7zgEh4cbnbcS2Ga+36OeV1B+ItfNEkJ49vks1FCgeHVmAHZEFGETk
	Zu4M1ypRcs1eFNFY7P1oN5dftEqDPHEddPaPCQ5o=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr253688966b.49.1797546847494;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:06 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:02 +0000
Subject: [PATCH v2 01/18] dt-bindings: iio: adc: add samsung,s2mpg10-meter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143409_326993_CA81B695 
X-CRM114-Status: GOOD (  18.98  )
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

The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
measures current and power using a multiplexed 12-bit ADC. Its inputs
are the outputs of the PMIC's buck converters and LDOs, and three
external rails per PMIC, each sensed across a shunt resistor. The power
meter also measures the voltage on the VSEN_P pin of each external rail
and the battery voltage. Up to eight inputs can be measured at a time.

Add a binding and specifier header for the power meter covering optional
channel labels, shunt resistors on external sense inputs, and consumer
references. All outputs of the PMIC's regulators can be measured
without further description. A channel node gives an internal rail a
label, or describes an external rail's label and the value of its
shunt resistor. Consumers refer to a measurement of an input using two
cells.

samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
compatible because S2MPG11 has a shifted meter register map (an extra
control register shifts BUCKEN, MUXSEL and LPF registers, and moves
LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
with different current and power scales, and lacks S2MPG10's DSM offset
trim registers.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 124 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 ++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
new file mode 100644
index 000000000000..3c0dd444bc75
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/samsung,s2mpg10-meter.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S2MPG10 and S2MPG11 PMIC Power Meter
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  This is part of the device tree bindings for the S2MPG10 and S2MPG11 Power
+  Management ICs (PMIC).
+
+  The power meter measures current and power using a multiplexed 12-bit ADC.
+  Its inputs are the outputs of the PMIC's buck converters and LDOs, and three
+  external rails per PMIC. An external rail is sensed across a shunt resistor
+  connected between a pair of VSEN_P and VSEN_N pins. The power meter also
+  measures the voltage at each VSEN_P pin and the battery voltage. Up to eight
+  inputs can be measured at a time.
+
+  The outputs of the PMIC's buck converters and LDOs can always be measured.
+  A channel node for one of them is only needed to give it a label. An
+  external rail can only be measured if it has a channel node.
+
+  See also Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml and
+  Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml for
+  additional information and examples.
+
+properties:
+  compatible:
+    enum:
+      - samsung,s2mpg10-meter
+      - samsung,s2mpg11-meter
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  "#io-channel-cells":
+    const: 2
+    description: |
+      The first cell is the measurement (defined in
+      dt-bindings/iio/adc/samsung,s2mpg10-meter.h):
+        - 0: power
+        - 1: current
+        - 2: energy
+        - 3: voltage
+      The second cell is the meter input (S2MPG10_METER_* in the same header),
+      matching the reg property of the channel nodes. For voltage,
+      S2MPG10_METER_VBAT (0x0) selects VBAT and S2MPG10_METER_EXT1 ..
+      S2MPG10_METER_EXT3 (0x1 .. 0x3) select the VSEN_P voltage of that
+      external rail.
+
+patternProperties:
+  "^channel@[1-3]$":
+    type: object
+    $ref: adc.yaml
+    description: An external rail.
+
+    properties:
+      reg:
+        description: |
+          The external meter input (S2MPG10_METER_EXT1 .. S2MPG10_METER_EXT3):
+            0x1 .. 0x3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
+                         VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
+        minimum: 0x1
+        maximum: 0x3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value of the shunt resistor connected between the VSEN_P and VSEN_N
+          pins of this input.
+        minimum: 1
+
+    required:
+      - reg
+      - label
+      - shunt-resistor-micro-ohms
+
+    unevaluatedProperties: false
+
+  "^channel@([4-9a-f]|1[0-9a-f]|2[0-9a-f])$":
+    type: object
+    $ref: adc.yaml
+    description: An output of one of the PMIC's buck converters or LDOs.
+
+    properties:
+      reg:
+        description: |
+          The regulator meter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
+            0x4 .. 0xd   - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
+            0xe .. 0x10  - buckd, bucka, buckboost (S2MPG11 only)
+            0x11 .. 0x1f - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
+            0x20 .. 0x2f - ldo16m .. ldo31m (S2MPG10 only)
+        minimum: 0x4
+        maximum: 0x2f
+
+    required:
+      - reg
+      - label
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,s2mpg10-meter
+    then:
+      patternProperties:
+        "^channel@(e|f|10)$": false
+    else:
+      patternProperties:
+        "^channel@2[0-9a-f]$": false
+
+additionalProperties: false
diff --git a/MAINTAINERS b/MAINTAINERS
index 3166920e959c..4bd92938e87e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25493,6 +25493,7 @@ L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
 B:	mailto:linux-samsung-soc@vger.kernel.org
 F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
+F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
@@ -25502,6 +25503,7 @@ F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
 F:	drivers/rtc/rtc-s5m.c
+F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
 F:	include/dt-bindings/regulator/samsung,s2m*.h
 F:	include/linux/mfd/samsung/
 
diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
new file mode 100644
index 000000000000..9a2c377c0647
--- /dev/null
+++ b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Copyright 2026 Linaro Ltd.
+ * Author: André Draszik <andre.draszik@linaro.org>
+ *
+ * Device Tree binding constants for the Samsung S2MPG10 and S2MPG11 PMIC
+ * power meters
+ */
+
+#ifndef _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+#define _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+
+/* Measurement: first cell of the io-channels specifier */
+#define S2MPG10_METER_POWER		0
+#define S2MPG10_METER_CURRENT		1
+#define S2MPG10_METER_ENERGY		2
+#define S2MPG10_METER_VOLTAGE		3
+
+/* Meter input: channel reg and second cell of the io-channels specifier */
+#define S2MPG10_METER_VBAT		0x0
+
+#define S2MPG10_METER_EXT1		0x1
+#define S2MPG10_METER_EXT2		0x2
+#define S2MPG10_METER_EXT3		0x3
+
+#define S2MPG10_METER_BUCK1		0x4
+#define S2MPG10_METER_BUCK2		0x5
+#define S2MPG10_METER_BUCK3		0x6
+#define S2MPG10_METER_BUCK4		0x7
+#define S2MPG10_METER_BUCK5		0x8
+#define S2MPG10_METER_BUCK6		0x9
+#define S2MPG10_METER_BUCK7		0xa
+#define S2MPG10_METER_BUCK8		0xb
+#define S2MPG10_METER_BUCK9		0xc
+#define S2MPG10_METER_BUCK10		0xd
+/* S2MPG11 only */
+#define S2MPG10_METER_BUCKD		0xe
+#define S2MPG10_METER_BUCKA		0xf
+#define S2MPG10_METER_BUCKBOOST		0x10
+
+#define S2MPG10_METER_LDO1		0x11
+#define S2MPG10_METER_LDO2		0x12
+#define S2MPG10_METER_LDO3		0x13
+#define S2MPG10_METER_LDO4		0x14
+#define S2MPG10_METER_LDO5		0x15
+#define S2MPG10_METER_LDO6		0x16
+#define S2MPG10_METER_LDO7		0x17
+#define S2MPG10_METER_LDO8		0x18
+#define S2MPG10_METER_LDO9		0x19
+#define S2MPG10_METER_LDO10		0x1a
+#define S2MPG10_METER_LDO11		0x1b
+#define S2MPG10_METER_LDO12		0x1c
+#define S2MPG10_METER_LDO13		0x1d
+#define S2MPG10_METER_LDO14		0x1e
+#define S2MPG10_METER_LDO15		0x1f
+/* S2MPG10 only */
+#define S2MPG10_METER_LDO16		0x20
+#define S2MPG10_METER_LDO17		0x21
+#define S2MPG10_METER_LDO18		0x22
+#define S2MPG10_METER_LDO19		0x23
+#define S2MPG10_METER_LDO20		0x24
+#define S2MPG10_METER_LDO21		0x25
+#define S2MPG10_METER_LDO22		0x26
+#define S2MPG10_METER_LDO23		0x27
+#define S2MPG10_METER_LDO24		0x28
+#define S2MPG10_METER_LDO25		0x29
+#define S2MPG10_METER_LDO26		0x2a
+#define S2MPG10_METER_LDO27		0x2b
+#define S2MPG10_METER_LDO28		0x2c
+#define S2MPG10_METER_LDO29		0x2d
+#define S2MPG10_METER_LDO30		0x2e
+#define S2MPG10_METER_LDO31		0x2f
+
+#endif

-- 
2.98.0.rc1.299.g237ac43ce3-goog


