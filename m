Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232F7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kO/CrA+p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gub6msHV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=; b=kO/CrA+p74PVZJ/rAsGN0x70Uw
	RlbbNc/Hpg8FOzmahBgESCskJLCF5dmpa761MTzPNLixWb3qChPfvsnRjGv/7e0S7eb0o19yyYfys
	c7373++iGP+ncYyFIciNbmvfLapnnelqoaMVSQC/91sp4ga06l3+pAr+86A/VBRFQq5tyBZHkmz2c
	cHjPMXFB8LWYqfZsxc+Wy/aopwPvh123jmjjRXVmOvXsrkCIOj7adTbfdnfpbc7ssRLKT0X6YRMZy
	DeQ1YMf+TmDDefoTrjse4KCrgRdAvxxqMkqJZz7+Lx9KU6X4DOUSFPYoUFDfXroOE//L2DzvHnvS0
	UhETOiCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZat0-00000001X33-0tNo;
	Fri, 04 Dec 2026 21:32:12 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZasx-00000001X2j-14kL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:32:08 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so638466b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 13:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419926; x=1797024726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=Gub6msHVOa2vHTcruXk4JtihAyExOJGLtMlMN6/R3RJxEEjkrniHenhkPzGgxA4+ix
         uZOjEn/cSwFrMKOu2v5DD6TzN6aigFQQRsxkJNwA/CVAciKoLoW3FcSIGaQmWJ2+PcFe
         dKGGLw6Bapo62WWWUIrpVLEotH88sUdEyJvEV9Z/ZtjOe9j49QAPfTMYBYvHEBC0rdWx
         TrwiQ/tAzx8kvI+OKopgzowYTbxzuTd+G+NA8Mvr7lwst3UBC8sxVCnunahItqvON3SB
         bjldBB/evhMFx5XZch/gt+2NcC1V15XcuIASlE6qF8Hn430RJ9MFDV5SLQX1T50lwlXP
         yDkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419926; x=1797024726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=gsu3kPcnSS9Bl9opXJa7TRrjN2WeSXTm6NavLWRoxRJHjT3dxb8rRtbh7j2Eu19vVh
         pWGSgmtHXIaVGj1CHm+Fy/Kdnw6nPrrdnbLDMzBpPJUmC72FtbUhaNKbAV0GSxSC2nj+
         Vwgv5a58S3frsgHY13qOwNpBqrNShkkGYogivADPVrv3Puwn5LEVv1XTEMPa/GXOgbzH
         2sKA4ucHKT0EgJmoi4zQL8FqRbfTWdQ/29nyCbxywANJJ3KDVPd2g9qmpzLRULnRqF4e
         7Lq3jqtkEXPdPX1PCNl4G0LbC/350jQ3cALO8+cHA9HxXmFpsyT4k2GKypkXNtDp1cNl
         KW/A==
X-Forwarded-Encrypted: i=1; AL+hErEMkUfZCJqDDwQMkZV18E3TL4LN5/sc2Zj8Tbu2gAhZgMqMMXkLbGBqd9mgQPWWjtFqk7WTKL1O7n20NTJrTuh6@lists.infradead.org
X-Gm-Message-State: AB4q+uGX7F27GWFIcQUxChdwtoxhIbzGDnXdMWVTdzBUWpJB4vJE+MEV
	2IShsnUH6YmclOO3rWOdNdRaVwkg0PYyACT4UgAgUqP/pflKxZe/xTse
X-Gm-Gg: AZFdTZfow6oqRDfte1/CB7ev+V41ipboZxtR0Kiv3OXLAD5HNFbL4hbr7hpNSswbzlI
	HzK30XnAWqfsigAbVswphaHfdZA41Lthu4tw+l9zCE10sU47h/YTGD8U+Ci6KAhQoWCeLNoejXt
	VLZdRp8dAzBfjZaBxIy38BB8iaIN8EgXvzmqpzhTZBT5ebD2nlYu4pinI2QFA3+lmU/HdFwBOy0
	Gl+meeh9M8r2oNPGPvDkIJDuLjcQXsOdhUi5A63jtbqfYe2ZobX2UDa/lgq0JK4yO/1BVbP+QMf
	AdXXhMsm9uRo8YunIb7gHvK6eDABcZvwZuk/6c8E8goRvh0U5dSWNF06HVAXfcs0dGE4wXclfg1
	gzP05uBgH4d3Ghro1SPYnDyvP1HqB99qZaCNxPppxlwpySzgQpGzYYdR8fWF7mnLXUn8meJtkIJ
	Eo5sOy3MY9J5Po+9T7B8CX60MTPWtNZsHPFlVD9D1mw+m1gq+UlQt/jiPcLEO713gSYpUV/rDhA
	lJh25LJ9tA0B0hSd8g1Pqo2IqWkgG8TcUhLszXDe4KzJYyXr0xau9g8GCdqKzA5cV9GXMuy+D1C
	i9mve40IbqFF70NZHhpZCIb1IZ0HoqG1IBpMTkJjeBmaJ7sUxdfDKUklSZA462reDmoxqFUiinH
	Ui4sN2w==
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b5e06241afmr2842005a91.10.1796419925773;
        Fri, 04 Dec 2026 13:32:05 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm5588927a91.11.2026.12.04.13.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:32:04 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Sat,  5 Dec 2026 03:01:15 +0530
Message-ID: <20261204213115.366227-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133207_299830_0FAAFB47 
X-CRM114-Status: GOOD (  14.63  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the Atmel SMC binding to DT Schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
 2 files changed, 105 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..1c439b7081e0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,105 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/atmel,at91sam9260-smc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip AT91 Static Memory Controller (SMC)
+
+maintainers:
+  - Nicolas Ferre <nicolas.ferre@microchip.com>
+
+description:
+  The SMC registers are used to configure Atmel EBI (External Bus Interface)
+  to interface with standard memory devices (NAND, NOR, SRAM or specialized
+  devices like FPGAs).
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - microchip,sam9x60-smc
+              - microchip,sam9x7-smc
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - atmel,sama5d2-smc
+              - atmel,sama5d3-smc
+          - const: syscon
+          - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  ranges: true
+
+patternProperties:
+  "^ecc-engine@[0-9a-f]+$":
+    type: object
+    description: PMECC engine (still a .txt binding, mtd/atmel-nand.txt)
+    additionalProperties: true
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: atmel,at91sam9260-smc
+    then:
+      properties:
+        interrupts: false
+        clocks: false
+        "#address-cells": false
+        "#size-cells": false
+        ranges: false
+      patternProperties:
+        "^ecc-engine@[0-9a-f]+$": false
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/clock/at91.h>
+
+    smc@ffffc000 {
+        compatible = "atmel,sama5d3-smc", "syscon", "simple-mfd";
+        reg = <0xffffc000 0x1000>;
+        interrupts = <5 IRQ_TYPE_LEVEL_HIGH 6>;
+        clocks = <&pmc PMC_TYPE_PERIPHERAL 5>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ecc-engine@ffffc070 {
+            compatible = "atmel,at91sam9g45-pmecc";
+            reg = <0xffffc070 0x490>,
+                  <0xffffc500 0x100>;
+        };
+    };
+  - |
+    smc@ffffec00 {
+        compatible = "atmel,at91sam9260-smc", "syscon";
+        reg = <0xffffec00 0x200>;
+    };
diff --git a/Documentation/devicetree/bindings/mfd/atmel-smc.txt b/Documentation/devicetree/bindings/mfd/atmel-smc.txt
deleted file mode 100644
index fd62add38a79..000000000000
--- a/Documentation/devicetree/bindings/mfd/atmel-smc.txt
+++ /dev/null
@@ -1,22 +0,0 @@
-* Device tree bindings for Atmel SMC (Static Memory Controller)
-
-The SMC registers are used to configure Atmel EBI (External Bus Interface)
-to interface with standard memory devices (NAND, NOR, SRAM or specialized
-devices like FPGAs).
-
-Required properties:
-- compatible:		Should be one of the following
-			"atmel,at91sam9260-smc", "syscon"
-			"atmel,sama5d3-smc", "syscon"
-			"atmel,sama5d2-smc", "syscon"
-			"microchip,sam9x60-smc", "syscon"
-			"microchip,sam9x7-smc", "atmel,at91sam9260-smc", "syscon"
-- reg:			Contains offset/length value of the SMC memory
-			region.
-
-Example:
-
-smc: smc@ffffc000 {
-	compatible = "atmel,sama5d3-smc", "syscon";
-	reg = <0xffffc000 0x1000>;
-};
-- 
2.53.0


