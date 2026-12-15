Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821E9606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JSmGfCb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nGMSHZzK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=; b=0JSmGfCb21OqAr
	S7W1GBR0Nagyej27J+Q6kOxrGcUE4WinNdhY2t938HVOBa3ZCfSthZcKTG4gke5LiP81csm+aAO6c
	yVy3cO5BI7meysk3p1WQm3z3qlTh1BiHtXe+QPJ72X3jBwfyZa6RllSHV6NUFFbGhl4El7mIAisRP
	midWJP7lco9hzGFZa7xGfmaHl8ktGw9FbadDOjWdRwkuUWSr+/c0C77TvD01W/YuiCw+xnxzhNTBj
	w0Ep+uQkMxNhZrrvFSbQQzyL8K96UtM1ZsI3i8vyUQT8V0bJdalkE+G4AcJ+Dd5OGeA6qx3Gnpd4v
	JIKqFFJ3eKk+415pukqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhy-0000000B31u-0quw;
	Tue, 15 Dec 2026 15:44:54 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhY-0000000B2lT-35Qo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:31 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167165866b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=;
        b=nGMSHZzKIPtcPS7zDJ22nSIk6LcYcs3Gg3Z4aTACsPd4DSGBrZib0t5W6YjMXSpnTh
         xF+16YhmHH61X4oTlXsgQ6y//JNQgUOZk5Aay5sQnvhrhgAttmiAshDG0cc86hFG1Vc8
         hpZ3b1F8AlAWq+wvX+bGG2hUBX6bxSzzlpvIZJknxsD4PKrQfQBJ6CGQCijukKrqFHYO
         W9gu6x4nQjxbpS/B3JSFv89E37QF7g4vYdlq8wEXPc258kXOnP4usERiGz25/BJRV+/f
         tPnqK94Fls0fR1bPV4CLqt4dOyQDltuP06GZlwaagYuJt8ue6NmzNjRwuWU4e+xfjOHS
         kC7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=;
        b=ndxdVRv7X/C1iIp7TbfuuDLLg2uhww2vW6VJSHGY3YTVIx5Jy73bgAWQM5s6t/unym
         YK3sbIDAD9gi+3iGb7uFALDjlPYsQ/VwlYQDDhg80ypHCFnLN0H/pksdiL3rEpuLrEf+
         ygm7IGtr2TLy2oRZzrH//UrNX7BaJGeF8g8a7LpfmBvhW6R4g/LgZYFwDa3QA7tGsFdY
         M0J+IA6N1t8GzUCazAdYIV5PKLylStFCni2wJFlnWJgMWLdVG5+FKbjHmFadg68MPGM4
         Y3TrNYPHMipluWD/2/TM9pDd3sABdtZ4YRRuNi6qP5yd9aed5ZvFNOzs4Yy6djGgRftJ
         HX2Q==
X-Forwarded-Encrypted: i=1; AL+hErFtVz+TCKmeI1KmhVAenbRmnSZGbaaDYemJbPKDW/9O/jbvshJVMv6QpIXfVNdfFmMLtHbylGLClfBfzhXcqKV7@lists.infradead.org
X-Gm-Message-State: AB4q+uEZBwh1rdBlGo5ffH/Xjhn+O9UCnY/aRl4I65vupIfHWohLJ1p6
	dMbREg+wyIgz9a+bn4HY7erFVNhgPTo8W0X1bT6joG8hrveZgZxP+gZ22VCfT4EDIcg=
X-Gm-Gg: AZFdTZe2qcZ6EzP1OIvUBYI6eLsbxUeMyDgVHFYnIc38+XjNbd8P7rjN6bh+hFMed8b
	LA1HEohXGlCGyRDLrdIqrOQzdCvJcyESYNfam5TzTqbq28y/YuwEjCFLnbtGFNFNdBVVLM6O48W
	L2kcL4rnO+8XK601EvV7uDKhdmCP5v31i3sL1JKbSxd7RE4/nij0LeK8eT5QqEGvVy9EO2KJ864
	i8kf2oPDOL0zVs1u1ltJeyq47v6YvEYsyIJrTe8q+ZQ01F0uZ4YztAx5KmCQxwlCBfNZhfS06vn
	9jsTLh5jKMCYVf/Fz1VI/2OaK1Tt24U8ZrsPh6YU7tK4eC4yGxY9g/bhlJoRHStz32aSWqOwixl
	15BcW0ofFEHNN+YUfPIW5N+wGnMvzzfntM5umqbGmREhBD8GuzsA2BrwfQ8rHYXC1jsiI2XNqIA
	AJajHZVNg3cCPAs+m3Mjm2Br67dcOxSmIg9Y6g75jWqy/Ky9KaoHaxtvr+hjLQ2iNqXusydkfre
	kyZNvAHoHWl0uOcMfz/pIcsqPjbNGyDwcEIwZMSFTrkGJP307uU7satzBIK6ea1KTC04+E+e0my
	y1ncm+1hPrxGcGwcXPsaVIGxJtguu/PWosxJmN3+HK/KYbfCJwtAUi4vQqhzkkE3hnB/idyF4sj
	JRa4blpAMS4LF+h0+P9Fj9NYEIgCD9w/82kSc3Ws=
X-Received: by 2002:a17:907:d046:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c55f39aaf48mr712917866b.35.1797349466296;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:12 +0000
Subject: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074428_851969_33E096CD 
X-CRM114-Status: GOOD (  19.28  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 123 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 +++++++++++++
 3 files changed, 199 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
new file mode 100644
index 000000000000..9533915acd57
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
@@ -0,0 +1,123 @@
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
+      S2MPG10_METER_VBAT (0) selects VBAT and S2MPG10_METER_EXT1 ..
+      S2MPG10_METER_EXT3 (1 .. 3) select the VSEN_P voltage of that external
+      rail.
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
+            1 .. 3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
+                     VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
+        minimum: 1
+        maximum: 3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value of the shunt resistor connected between the VSEN_P and VSEN_N
+          pins of this input.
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
+            4 .. 13  - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
+            14 .. 16 - buckd, bucka, buckboost (S2MPG11 only)
+            17 .. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
+            32 .. 47 - ldo16m .. ldo31m (S2MPG10 only)
+        minimum: 4
+        maximum: 47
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
index a6474e59d1e5..d0c08afffe97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25447,6 +25447,7 @@ L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
 B:	mailto:linux-samsung-soc@vger.kernel.org
 F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
+F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
@@ -25456,6 +25457,7 @@ F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
 F:	drivers/rtc/rtc-s5m.c
+F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
 F:	include/dt-bindings/regulator/samsung,s2m*.h
 F:	include/linux/mfd/samsung/
 
diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
new file mode 100644
index 000000000000..7d5e4b0a65c7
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
+#define S2MPG10_METER_VBAT		0
+
+#define S2MPG10_METER_EXT1		1
+#define S2MPG10_METER_EXT2		2
+#define S2MPG10_METER_EXT3		3
+
+#define S2MPG10_METER_BUCK1		4
+#define S2MPG10_METER_BUCK2		5
+#define S2MPG10_METER_BUCK3		6
+#define S2MPG10_METER_BUCK4		7
+#define S2MPG10_METER_BUCK5		8
+#define S2MPG10_METER_BUCK6		9
+#define S2MPG10_METER_BUCK7		10
+#define S2MPG10_METER_BUCK8		11
+#define S2MPG10_METER_BUCK9		12
+#define S2MPG10_METER_BUCK10		13
+/* S2MPG11 only */
+#define S2MPG10_METER_BUCKD		14
+#define S2MPG10_METER_BUCKA		15
+#define S2MPG10_METER_BUCKBOOST		16
+
+#define S2MPG10_METER_LDO1		17
+#define S2MPG10_METER_LDO2		18
+#define S2MPG10_METER_LDO3		19
+#define S2MPG10_METER_LDO4		20
+#define S2MPG10_METER_LDO5		21
+#define S2MPG10_METER_LDO6		22
+#define S2MPG10_METER_LDO7		23
+#define S2MPG10_METER_LDO8		24
+#define S2MPG10_METER_LDO9		25
+#define S2MPG10_METER_LDO10		26
+#define S2MPG10_METER_LDO11		27
+#define S2MPG10_METER_LDO12		28
+#define S2MPG10_METER_LDO13		29
+#define S2MPG10_METER_LDO14		30
+#define S2MPG10_METER_LDO15		31
+/* S2MPG10 only */
+#define S2MPG10_METER_LDO16		32
+#define S2MPG10_METER_LDO17		33
+#define S2MPG10_METER_LDO18		34
+#define S2MPG10_METER_LDO19		35
+#define S2MPG10_METER_LDO20		36
+#define S2MPG10_METER_LDO21		37
+#define S2MPG10_METER_LDO22		38
+#define S2MPG10_METER_LDO23		39
+#define S2MPG10_METER_LDO24		40
+#define S2MPG10_METER_LDO25		41
+#define S2MPG10_METER_LDO26		42
+#define S2MPG10_METER_LDO27		43
+#define S2MPG10_METER_LDO28		44
+#define S2MPG10_METER_LDO29		45
+#define S2MPG10_METER_LDO30		46
+#define S2MPG10_METER_LDO31		47
+
+#endif

-- 
2.56.1.987.g2ec0ab4260-goog


