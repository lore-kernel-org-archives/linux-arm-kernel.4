Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9B460A5BC8
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08t0XDd3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdabPN06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=; b=08t0XDd3O6MRVz
	yDo4eWOVph1PTosNczqBWWdWsQ2aujftvngVfKC6rRq0fXYBjRdc3kXP1oIHMApd2LZrDsSXKauFI
	IOoUKhu5JXgvGWRsgYrssSIX60L0L57AO3BOsbD/xMxyWCsJxIRTD7j78VKRkx5qWuNXDr+o2Yrko
	rrRTVLCBfh9QP34ELwZcoXe5fQXTcutm0qOnUf6T4Jdi9z+j7qgzGd9E1U0wQNU9aca6B1HmlcZvT
	JTko02cC1VSekQGpbf2DsN7lghLsLzNlgRMd3VeBKE0LniUzRweLXgc5axyM5yvstU/+XCWgJ3NkI
	NfLYZlRHDTwza+5J2dSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqZ-00000004iyt-45Qa;
	Sun, 13 Dec 2026 11:34:31 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqV-00000004ivu-3mE9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:29 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso1801219a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161666; x=1797766466; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=wdabPN06uxcXzcyBGtqKLtdOgtR2KRYgYzYWpZ0HLU3EuUErmypnEKRFOJAGks2bPb
         izOiLfmEP/KO6yqloWg+oKQCuRVgaOeTx5gwB66i2qABTYxIH5LE6WWJqiY5On0Av4MO
         D0qKAygwFLC6nG1vzr+TE54vExLPsu46/6Wp+lSzldEca+3iUz0b7mkcOT63kb7bCl7N
         2/wOTfctY5czZt/Qw9PrPxfKR4qQdMIOnxd6fRk0V1Xy3SdrhQeyAqlDItrDuCQG74Tt
         CF6iu4XAfX7Fd2PxDrAEjNgh+sB1q7g+AP77EO13Os6747uwymhQSJVhSXAzJ8rHVQms
         gezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161666; x=1797766466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=ZqbDDJNo0Ttt4ZYZwAP8BNU3mNigZwP6oHskmrHN36A3CZKWmPAiqfBzu30ICXECIF
         5exd1DVl2N+Nzjsze7U7hoVrMlbK4igf77+v8R3Ben2pQy4UxZQoJ1ytxWtkSXkBHjxd
         OuEaUp3ruODKJeFJs0elNz7nG1ddk7jt2muqRNmdzmuBwdTH51EbytnYP5C9BOOiCkXv
         MZfHeU9qzf4haAPt4Lz8G0yOczCX3FOJRSP7MygSETRlVMZK6endTLMiIrWIQoBRMjjS
         gUI9BV7gOTLj82oWLswA0VZbPKMYuDF/9qK9xWmn4Twu29fN9w3DVZlCvMh1BFb89yhB
         wGpg==
X-Forwarded-Encrypted: i=1; AL+hErH0HR2oDJrAudNAf6eijVS6yj3u1CbcbpYZiRhCpwOw+UcvRuFg1RrlG0euQo3EotalDq1QeKiwvdXtJ/sLuD8g@lists.infradead.org
X-Gm-Message-State: AB4q+uFPBEh7P1fTldphpibymFnPAvn/Uot1M2DtShQlgO7GrDzf12Jo
	LV0jsM58V6pfivLnW2OUNIrQ/gX/N3BnqmTMIi8Tw3rN/ijLVc5dqOeJ
X-Gm-Gg: AZFdTZemLYByEzifXgMLIOvDFFlWJTYS9RNJEWRunr+D4+5Y2yAdrPJfaQArOjJ4+v5
	8XgGfjnMwo4mAAk30LiqC/a+sElehbjdIeyJ00g0L2EihbI8PKq5h5RyJOdQ2b5KXNyiVNSxzox
	lmg5KeOGvuj5z2M45qnK8bFNAKO+mF3n36rzhwyBW5rCUm6H/OrbKlIrRGxvEYi9nuugn9JyA5P
	Y1OkNmK+EKfR8/YK9lQkruFhT1YXdRwFkefF8a0u28QquHIC2kVE9dqxCehr95aU5sbGRnuUk6F
	CB+j/j2c17S+dx5agsLCAkKCY03K+ee6bwjaPxXaFChznv1hU5yWOlgkz1uezkovqaK5n+OnqgN
	k1zyzruZ7ViLKv1jWCkUeOjsjxoz9noXOgCsdrd2NZiLmGjuh4OMOk8wiHdG80tunFWAKef7zV5
	B7Grf3BKKMEd2vqKsO7h0DJUv4BRYcRPxQfPWR/wwHEOcVeOQXF5gX6l02eW5p69WAkkPXv2uPE
	V1e4XGRZKdB8JLode1r4pP0dgSW97EDuxPCc1bYYlecw6mB9w6nQPVHJb3oNQY6GJz5g3mJ7dZH
	4otK/vuXrY92gQdc7Kbj054RLA==
X-Received: by 2002:a05:6402:1f87:b0:6bd:304b:8cbe with SMTP id 4fb4d7f45d1cf-6c36c5708a3mr1810524a12.22.1797161665691;
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d533093sm1010559a12.17.2026.12.13.03.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Sun, 13 Dec 2026 12:33:39 +0100
Message-ID: <20261213113411.2139181-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033428_008307_04FE00F0 
X-CRM114-Status: GOOD (  22.55  )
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

Convert the Broadcom AXI (bcma) bus binding to DT schema. I also
fixed the example, which had a stray semicolon in interrupt-map, and
added the missing node for the GIC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ---------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 102 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 3 files changed, 103 insertions(+), 53 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt b/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
deleted file mode 100644
index edd44d802139..000000000000
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
+++ /dev/null
@@ -1,53 +0,0 @@
-Driver for ARM AXI Bus with Broadcom Plugins (bcma)
-
-Required properties:
-
-- compatible : brcm,bus-axi
-
-- reg : iomem address range of chipcommon core
-
-The cores on the AXI bus are automatically detected by bcma with the
-memory ranges they are using and they get registered afterwards.
-Automatic detection of the IRQ number is not working on
-BCM47xx/BCM53xx ARM SoCs. To assign IRQ numbers to the cores, provide
-them manually through device tree. Use an interrupt-map to specify the
-IRQ used by the devices on the bus. The first address is just an index,
-because we do not have any special register.
-
-The top-level axi bus may contain children representing attached cores
-(devices). This is needed since some hardware details can't be auto
-detected (e.g. IRQ numbers). Also some of the cores may be responsible
-for extra things, e.g. ChipCommon providing access to the GPIO chip.
-
-Example:
-
-	axi@18000000 {
-		compatible = "brcm,bus-axi";
-		reg = <0x18000000 0x1000>;
-		ranges = <0x00000000 0x18000000 0x00100000>;
-		#address-cells = <1>;
-		#size-cells = <1>;
-		#interrupt-cells = <1>;
-		interrupt-map-mask = <0x000fffff 0xffff>;
-		interrupt-map =
-			/* Ethernet Controller 0 */
-			<0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
-
-			/* Ethernet Controller 1 */
-			<0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>;
-
-			/* PCIe Controller 0 */
-			<0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
-
-		chipcommon {
-			reg = <0x00000000 0x1000>;
-
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-	};
diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
new file mode 100644
index 000000000000..14a59b4828b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/brcm,bus-axi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom AMBA AXI bus with Broadcom plugins (BCMA)
+
+maintainers:
+  - Rafał Miłecki <rafal@milecki.pl>
+
+description: |
+  The cores on the AXI bus are automatically detected by bcma with the
+  memory ranges they are using and they get registered afterwards.
+
+  Automatic detection of the IRQ number is not working on BCM47xx/BCM53xx
+  ARM SoCs. To assign IRQ numbers to the cores, provide them manually
+  through device tree. Use an interrupt-map to specify the IRQ used by the
+  devices on the bus. The first address is just an index, because we do not
+  have any special register.
+
+  The top-level axi bus may contain children representing attached cores
+  (devices). This is needed since some hardware details can't be auto
+  detected (e.g. IRQ numbers). Also some of the cores may be responsible
+  for extra things, e.g. ChipCommon providing access to the GPIO chip.
+
+properties:
+  compatible:
+    const: brcm,bus-axi
+
+  reg:
+    description: ChipCommon core registers
+    maxItems: 1
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  "#interrupt-cells":
+    const: 1
+
+  interrupt-map: true
+
+  interrupt-map-mask: true
+
+patternProperties:
+  "@[0-9a-f]+$":
+    type: object
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    axi@18000000 {
+        compatible = "brcm,bus-axi";
+        reg = <0x18000000 0x1000>;
+        ranges = <0x00000000 0x18000000 0x00100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x000fffff 0xffff>;
+        interrupt-map =
+            /* Ethernet Controller 0 */
+            <0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* Ethernet Controller 1 */
+            <0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* PCIe Controller 0 */
+            <0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+
+        chipcommon@0 {
+            reg = <0x00000000 0x1000>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..9ce38a52a838 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5716,6 +5716,7 @@ BROADCOM SPECIFIC AMBA DRIVER (BCMA)
 M:	Rafał Miłecki <zajec5@gmail.com>
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 F:	drivers/bcma/
 F:	include/linux/bcma/
 
-- 
2.56.1


