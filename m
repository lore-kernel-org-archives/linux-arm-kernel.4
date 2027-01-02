Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CBB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TefaQFLL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMjolTfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=; b=TefaQFLLFx0fZB
	uLSnUASeKSqZydD9FR5jWoocvr1lwfc6Mx6q8SbI9oW6L03dJlnZeJ16NXMslCZXoJWWuMWC0Z7ME
	F3tqu9nGq1uZT1wgD9DrIsLIziNy+KLoMa34LUbmlO0w7KoLp7+pZpynUoh9HqYQbtTAj7FJNs+Hd
	4KcKKvKzjNeE7te3+dGBW09XrPxO9QwRTn55YIcIsSmVvjycL5RszEoeDIcAtWsgm51QK8tIAEjV6
	JTwg967FPyENiqXXK/mdN3XEz3obYTRKtP4o2ZTwKKG02AW9oOmj72eyuc5A6+jPPrBcc3fLL3faw
	Oj7gGYjuGaMpzS5zE0Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnd-00000002IZc-0Xs0;
	Sat, 02 Jan 2027 09:53:21 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnZ-00000002IXj-1lcQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:18 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3381313f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883595; x=1799488395; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=UMjolTfp4OItOURK4fqIEK0gVN02cNB4fV2X/eHeyjjCM4Ckx4/xSA4axUycIhrwwT
         tgJnDKQh0yQudhlJ4YofIHBE78Rd0lVOGiDwGweiOb2ycW2KHIEXYlNsQKFktWwwS4Gb
         esmDNr73YLO4hpvaEW2Tz204gfciTiksrY3wHzUIC1wzqjjroW6F4Q6sCRzOBhpgGDHJ
         jxmwOj1Y/kcgpXucrJ6DDq9qVWSms6hsNUcK2YmW4A3Bc478z1LV2uS+0iJx1VcLCq3g
         MM7et0OtIXGZAtOl4rL9X4GAj6zUsaPmaLjVS1vtTlxp8QoYUDc4Jc9qkOnmQfTtayJ+
         2CuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883595; x=1799488395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=Bsxu/Bj9g0CIlJ6K0ebbs8s2+G4oz3fplshaqb2g83HZke5VCqqQw/5xSCej+6pWsg
         AKCuxC+NNSRCE0FLnRaFuJX7Ae4ZAwHrlkfi1x8/7z4WJ5X51pST0gbaGl7fU0iuzg4d
         /tbZIDp3aQsnjlJKykSYeoAETCt2MlckEQolFzxd5xfXy0aos2sk2i86tW3yOP+CYfr9
         QgEGU5cS2UbxA3qmBev8FTmFxd2ZxUXg51eRSPolZjkre9+EtLxlYfxReKJFZ/ZxfPTr
         gthoYF6vMIWdQBuF9bpuypEaeTGc336z2O7977OQ4nxm1oZ1kd7HjXh0ImSPG4l8vqCb
         WKhg==
X-Gm-Message-State: AB4q+uEz2Azwa517Syi7wLxrY7eKbLlqfXkDlBGXEdoKxjmVJiubxA2s
	rnOw38BxyNuCbzjUwMAMS7qlXW6t3n2UCYBioygUX5wo+Ruorv1WgriL
X-Gm-Gg: AZFdTZcoykobiMA6CmDsF2Zd3byOrbS8R141sprpV0XyJnS+kx1adfnwT8tabKUJq4F
	UHFu9x3x+8xHP1kOFm8gKYe4YrNf+7f+JuUiSX1H/3SeOrg6bx7DC8MwOJDwpIKkiPWsdKvoMxv
	YeJBGeEDKS6vKgqrAmfS7vdxHqdJSI+Nce7Mwn6uxmxvSe58cqVXWSqlTKbUFfpJwq5EgNQRpG8
	TGimHpBuLTxW7bDpPlUF3iW2XJV+Pzx8L7SYiDvNtQsRKy4hBx3g2od7Z2wKTqRLNCeCdvHbZTD
	szZ+lZ3YGpuuWyCXaIjN0xaYZVNC2vNUw9A4M6oaYwoyjJ2/WDyq1Ykv8Peh0yn+lV+PauBjFqe
	obTso063ij+lT+/GLtz3MLUY8Rn/bqZUHN/WCYJ4qzoGFs1xSfpBjaHwmpBY9HGF5UXsX+rPx+d
	wJwxzVhjE3bmUR8DV9bFxthoX5x+GVd0GaboFfdp8BOu+/+FOaxV+kedqW0EBXhyL+C3dyQW/U+
	3Bba6dIw8F0bRlj1se2/S46ShSLqC67aCrXS2se1bZ8d+xF23O2hmfRYFZE6WCFhk3GxZeSKtpQ
	+9UD3VOd4d82rzxWcLORfnzvvLAngcxBj89kDUT+5YhwOzFI5lZxkfyhBU63
X-Received: by 2002:a05:6000:4541:b0:4f1:6fe3:2066 with SMTP id ffacd0b85a97d-4f16fe3220dmr14010353f8f.22.1798883595418;
        Sat, 02 Jan 2027 01:53:15 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:14 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:27 +0300
Subject: [PATCH v3 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-1-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1+XcXnAXwPbp+/Z8yEMMep3g1y1cCRFqqj
 eOqJg1x4ceJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI6/g//QuwfcHREu/gcsGyHT/nrVZbEncW1vrA
 g4oIfbdd84/md1i7t3fa7FhWQeL7eDrO8lSXgPqe+ixLdpe1wfj2+XFM+HBYM7e8MmjQZxn+YQd
 shLBgyT7CGOnTtVrjEkD3/g2nDFgOS2VGyOgiij6QnpT5yxWQyqjhkILF02nPFfN4UuEHSK9NWA
 H8j4n46MTcgivcpOgvM54EhNk3ZSAxrXbkcFbczS11v7kF3PymIyyzXZ5HGUlj7gk86i1A/GiFS
 iJX6smw8FW9tpk28PcdDvtcUaITj+7P2XxizhNStt3HPnBGdXcrCSsXWRtKumlOuU6TjpdzgbSf
 alGzHVKh7PvOWMsYEe8Vt2iawTJhZYnDJTd4k+KNIPe1PSXrbcbI41mj59/k6NMlj67nccIAAZs
 sdXiQwI/SFz5T/Y7Ptun9UJRHxvumdyH6BWgHsN9/7d5N9t4UjQGBbt76cCD7rLGpxEwipAR/XM
 unEFkiR8tDoF3usKJLMl9J4BkwgQ8C3e/V29v/t9L1l83x2YVqsROE9+J3Dp7QWd6gn0BH5rafK
 w04cjijs3o2hSe093Dbb1oDkdzqqXmimeF9bNaPASG83NLesBqqudBWhj8wAQD2ESmEa/M42Wm1
 5H9Gk0x48cRKv0T4OnyYyX0sRzOEGty1AjdqgNT2KZBQ/U1bF/F0=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015317_502325_30D502CF 
X-CRM114-Status: GOOD (  29.36  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The best way to sum up this controller is probably "misc". ZTE probably
put everything they didn't bother to put in its own mmio area here.
Documentation in ZTE's sources is very sparse and even the blobs only
touch a handful of registers.

The controller contains power controls, resets, DMA multiplexing,
auxiliary USB phy controls, i2s controls, the proprietary DSP boot
address and many others.

For power controls I could confirm that the USB/HSIC and a GSM-related
controls work. There are 5 bits mentioned in ZTE's kernel though and
there is a second register that is used in a very similar fashion by the
LTE blob.

For the Ethernet PHY reset register there are 5 settable bits,
but only one of them produces an understood effect. I am using
reset-cells=1 because it is likely some of the other bits have an actual
meaning.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
Changes v1->v2:
- Add include/dt-bindings/power/zte,zx297520v3-socsys.h to MAINTAINERS
(Sashiko)

ZTE uses the name "SOC_SYS" in their downstream kernel. I am not
particularly thrilled by that name, but couldn't come up with a better
one yet. I am open to suggestions

I do not want to commit to exposing the GSM related bits as power
domains just yet, so no handle for them is defined in this binding. They
are inside the RST/ISO/PWR registers just like their USB counterpart,
but the PWR bit does nothing and the client driver will have to assert
and deassert the reset to wake up the hardware. This is easier to do
with a reset controller than a power domain. The ISO bit kinda works
though, so I can't just pretend they are standalone resets.

The hardware behind the GSM bits has a self-arming watchdog. After
2.5ms it puts itself into a broken state and can only be recovered by
asserting and deasserting the reset in socsys. Like almost everything on
this board it is enabled on boot, so the client driver needs to assert
and deassert the reset before touching it.

How much documentation is appropriate in the binding .yaml? I want to
document the identified registers *somewhere*, and since the yaml lives
in Documentation/ I put it there. I do understand though if the Linux
kernel doesn't want to be a backup SoC datasheet.
---
 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +++
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 4 files changed, 115 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
new file mode 100644
index 000000000000..094409c72333
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/zte/zte,zx297520v3-socsys.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC miscellaneous system controller
+
+maintainers:
+  - Stefan Dösinger <stefandoesinger@gmail.com>
+
+description: |
+  This controller contains registers controlling numerous components of the
+  zx297520v3 board. It is poorly documented by sources available from ZTE.
+  Information about it has mostly been deduced by experimental testing.
+
+  The device contains power controls for USB and at least parts of the GSM/LTE
+  stack, a reset control for the Ethernet PHY, DMA multiplexing, I2S controls
+  and additional (beyond power) USB PHY and controller flags. To round it out it
+  also contains a flag to bring up the SoC's Cortex A53 CPU in arm64 instead of
+  arm32 mode.
+
+  The "include/dt-bindings/reset/zte,zx297520v3-reset.h" header contains reset
+  defines for this device. "dt-bindings/power/zte,zx297520v3-socsys.h" contains
+  the power domain defines.
+
+  The following registers are mentioned in ZTE's kernel and U-Boot code dumps:
+  0x0:
+    Bit 23: Boot ROM and sram2 remap
+  0x20:
+    Bit 13: A USB control "USB PHY COMMONONN", but without noticeable effect
+  0x40:
+    A mailbox system to read DDR mode registers
+  0x60:
+    I2S configuration
+  0x10c, 0x110, 0x114:
+    Power domain controls: RST (Reset), ISO (Bus isolation) and POWERON. ZTE
+    names devices "RAM", "DSP", "EDCP", "USB" and "HSIC".
+  0x120:
+    DMA channel multiplexing
+  0x150:
+    Ethernet PHY reset
+
+  The following registers are used in ZTE's power management and LTE blobs:
+  0x14:
+    Likely the ZSP rproc entrypoint
+  0x180, 0x184, 0x188:
+    Likely more power domain controls for LTE hardware
+
+  The following have been deduced by testing:
+  0x20:
+    USB PHY and DWC2 controller controls:
+      Bit 0: Force PHY into USB 1 mode
+      Bit 1: Unknown
+      Bit 2: DWC2 controller endianness
+      Bit 3: DWC2 DMA endianness
+      Bits 7:4: PHY clock adjustments
+      Bits 9:8: PHY electrical configuration. Setting them both to 1 allows
+                operating in host mode.
+  0x24:
+    More USB controls of unknown nature
+  0x2c:
+    HSIC controls mirroring the USB controls in 0x20
+  0xbc:
+    A53 mode controls. Setting bit 0 enables arm64 mode, others have no observable effect
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-socsys
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  "#power-domain-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#power-domain-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/power/zte,zx297520v3-socsys.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+
+    syscon@140000 {
+        compatible = "zte,zx297520v3-socsys", "syscon";
+        reg = <0x00140000 0x400>;
+        #power-domain-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..59fa7f469530 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,12 +4062,14 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
 
 ARM/ZYNQ ARCHITECTURE
diff --git a/include/dt-bindings/power/zte,zx297520v3-socsys.h b/include/dt-bindings/power/zte,zx297520v3-socsys.h
new file mode 100644
index 000000000000..fb54e5deea2a
--- /dev/null
+++ b/include/dt-bindings/power/zte,zx297520v3-socsys.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) Stefan Dösinger
+ */
+
+#ifndef __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+#define __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+
+#define ZX297520V3_PD_USB	0
+
+#endif /* __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H */
diff --git a/include/dt-bindings/reset/zte,zx297520v3-reset.h b/include/dt-bindings/reset/zte,zx297520v3-reset.h
index b21d5901a7b9..7146e479695a 100644
--- a/include/dt-bindings/reset/zte,zx297520v3-reset.h
+++ b/include/dt-bindings/reset/zte,zx297520v3-reset.h
@@ -59,4 +59,6 @@
 #define ZX297520V3_TIMER_L11_RESET		16
 #define ZX297520V3_TDM_RESET			17
 
+#define ZX297520V3_ETH_PHY_RESET		0
+
 #endif /* __DT_BINDINGS_RESET_ZX297520V3_H */

-- 
2.56.1


