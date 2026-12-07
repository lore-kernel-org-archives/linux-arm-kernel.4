Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EC8606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ot7goQr4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b03NDTJo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=; b=ot7goQr4nywe+9/xwA0txVOJwC
	IUOtiz2O92hbQdOEbAKfbEe3Qjs3vOjxlF2bIBeXNyX1QZeC4ox0ZRlRgcqkwXgxH/POmK7yyuL2M
	of88YbYYEAQ9znHybdAwtZwMpInuexDnndZd03CldsHLr9wzSZ8qm1PK7GE1gIAZQseSkKJi8tWJp
	hwNFAF2/RtOjt6FuY3a94PBIORSb/tmuu+A0y8Ke0MQk/1hsxSmgHBw1GGQHQvzyVPFDwDnARZN6e
	cUnZFmqAVqyg+xSV6ko6w93GVhdO9Wc4dexYFlyXYD4xHNmJTp5Qz4Op3sV8XMj5OsU/bouurULZX
	YY3vrcZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagSV-00000007VB7-08DV;
	Mon, 07 Dec 2026 21:41:19 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagSR-00000007VAF-09DN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:41:18 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1a3c08d6928so5625273c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679672; x=1797284472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=b03NDTJo6Ev9RjI09ItWkJxXlNSgW+Mo4mt9odBMDcUNCq1EDqX1JrEcwgzGhXaBSB
         wFGVEKBj6C03MkvPxedPtMg8XvRpHAe9ijCbA3njOayD/SBzpcxZW125NvhH+AafHqg2
         Hgf+PF6uniavm0pARm0iOts1hubOzXcWpm1IsVk8T3AuDD2h5Qgz0rnLPOOkHleEwRb0
         wnlY58Z4uRhsAVCPEN3YwIIOPWUcfXMDDLygH7L+kLmwpO5NN7x1ChwsDDxBY4/ujyh1
         ix5TgH8MMgr0cCk0LEnRvW0DPto9J6TLf+7LOw+qH8UIrITLxBFHZFbJMXIm/A2dPB+4
         YhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679672; x=1797284472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=ELKTwQYH+30VXuxYhCuYKJgNnuLtzJNuU509CHEtMUxcy2hP3VM6Y3z9qGBVhjXqKe
         oM1WA3tOpCs/14fsu+zS2qE7aPis4pR+5obgduKQzU8C0GHnLnsZcUeAGuxqazw+m4Bd
         jc5sGgEZVPrs3iobdQX63mkxdXHlneTtorgJHz2ESFLHXoaeCA/q/eF7QenmTePWc0lB
         xNiwaGdlle5W2Ebk3RjYmus+cJvfM7hgB9epIMur2bYU9iEhgQU5n58kWm2aW3cFiSA7
         XyBNsD76UjmzdQ08dipa7MIXEC2HyvyzqTfRwqddgeKrnx7UMygYZucBWI5wU/p86wcL
         Q8cw==
X-Forwarded-Encrypted: i=1; AL+hErEOPTIKnWBLVtFzu8mB7kCKRynohgurWhPc70n1qAo8uRMpBEMWSjok6gq+/3pTZtu9IT+48JjdMX+DKqV70nGx@lists.infradead.org
X-Gm-Message-State: APuU4Z8RUVcIrI5mFn/bRgKRXLZcfSBohmgRkYo8PqqLQ8CZZxY859dy
	eE7FcCRrWqcmRAR1sMJowNOsIpw6MSLfkwgITox++UDP8uH5z2+GyT2/
X-Gm-Gg: AZFdTZdi4Y11+vZCfk/wEWU+bqmcPvmgy+cjSTWrKfkIAhDew/XyN/HN01VIvFSKSbr
	Y6x/Ior8omfMgwxjRlZkjWjZKh0DZMj1bGRXk4ExZo5DG6/FVm9yoxJOhgcXsAaCus5Ky9I2VGg
	BiaWPH4eEZcGo3zScAPLeYiRNgQXiBxPBVhlYkoxeWRhgR5EoFwueMGWzdFox40QqJQ3MVsNIF0
	pr9V8u5GsHboU/ens9tHHXVU9VF/l18N7WVq7G87XP+KMKEy5FztwbMMThT0s6NTSvTogUljP+/
	q9NE2aWzJG5L3y+xy29vUTPePXTwFxbDE2P/SuKJYTfImejhJTsbhIrqkJa6y2ba+dxNvpWxctI
	WYMde8Uxpxg1OiLrJa0657V/An9yIgTWD1GjeWFWYtcshCqXkbPe+oGrMImmT3fUjZCU81Ec1ul
	shldFMbV45jcndcEUIzxvHNRfEo7HVUNL8kd/4XHrEm0+J3cD55EC4suVgnz4F6lhdIVKaq6tzH
	w/t1so/Fp+GzXV/TpUzafcLTDsq1EONZyqzf4xr/WUNkLQMzI5o0cLqwnuCeddXsRqSS6xj/7TI
	hQEckdqBwZZyQ65tjutXBkksUhKa91ilELbT06XgWEHKi9Bxu4rj85cBjUcQIQ==
X-Received: by 2002:a05:701b:2704:b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5d7125d62mr11916618c88.22.1796679671509;
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
Received: from shaunak ([103.174.30.139])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm34651803c88.3.2026.12.07.13.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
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
Subject: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Tue,  8 Dec 2026 03:09:50 +0530
Message-ID: <20261207213950.415419-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134115_689612_10BD15E5 
X-CRM114-Status: GOOD (  15.26  )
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

Convert the Atmel SMC binding to DT schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
Changes in v2:
- Drop the ecc-engine child from the example, its compatible is not yet
  documented in DT Schema

 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 99 +++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     | 22 -----
 2 files changed, 99 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..d9c6e9a75bd1
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,99 @@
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


