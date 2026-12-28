Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FB2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Qxv7wEO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QntDRHYo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=; b=1Qxv7wEOkes0L0/nDNWvUzW4fA
	6mjsKwxMllIiUzds8NCjwsF9uUiY9isTQ++o0bH5j+JEZgcHXMZ4n1lPxtHT+O8WV7v8PcLy59aQB
	tKAYtZPt3R6czWMi9svKZgLw4tLFvdSqfwCNry3WztIGRQ55x+fXR/ix+w1ru1MbkTlV+rHVb6f0P
	Hkqx0rj3OI8nXszePCzhQZvOSnzDWCT+onwrWqADXbDEAuFQA2qY34WKHyQrbtC+qjhJ7GqSBbipi
	A58TtN8tjpUJiLkFy6gzKNEhwH6the81J+HspWGpnmj3eaA78GhzZMA2BRuC54vrfiFtSjJK5M8Sr
	qvhl612A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE9B-00000002boy-0RZl;
	Mon, 28 Dec 2026 17:04:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE91-00000002bl9-1esx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 17:04:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D8E3600D8;
	Mon, 28 Dec 2026 17:04:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477462;
	b=dlx/oiW6dKoNsr+y3pr1AX3pcsEctdFIRbslHsnzRouKhI2gemtmmxEuAZmxUzdeefi6
	 tQpdUYteYTeFThgjw2NiC3oq/koquAYCNPE/ib0+3KZa7t9iXT3fMdIsYqplqhE9iVLEx
	 OpLgNqVWwr2hnl8i7PHh3/L1VIUxwiXuyFKHnxkDimJpXIKTH22d8YYASgOqTU+2x+mAl
	 w1vtNdbP5pi9lmA0S0POEKHtXI9vCHlWLgc5QX5I1ncVW1WSB0jw5xrjHGia0VnvxCMOf
	 oSbPF3lwpsnFoNvtVefn0k3Zql5zjT4KFSSQEDaQnuSrFm17WTziiMfxrgudoFYIzTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=;
	b=D07JOyMR835uqk9v+Tthz2ktIinZEJ8KiUcDkxBpFnrfETdmtd4XaQ6f7dQWBd8asZ++
	 pzMnRAYm4k6sEugfSHtTP1kAWDgZdC1Cqw+sWOOmyjs/VUIa6TAefINjBXsY4fwOrL46U
	 zDCJ3HnxPRNv7rPXSCzFXORnXKvYxjJ+pfc02JEnTn3KkUC8nY+hSUM/t9iSahOE6iiUt
	 0szT2NiYK2clSw/zpu2QXeub0r+ypQv7irc8k0gv4ljFPGqwlNh12fWe2gpXdLVmoVuSs
	 KiJAnpi/250As3wtXTmL+tuj3FVCFdHaqorRCKAhXdh831QPQ/VjYkoBTZJXZh4JIDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E5AC1F000D9;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477462;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QntDRHYosNlVF3BuUPbTWAvOYOZ4aEjK4XaMRZqc0zrdpbo35L6onVV0kydihcU3X
	 OPh+QkbV7WYUMpGk2K+FBvOXHsuUPyaAlzXnLrKdTSAF69hfBFPBL4uB9R/gb1bhKZ
	 M5ti84SlRHYNkP10N2XhQx7ufo8jQjM4FSAjU8WxLhqSxNvJAtgNeheGw1jCDJqLrP
	 PolPb4yUOCFee2AkhHm/rTXDNtqmmkHXVlNkhYW7FHsqPJQdbwvNAil1vAykDOUjFR
	 sZSgKV6zRrFmZLojNysl4Y/8++yn0FQHrVzZ/+MwW5cuPT6mwldKxUDdUt6afH7vAi
	 hOmKcs2aZEFMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06DE558405;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 12:04:21 -0500
Subject: [PATCH v2 1/2] regulator: dt-bindings: add Intersil ISL6271A
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>
References: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
In-Reply-To: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xingjian Du <xingjian.du97@gmail.com>
Cc: Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477460; l=3239;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=4dhP+8hESAjcSWk72wHUXu6EOtuq6kHjd9KOrFGbtsk=;
 b=3ikKw5KucQJz/lccqtyrDM4LEu9aMTE9pIobp8kL9qUtF3vI8tkTXPTnnfs9S2nIzayugmEMO
 3QhqmttXDfyCA9GsysUGS426QSnhTyTpQ3YYB2/Ijm0PgEUPHIaSTsZ
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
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
Reply-To: xingjian.du97@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xingjian Du <xingjian.du97@gmail.com>

Add a binding for the Intersil ISL6271A I2C voltage regulator used with
Intel/Marvell PXA27x SoCs.

The chip provides one programmable core buck converter (core-buck,
0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
1.1 V and ldo2 at 1.3 V).

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
new file mode 100644
index 000000000..5445c8e4c
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
@@ -0,0 +1,74 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/isil,isl6271a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intersil ISL6271A Voltage Regulator
+
+maintainers:
+  - Xingjian Du <xingjian.du97@gmail.com>
+
+description:
+  The Intersil ISL6271A is a single-phase buck regulator with two fixed LDOs
+  intended for Intel XScale PXA27x core voltage scaling over I2C.
+
+properties:
+  compatible:
+    const: isil,isl6271a
+
+  reg:
+    maxItems: 1
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      core-buck:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Core buck converter (0.85 V to 1.60 V in 50 mV steps).
+
+      ldo1:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Fixed 1.1 V LDO regulator.
+
+      ldo2:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Fixed 1.3 V LDO regulator.
+
+required:
+  - compatible
+  - reg
+  - regulators
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@c {
+            compatible = "isil,isl6271a";
+            reg = <0x0c>;
+
+            regulators {
+                core-buck {
+                    regulator-name = "vcc_core";
+                    regulator-min-microvolt = <850000>;
+                    regulator-max-microvolt = <1600000>;
+                    regulator-always-on;
+                    regulator-boot-on;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccac..4ba55d977 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14101,6 +14101,11 @@ L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
 F:	drivers/counter/interrupt-cnt.c
 
+INTERSIL ISL6271A VOLTAGE REGULATOR
+M:	Xingjian Du <xingjian.du97@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
+
 INTERSIL ISL7998X VIDEO DECODER DRIVER
 M:	Michael Tretter <m.tretter@pengutronix.de>
 R:	Pengutronix Kernel Team <kernel@pengutronix.de>

-- 
2.98.0



