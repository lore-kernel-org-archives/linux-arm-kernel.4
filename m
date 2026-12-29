Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9D6606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TitMKITD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eAGAAVy/g+TnZ6mhsaRYBWMUFxYSntdnhhmQbZm4vfc=; b=TitMKITD5DcNLy
	GVK3EM3iZzdCDFgOWGbzB8l41ojD0mRlu/zdpALt8hkKfLppBM9KlelT3foAfiStKjjnfp8pFwir7
	qipFUfgDG8sGsqBqAZlvECc5AXUfHXL9CTqT3ZDuCWMmam0Bb7sW/ZOa48aVusfh8wBN92+5J+UTl
	+LPX9S0C4kY5ugz3wD778jkBSXHj39jAWZYiGQ7TVj5c3/G51/LDfPKO2lNL5CWrZ63HCEMaRPSLc
	552V8grtBSh/AJb0Px+hAj4gBd7ShoOxLfFNLXn1QB+nFrdcXsbtAbCZFquJ0ELaQwEf7iFyuR9SH
	+eOS5qZXO7LMuyE5fOAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSvC-00000003eug-2Da9;
	Tue, 29 Dec 2026 08:51:06 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSv8-00000003etY-11pU;
	Tue, 29 Dec 2026 08:51:05 +0000
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:50:57 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Tue, 29 Dec 2026 08:50:34 +0000
Message-ID: <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_005102_294866_AB57AEEC 
X-CRM114-Status: GOOD (  12.31  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
bindings for this IP.

The VDAC clock is part of the VPU clock tree and is currently managed
by the DRM CVBS encoder through the VPU node, so this binding does not
describe a clock for the PHY.

Also declare the compatible for the S4 SoC, which uses the G12A
programming interface, with its registers in a standalone ANACTRL block.

Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 65 ++++++++++++++++++++++
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 29 ++++++++++
 2 files changed, 94 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
new file mode 100644
index 0000000000000..fffaf816d543d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+# Copyright (C) 2026 Amlogic, Inc. All rights reserved
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic Meson Composite Video Baseband Signal DAC
+
+maintainers:
+  - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
+
+description: |+
+  On Meson8, Meson8b, GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is a
+  child of the HHI system controller described in
+  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+
+  On S4 the CVBS DAC registers are located in the ANACTRL register area
+  which is not modeled as a syscon. The CVBS DAC node is then a standalone
+  node with its own reg property describing the VDAC registers.
+
+  GXM reuses the GXL programming interface and is therefore described using
+  the amlogic,meson-gxl-cvbs-dac compatible.
+
+properties:
+  compatible:
+    enum:
+      - amlogic,meson8-cvbs-dac
+      - amlogic,meson8b-cvbs-dac
+      - amlogic,meson-gxbb-cvbs-dac
+      - amlogic,meson-gxl-cvbs-dac
+      - amlogic,meson-g12a-cvbs-dac
+      - amlogic,meson-s4-cvbs-dac
+
+  reg:
+    maxItems: 1
+
+  nvmem-cells:
+    maxItems: 1
+
+  nvmem-cell-names:
+    items:
+      - const: cvbs_trimming
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    video-dac@2f4 {
+        compatible = "amlogic,meson8-cvbs-dac";
+        reg = <0x2f4 0x8>;
+
+        #phy-cells = <0>;
+
+        nvmem-cells = <&cvbs_trimming>;
+        nvmem-cell-names = "cvbs_trimming";
+    };
diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f3a85c67ce8a8..05955be81c26c 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -24,6 +24,12 @@ properties:
   reg:
     maxItems: 1
 
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   clock-controller:
     type: object
 
@@ -36,6 +42,10 @@ properties:
   phy:
     type: object
 
+patternProperties:
+  "^video-dac@[0-9a-f]+$":
+    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#
+
 allOf:
   - if:
       properties:
@@ -77,6 +87,11 @@ allOf:
 
         power-controller: false
         phy: false
+        "#address-cells": false
+        "#size-cells": false
+
+      patternProperties:
+        "^video-dac@[0-9a-f]+$": false
 
   - if:
       properties:
@@ -99,6 +114,12 @@ allOf:
             - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
             - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
 
+        "#address-cells": false
+        "#size-cells": false
+
+      patternProperties:
+        "^video-dac@[0-9a-f]+$": false
+
 required:
   - compatible
   - reg
@@ -118,6 +139,8 @@ examples:
         sysctrl: system-controller@0 {
             compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
             reg = <0 0x400>;
+            #address-cells = <1>;
+            #size-cells = <1>;
 
             clock-controller {
                 compatible = "amlogic,gxbb-clkc";
@@ -149,6 +172,12 @@ examples:
                 clocks = <&clk_vpu>, <&clk_vapb>;
                 clock-names = "vpu", "vapb";
             };
+
+            video-dac@2f4 {
+                compatible = "amlogic,meson-gxbb-cvbs-dac";
+                reg = <0x2f4 0x8>;
+                #phy-cells = <0>;
+            };
         };
     };
 

-- 
2.49.0

