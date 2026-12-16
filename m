Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F46606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1rSoVzNk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTxVYLpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BOO4Z9MoOClJkfL/7HaLuAlQVeub1NmRjDSr3lMyVJw=; b=1rSoVzNkeWVJJYF+nCGlZdzNcv
	PJ1ys5DpvJIA/CozjbJV926dd85fSSpRd8sUVFcm80Fo2A97KfPMj+cm29TyvmR9zuoMooYtczyzr
	dVaRfJbpAxC4KPWbhJJMf6DRdOhBslOaEwe1NO625mwGQuC19kCT36o+Zq+ttR9fuuEDs757le2sO
	Qtq1MxWZ2V45Rq7MjS1ChdRl9gPpsa+Pi0/jza/UMln0JcwpSxzznMV0JNTYzcGFbZuj6pnoqTSwf
	kZ5/WVcSh1XZQtdOPvhUjozOHeqw+kpil73oHkXimkdzwfuU0ScoAmo3++bj+eDEJhV13ACEIxbEj
	ZdH+6svg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvDS-0000000F0hM-2264;
	Wed, 16 Dec 2026 20:03:10 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvDO-0000000F0gl-2S1y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:03:08 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3857752eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451386; x=1798056186; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BOO4Z9MoOClJkfL/7HaLuAlQVeub1NmRjDSr3lMyVJw=;
        b=sTxVYLpJw5Lldq0kFGfigF7h97YHMi1trNepphlCNKF2QRAlDNkAc7zaIubXPQgZHM
         xFAIhkVImRWdhvqub7Bzu08LdEPVe7czuDyAz7uYB99MPf5SP2A/f1Zt0TEvGdKTS+KI
         ExmOdMwKwHdMn83+ZAJNkiQcIySQc8dXkaJI/VwAjVMgmL1KLxuYE3lU06anYa52gX/k
         zLzrBzEj0FkIHe/BEJ9H0dXAkQun+vAidti+quzeYgvaj46AxLK5Cw9t/oRkjms2FQAb
         KOp+iUnWkmoMUvLFNPPYtd0jJ0z+NWkcpzMbMiqMNC++CpAIuKUG7A2xkdkNEibVXALJ
         T0EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451386; x=1798056186;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BOO4Z9MoOClJkfL/7HaLuAlQVeub1NmRjDSr3lMyVJw=;
        b=h5AddQ5phUtY4lP0aNMxHz6itVGusSoZeN0q1Qoa+PvzL9ZLlqyS0PLCsw3x/7/b5q
         M+QfZVQOqvHtUfqI1Qsb6S/jukGiozPOffDhWEQTzRzNx3C9uJTiWqakoUggUN8UNSp/
         jDEYql5o+nRPPaPJddRON/5R7tq77Azyf7KNAjkbpFyscCnDfKlIFYTFYfwEdr6VWifc
         weYFY6oHNK2uxlsuBGe9LZLxLw+R6z4veC++2zkxgZq1ceT5YDI2pcutZ/l4zhioYsCa
         D/qxlZ6mE0WnY9D8d66h5H8v15quIwolThWNSRiZOF9T1hM+civnY8StzI1kgTIoU+pM
         MFUg==
X-Forwarded-Encrypted: i=1; AL+hErGe+ZX1pNT59OsW4D3NEGF0Qr8yIYnSDg6ATSHtUrYgIFA/4RGcqJRgbVJjxaA/QzLI+w3OVgquZJQck7KbOMGh@lists.infradead.org
X-Gm-Message-State: AB4q+uEOSTuOXRCtlAVqBAH6E20VzNktgDb4EeQ+cjBW+OshYUYP1qFn
	a7oQGCIIU8EXLvnkXsJWBZAYMugqe6rKjUFhdfBrMd6Bd/+Qp1i78YNL
X-Gm-Gg: AZFdTZdFJjXrZFHxGn9XvRrWVWfnWGgIqlmjdeWrcLK1pnEUK+Kr167D9nK26lsIR/Q
	dKOzKLcj3fBQ4ktG9EK1TqyTJecZ9uWFETKTpUBq3od1k/1IGoibvWpgo24wHhPDF9buNy96Oll
	w3McRlzYwEsjxWnuESLTso9DRbYvqS5zyXSHW3Vsh/NEZSOgcovnrY/DYulN3tbKlW+Y2rKRZbo
	rewFQcfd9VXh0Pgzu29YXbEasu7bOrhy4RQBvNFl7zdYelOPm+U8ENA0fftMTrfU2+rZgTHbQp1
	pcemnAhBXOe6Fkj/b9nd+5G3TIh/YiZkasjcDkKeYfqjt9C3QPTbAu75BZGVAIDyGseH2gyoFwy
	ePmqAtE2+Wy/Q2pdIz8StRPSy4hXpse7oxnrJMSpRRiPVJU2gkFmLCe4zafgcXHO0/mQnCHEyxg
	fb5U5tW26BHTat78KMzN43NovEtsVpwph0Q65HZ6ptt6XBqE2PaSSUfExymQ9/szlF2Ei//VSEY
	obmixpGchdWUAnYjYMvA8sOR9Yn9wYt0PYP61GeesEapZE5q3V/wa1kxW5qs1YKAEXBS5QuHgrk
	LzHHHnThhsPMgIggaEHMSqVfYxw9+8XsW+MXnt5rmyzN55ooeT2Kdld3dEwj1CG92ueDxngC1UJ
	v0MP6uu4=
X-Received: by 2002:a05:693c:2d8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a574518acmr4060333eec.2.1797451385374;
        Wed, 16 Dec 2026 12:03:05 -0800 (PST)
Received: from strix.localnet ([197.250.59.173])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm13759603eec.28.2026.12.16.12.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:03:04 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: Navid Ghahremani <ghahramani.navid@gmail.com>,
 linux-arm-kernel@lists.infradead.org
Subject: Re: zx279128s pinmux questions
Date: Wed, 16 Dec 2026 23:02:08 +0300
Message-ID: <t3-pikmoRouYvbxuO07nTw@gmail.com>
In-Reply-To: <20261121101615.3726892-1-isasmendi.agus@gmail.com>
References: <fWpK6nqqTOKOq96a3X8SYQ@gmail.com>
 <20261121092601.1543468-1-isasmendi.agus@gmail.com>
 <20261121101615.3726892-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartFCwwHz4SRhONU6O2UWR3tA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-Spam-Note: CRM114 run bypassed due to message size (103152 bytes)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPartFCwwHz4SRhONU6O2UWR3tA
Content-Type: multipart/mixed; boundary="nextPartCQBaAPgxTPeuuqP77agAQQ";
 protected-headers="v1"
Content-Transfer-Encoding: 7Bit
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Subject: Re: zx279128s pinmux questions
Date: Wed, 16 Dec 2026 23:02:08 +0300
Message-ID: <t3-pikmoRouYvbxuO07nTw@gmail.com>
In-Reply-To: <20261121101615.3726892-1-isasmendi.agus@gmail.com>
MIME-Version: 1.0

This is a multi-part message in MIME format.

--nextPartCQBaAPgxTPeuuqP77agAQQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Agustin, Navid,

I am attaching the current pinctrl patches. It isn't ready for formal 
submission yet, but I hope the structure is clear enough to give you some 
idea.

My question to you is if you think the driver structure is suitable for the 
zx279128s hardware. The idea is to keep shared parts - include/dt-bindings/
pinctrl/zte,zx-pinctrl.h and drivers/pinctrl/zte/pinctrl-zx.c - and plug in 
hardware specific knowledge in files similar to drivers/pinctrl/zte/pinctrl-
zx297520v3.c and arch/arm/boot/dts/zte/zx297520v3-pinfunc.h.

The former file contains the register description - which bits in which 
register configure which pin. E.g. pin 116 is configured in AON+0xc, bits 22 
and 23.

The latter describes which mux setting selects which function, e.g. setting 0 
selects the SIM reset function of the SIM controller, while value 1 selects 
GPIO.

The ZTE_ZX_PIN() macro allows for 3 muxes - a maximum of 10, 3 and 3 bits for 
each. Not all of them need to be used by your board. It sounds like you only 
have one mux.

Your board likely needs different pinconf (pull up/down, input enable, ...) 
handling. We'll have to think about an abstraction to describe the board 
differences here.

Please let me know if you see anything that needs to be adjusted for zx27.

Cheers,
Stefan

Am Samstag, 21. November 2026, 13:16:15 Ostafrikanische Zeit schrieb Agustin 
Santiago Isasmendi:
> Hi Stefan,
> 
> A follow-up to my earlier mail, with the details behind it.  No mux
> field on the ZX279128S controls more than one pin: each pin has its
> own field, so nothing is linked together and a pinmux = <pin function>
> binding works for us too.  The fields are just not in pin order, so the
> driver needs a table of where each pin's field is.  This is what we
> have so far.
> 
> Pin numbers are GPIO numbers; the functions come from the manual's pad
> table, listed by mux value (0/1/2/3).  For 1-bit fields, 0 = function
> and 1 = GPIO.  The last column says where each position comes from:
> "hw" = flipped on my board and seen on the GPIO input, "code" = written
> by the stock U-Boot or kernel for that pin, "inf" = inferred from the
> manual and the board tables, not tested.
> 
> Mux, 0x94200000:
> 
>   reg   bits       pins       functions                         src
>   0x00  2k+1:2k    GPIO0-10   e.g. GPIO2 = JTAG_TDO/SIM_VCCEN/   hw: 1-3,8,9
> (k=0..10)  UART1_TXD/GPIO2                    code: 5 inf: rest 0x00  22,
> 23     GPIO36,37  UART0 RXD, TXD                     hw 0x00  24..27    
> GPIO38-41  I2C0 SCL/SDA, I2C1 SCL/SDA         hw 0x04  1:0        GPIO11   
>  SSP0_FS0                           inf 0x04  3:2        GPIO12    
> SSP0_FS1                           hw 0x04  5:4        GPIO14     SSP0_FS3 
>                          hw 0x04  7:6        GPIO15     SSP0_RXD           
>                code 0x04  9:8        GPIO16     SSP0_TXD                   
>        hw 0x04  11:10..    GPIO17-21  SSP0_SCLK, PCM CLK/FS/TXD/RXD     
> inf 19:18
>   0x04  21:20      GPIO13     SSP0_FS2                           hw
>   0x04  23:22      GPIO42     RGMII TXCLK                        inf
>   0x08  2k+1:2k    GPIO22-35  NAND ADQ0-7 and control pads;      code
>         (k=0..13)             1 on the control pads = SPI-NAND
>   0x0c  0          GPIO53     PCIE0_nCLKREQ                      hw
>   0x0c  1          GPIO54     PCIE1_RSTB                         code
>   0x0c  2          GPIO55     PCIE1_nCLKREQ                      hw
>   0x0c  3..6       GPIO56-59  GEPHY LED0-3                       hw
>   0x0c  7..11      GPIO43-47  RGMII TXCTL, TXD0-3                inf
>   0x0c  12, 13     GPIO50,51  TX/RX_PWRDOWN                      hw
>   0x0c  14         GPIO52     PCIE0_RSTB                         code
>   0x0c  15, 16     GPIO48,49  TX_SD, RX_LOS                      hw
>   0x0c  18         GPIO60     SDMMC_DATA0                        hw
>   0x0c  19, 20     GPIO61,62  MDC0, MDIO0                        code
>   0x0c  21         GPIO63     STRAP_NAND_PAGE_SIZE0              hw
> 
> Unknown: 0x00 bits 31:28, 0x04 bits 27:24, 0x08 bits 31:28, 0x0c
> bit 17.
> 
> 0x30..0x38, one bit per pin: bit n of 0x30 is GPIO n (hw for 1, 2, 3,
> 8, 9, 12-14, 28, 29); in 0x34 the order is mostly GPIO 32+n but shifts
> by one from bit 18.  Clearing a bit makes the pin read 0.
> 
> 0x50..0xa4, 6-bit pad config, five fields per word.  Three are tested
> (0x54 field 0 = GPIO6, 0x60 fields 0 and 2 = GPIO18 and GPIO21).  The
> rest seem to follow the manual's pad order (JTAG at 0x50, UART0 at
> 0x74, I2C at 0x78, PCIe at 0x94/0x98, ...), which puts the pull-ups on
> UART0_RXD, the I2C pads, the PCIe nCLKREQ pins and JTAG.  Bits 1:0 are
> the pull (01 up, 10 down); bits 5:2 are unknown.
> 
> Agustin


--nextPartCQBaAPgxTPeuuqP77agAQQ
Content-Disposition: attachment;
 filename="0002-dt-bindings-pinctrl-zte-Document-zx297520v3-pdmux-co.patch"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/x-patch; charset="utf-8";
 name="0002-dt-bindings-pinctrl-zte-Document-zx297520v3-pdmux-co.patch"

=46rom f0aa19ed9da2da934ed7944f169b7f0e6a93df54 Mon Sep 17 00:00:00 2001
=46rom: =3D?UTF-8?q?Stefan=3D20D=3DC3=3DB6singer?=3D <stefandoesinger@gmail=
=2Ecom>
Date: Sun, 13 Dec 2026 22:55:07 +0300
Subject: [PATCH 2/4] dt-bindings: pinctrl: zte: Document zx297520v3 pdmux
 controller
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit

This controller sits downstream of the zx297520v3-pinctrl controller and
a PINs setting only matters when the top mux of the pin is set to 1.

There are no other settings on this controller beyond the mux.
=2D--
 .../pinctrl/zte,zx297520v3-pdmux.yaml         | 98 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/zte,zx297520v=
3-pdmux.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pdmux=
=2Eyaml b/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pdmux.ya=
ml
new file mode 100644
index 000000000000..84ffca56b1ff
=2D-- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pdmux.yaml
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/zte,zx297520v3-pdmux.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC auxiliary pin multiplexing
+
+maintainers:
+  - Stefan D=C3=B6singer <stefandoesinger@gmail.com>
+
+description: |
+  This controller is a secondary pin multiplexing controller on the ZTE
+  zx297520v3 SoC. For a description of the entire pin control system pleas=
e see
+  'Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinctrl.yaml'.=
 It
+  describes how the controllers interact.
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-pdmux
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Device work clock from matrixcrm
+      - description: Register access clock from matrixcrm
+
+  clock-names:
+    items:
+      - const: wclk
+      - const: pclk
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+
+patternProperties:
+  "-pins$":
+    type: object
+    additionalProperties: false
+
+    patternProperties:
+      "pins$":
+        type: object
+        description:
+          A pinctrl node should contain at least one subnode representing =
the
+          pinctrl groups available on the machine. Each subnode will list =
the
+          pins it needs and the multiplexer settings.
+
+        properties:
+          pinmux:
+            description:
+              Integer array, represents gpio pin number and mux setting.
+              Helper macros for documented pin functions for each pin are
+              defined in 'arch/arm/boot/dts/zte/zx297520v3-pinfunc.h'.
+
+        $ref: pinmux-node.yaml#
+
+        required:
+          - pinmux
+
+        additionalProperties: false
+
+allOf:
+  - $ref: pinctrl.yaml#
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/zte,zx297520v3-clk.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+    #include <dt-bindings/pinctrl/zte,zx-pinctrl.h>
+
+    pdpin: pinctrl@1303000 {
+      compatible =3D "zte,zx297520v3-pdmux";
+      reg =3D <0x01303000 0x1000>;
+      clocks =3D <&matrixcrm ZX297520V3_PDCFG_WCLK>,
+               <&matrixcrm ZX297520V3_PDCFG_PCLK>;
+      clock-names =3D "wclk", "pclk";
+      resets =3D <&matrixcrm ZX297520V3_PDCFG_RESET>;
+
+      uart2-pd-pins {
+        uart2-rxtx-pins {
+          pinmux =3D <ZTE_ZX_PIN(33, 2, 1, 0)>, /* ZX297520V3_PIN_033_UART=
2_RXD */
+                   <ZTE_ZX_PIN(34, 2, 1, 0)>; /* ZX297520V3_PIN_034_UART2_=
TXD */
+        };
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 3c056f22db59..cbe4b77bbb46 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,6 +4062,7 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pdmux.yaml
 F:	Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinctrl.yaml
 F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
=2D-=20
2.56.1


--nextPartCQBaAPgxTPeuuqP77agAQQ
Content-Disposition: attachment;
 filename="0001-dt-bindings-pinctrl-zte-Document-zx297520v3-pinctrl-.patch"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/x-patch; charset="utf-8";
 name="0001-dt-bindings-pinctrl-zte-Document-zx297520v3-pinctrl-.patch"

=46rom 1600cad65f94a6700e053ceac7019a00a780b80a Mon Sep 17 00:00:00 2001
=46rom: =3D?UTF-8?q?Stefan=3D20D=3DC3=3DB6singer?=3D <stefandoesinger@gmail=
=2Ecom>
Date: Sun, 13 Dec 2026 22:45:24 +0300
Subject: [PATCH 1/4] dt-bindings: pinctrl: zte: Document zx297520v3 pinctrl
 controller
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit

This device is the primary pin controller of the ZTE zx297520v3 SoC. It
contains the pinconf registers and two muxes. A third mux is on a
different device that will receive its own binding.

This binding file provides an overview of the entire pinctrl system of
this SoC. The interface between the DT and the driver is kept simple -
an integer gives the 3 mux settings for a particular pin and the pinconf
attributes are standard bias, output strength and input attributes.
=2D--
 .../pinctrl/zte,zx297520v3-pinctrl.yaml       | 206 ++++++++++++++++++
 MAINTAINERS                                   |   2 +
 include/dt-bindings/pinctrl/zte,zx-pinctrl.h  |  28 +++
 3 files changed, 236 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/zte,zx297520v=
3-pinctrl.yaml
 create mode 100644 include/dt-bindings/pinctrl/zte,zx-pinctrl.h

diff --git a/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinct=
rl.yaml b/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinctrl.=
yaml
new file mode 100644
index 000000000000..86fdc4adf426
=2D-- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinctrl.yaml
@@ -0,0 +1,206 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/zte,zx297520v3-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC Pin Control
+
+maintainers:
+  - Stefan D=C3=B6singer <stefandoesinger@gmail.com>
+
+description: |
+  The ZTE zx297520v3 SoC has two controllers for pin function selection and
+  electrical configuration. Pinctrl is the main one and controls electrical
+  configuration and first level configuration of all pins. A separate devi=
ce,
+  pdmux, sits downstream of pinctrl.
+
+  The following overview describes the full pin control system and the
+  interaction between both controllers for easier reading. See
+  'Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pdmux.yaml' fo=
r the
+  binding details of the other controller.
+
+  A fully muxed pin looks like this. AON and TOP are controlled in the pin=
ctrl
+  device described in this binding, PD is controlled through zx297520v3-pd=
mux:
+
+      /-------------------------------------------------------------\
+      |                                                             |
+   <--|----------GPIO IN----------------------\                     |
+      |                                       |                     |
+      |       /-----------\                   |                     |
+      |       |  AON MUX  |                   |                     |
+   >--|-------|  GPIO out |                   |                     |
+   >--|-------|  func a1  |----------\        |                     |
+   >--|-------|  func a2  |          |        |                     |
+      |       \-----------/          |        |                     |
+      |                         /---------\   |                     |
+      |                         |    0    |   |  /------------\     |
+      |                         | TOP MUX |---*--| OUTPUT DRV |-*---|---> =
PIN
+      |                         |    1    |      | INPUT BUF  | |   |
+      |       /----------\      \---------/      \------------/ |   |
+      |       |  PD MUX  |           |                          |   |
+   >--|-------|  func p0 |           |                          |   |
+   >--|-------|  func p1 |-----------/                          |   |
+   >--|-------|  func p2 |                               /--------\ |
+      |       \----------/                               |  BIAS  | |
+      |                                                  \--------/ |
+      \-------------------------------------------------------------/
+
+  The pinmux system has two levels: The top mux selects between the device
+  selected in AON and PD, and AON and PD in turn select between two or more
+  devices. Not all pins have all 3 controls. Some have only AON, some have=
 only
+  the TOP mux with GPIO on one side and one hardwired device on the other.=
 Some
+  pins are GPIO-only and cannot select an alternate function at all.
+
+  The GPIO controller can always read the line, regardless of the selected=
 mux
+  settings. Selecting a function different from GPIO merely disconnects th=
e GPIO
+  output.
+
+  In addition to function selection, the pinctrl controller also configure=
s the
+  electrical properties. For most pins this is bias enable and if the bias=
 is a
+  pull-up or pull-down - indicated by the Bias block in the diagram. A few=
 pins
+  can additionally select drive strength and slew rate (Output Drv), Schmi=
tt
+  trigger and disable input (Input Buf).
+
+  All pin muxes can be controlled individually. There are no groups of pin=
s that
+  are tied together. There are however some pins that have a shared electr=
ical
+  configuration. This affects SIM card CLK and RST and RMII pins.
+
+  Some functions can be connected to more than one pin, e.g. UARTs. For ou=
tput
+  functions this simply means that the output is driven to both pins. For =
input
+  functions the input is routed to the lowest selected pin only. E.g. sele=
cting
+  pin 29 UART0_RXD and pin 30 UART0_RXD means that the UART will listen on=
ly to
+  pin 29. The lower pin number wins. This means that in some situations pi=
ns
+  need to be configured out of the way - e.g. on some boards the ZTE boot =
chain
+  selects UART1_RXD for pins 32 and 33. If the external UART1 RXD pin is p=
in 33,
+  the DTS needs to select a different function for pin 32.
+
+  Note that this dual input arbitration happens on the AON/PD muxes regard=
less
+  of the top selection. Selecting UART0_RXD on both pin 29 and 30 in AON a=
nd
+  setting pin29's top mux to 1 means neither pin is connected to UART0_RXD=
=2E Pin
+  29 is connected to PD, while pin 30 loses against pin 29 on AON.
+
+  The file 'include/dt-bindings/pinctrl/zte,zx-pinctrl.h' contains the mac=
ro to
+  define pinmux settings. The file 'arch/arm/boot/dts/zte/zx297520v3-pinfu=
nc.h'
+  contains predefined convenience macros for selecting documented function=
s for
+  each pin. These macros also make sure to configure AON and PD to unique
+  functions when the TOP mux does not select them.
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-pinctrl
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Device work clock from topcrm
+      - description: Register access clock from topcrm
+
+  clock-names:
+    items:
+      - const: wclk
+      - const: pclk
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+
+patternProperties:
+  "-pins$":
+    type: object
+    additionalProperties: false
+
+    patternProperties:
+      "pins$":
+        type: object
+        description:
+          A pinctrl node should contain at least one subnode representing =
the
+          pinctrl groups available on the machine. Each subnode will list =
the
+          pins it needs, and how they should be configured, with regard to=
 muxer
+          configuration, pullups, drive strength, input enable/disable and=
 input
+          schmitt.
+
+        allOf:
+          - $ref: pincfg-node.yaml#
+          - $ref: pinmux-node.yaml#
+
+        properties:
+          pinmux:
+            description:
+              Integer array, represents gpio pin number and mux setting.
+              Helper macros for documented pin functions for each pin are
+              defined in 'arch/arm/boot/dts/zte/zx297520v3-pinfunc.h'.
+
+          bias-disable: true
+
+          bias-pull-up: true
+
+          bias-pull-down: true
+
+          drive-strength:
+            minimum: 0
+            maximum: 7
+            description:
+              The strength of the output driver. The value is the raw regi=
ster
+              value. How it translates to a specific current depends on th=
e pin
+              and selected voltage in the regulator that feeds the particu=
lar
+              subsystem. The current increases approximately linearly with=
 the
+              value.
+
+              Some pins (e.g. SD1) have all 3 bits, others (e.g. SIM card)=
 only
+              bits 1 and 2.
+
+          input-enable: true
+
+          input-disable: true
+
+          input-schmitt-enable: true
+
+          input-schmitt-disable: true
+
+        required:
+          - pinmux
+
+        additionalProperties: false
+
+allOf:
+  - $ref: pinctrl.yaml#
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/zte,zx297520v3-clk.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+    #include <dt-bindings/pinctrl/zte,zx-pinctrl.h>
+
+    pinctrl@13c000 {
+      compatible =3D "zte,zx297520v3-pinctrl";
+      reg =3D <0x0013c000 0x1000>;
+      clocks =3D <&topcrm ZX297520V3_PMM_WCLK>, <&topcrm ZX297520V3_PMM_PC=
LK>;
+      clock-names =3D "wclk", "pclk";
+      resets =3D <&topcrm ZX297520V3_PMM_RESET>;
+
+      sim-pins {
+        sim-clk-reset-pins {
+          pinmux =3D <ZTE_ZX_PIN(116, 0, 0, 0)>, /*ZX297520V3_PIN_116_SIM0=
_RST*/
+                   <ZTE_ZX_PIN(117, 0, 0, 0)>; /*ZX297520V3_PIN_117_SIM0_C=
LK*/
+          bias-disable;
+          drive-strength =3D <1>;
+        };
+        sim-data-pins {
+          pinmux =3D <ZTE_ZX_PIN(118, 0, 0, 0)>; /*ZX297520V3_PIN_118_SIM0=
_DATA*/
+          bias-pull-up;
+          input-enable;
+        };
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 5f9bd0a16f4e..3c056f22db59 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,6 +4062,7 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/pinctrl/zte,zx297520v3-pinctrl.yaml
 F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
@@ -4071,6 +4072,7 @@ F:	drivers/phy/phy-zx29-usb.c
 F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/pinctrl/zte,zx-pinctrl.h
 F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
=20
diff --git a/include/dt-bindings/pinctrl/zte,zx-pinctrl.h b/include/dt-bind=
ings/pinctrl/zte,zx-pinctrl.h
new file mode 100644
index 000000000000..6d339d1ec166
=2D-- /dev/null
+++ b/include/dt-bindings/pinctrl/zte,zx-pinctrl.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Stefan D=C3=B6singer
+ * Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_PINCTRL_ZTE_ZX_PINCTRL_H__
+#define __DT_BINDINGS_PINCTRL_ZTE_ZX_PINCTRL_H__
+
+#define ZTE_ZX_PIN_NUM_SHIFT	16
+#define ZTE_ZX_PIN_NUM_MASK	0xffff
+
+#define ZTE_ZX_PIN_PD_SHIFT	6
+#define ZTE_ZX_PIN_PD_MASK	0x3ff
+
+#define ZTE_ZX_PIN_TOP_SHIFT	3
+#define ZTE_ZX_PIN_TOP_MASK	0x7
+
+#define ZTE_ZX_PIN_AON_SHIFT	0
+#define ZTE_ZX_PIN_AON_MASK	0x7
+
+#define ZTE_ZX_PIN(_pin, _pd, _top, _aon) \
+	((((_pin) & ZTE_ZX_PIN_NUM_MASK) << ZTE_ZX_PIN_NUM_SHIFT) | \
+	 (((_pd)  & ZTE_ZX_PIN_PD_MASK)  << ZTE_ZX_PIN_PD_SHIFT)  | \
+	 (((_top) & ZTE_ZX_PIN_TOP_MASK) << ZTE_ZX_PIN_TOP_SHIFT) | \
+	 (((_aon) & ZTE_ZX_PIN_AON_MASK) << ZTE_ZX_PIN_AON_SHIFT))
+
+#endif /* __DT_BINDINGS_PINCTRL_ZTE_ZX_PINCTRL_H__ */
=2D-=20
2.56.1


--nextPartCQBaAPgxTPeuuqP77agAQQ
Content-Disposition: attachment;
 filename="0004-ARM-dts-zte-declare-pin-controller-nodes.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="utf-8";
 name="0004-ARM-dts-zte-declare-pin-controller-nodes.patch"

From be407f20efe966ba6189d76ffb1df8ed56ecaeee Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Mon, 14 Dec 2026 00:56:51 +0300
Subject: [PATCH 4/4] ARM: dts: zte: declare pin controller nodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch declares both pin controller devices in the zx297520v3 DTSI
file and uses them to set up the UART on the DWR932M board.

At this point there is no practical change, as the board's boot loader
sets up pinctrl appropriately - but getting pinctrl in place is a
prerequisite for other peripherals.
---
 .../boot/dts/zte/zx297520v3-dlink-dwr932m.dts | 22 +++++++++++++++++++
 arch/arm/boot/dts/zte/zx297520v3.dtsi         | 19 ++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
index 1700f46aba86..1d9b269ae190 100644
--- a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
+++ b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include "zx297520v3.dtsi"
+#include "zx297520v3-pinfunc.h"
 
 / {
 	model = "D-Link DWR-932M";
@@ -17,6 +18,27 @@ memory@20000000 {
 	};
 };
 
+&toppin {
+	uart1_top_pins: uart1-top-pins {
+		uart1-top-rxtx-pins {
+			pinmux = <ZX297520V3_PIN_033_UART1_RXD>,
+				 <ZX297520V3_PIN_034_UART1_TXD>;
+			bias-pull-up;
+		};
+	};
+};
+
+&pdpin {
+	uart1_pd_pins: uart1-pd-pins {
+		uart1-pd-rxtx-pins {
+			pinmux = <ZX297520V3_PIN_033_UART1_RXD>,
+				 <ZX297520V3_PIN_034_UART1_TXD>;
+		};
+	};
+};
+
 &uart1 {
+	pinctrl-0 = <&uart1_top_pins>, <&uart1_pd_pins>;
+
 	status = "okay";
 };
diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 56d6b46a8ed1..43096ddbff52 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -6,6 +6,7 @@
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/pinctrl/zte,zx-pinctrl.h>
 #include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
@@ -113,6 +114,15 @@ reboot {
 			};
 		};
 
+		toppin: pinctrl@13c000 {
+			compatible = "zte,zx297520v3-pinctrl";
+			reg = <0x0013c000 0x1000>;
+			clocks = <&topcrm ZX297520V3_PMM_WCLK>,
+				 <&topcrm ZX297520V3_PMM_PCLK>;
+			clock-names = "wclk", "pclk";
+			resets = <&topcrm ZX297520V3_PMM_RESET>;
+		};
+
 		socsys: syscon@140000 {
 			compatible = "zte,zx297520v3-socsys", "syscon";
 			reg = <0x00140000 0x400>;
@@ -120,6 +130,15 @@ socsys: syscon@140000 {
 			#reset-cells = <1>;
 		};
 
+		pdpin: pinctrl@1303000 {
+			compatible = "zte,zx297520v3-pdmux";
+			reg = <0x01303000 0x1000>;
+			clocks = <&matrixcrm ZX297520V3_PDCFG_WCLK>,
+				 <&matrixcrm ZX297520V3_PDCFG_PCLK>;
+			clock-names = "wclk", "pclk";
+			resets = <&matrixcrm ZX297520V3_PDCFG_RESET>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
-- 
2.56.1


--nextPartCQBaAPgxTPeuuqP77agAQQ
Content-Disposition: attachment;
 filename="0003-pinctrl-zte-Add-a-zx297520v3-pinctrl-driver.patch"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/x-patch; charset="utf-8";
 name="0003-pinctrl-zte-Add-a-zx297520v3-pinctrl-driver.patch"

=46rom fc462379f56206cf85a2b40c6b56f1077f1583ab Mon Sep 17 00:00:00 2001
=46rom: =3D?UTF-8?q?Stefan=3D20D=3DC3=3DB6singer?=3D <stefandoesinger@gmail=
=2Ecom>
Date: Sun, 13 Dec 2026 23:39:40 +0300
Subject: [PATCH 3/4] pinctrl: zte: Add a zx297520v3 pinctrl driver
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit

This driver is split in two parts: A (hopefully) generic pinmux and
pinconf part and a device specific pin to register map. The pinmux code
should work for zx279128s and zx296718 as well, in case support is added
in the future.

I am less sure about the pinconf part. Other ZTE zx SoCs may require
different bitmasks for the properties or independent logic. The
pinctrl_desc structure is in the SoC specific file to allow SoCs to
provide their own pinctrl/pinmux/pinconf ops structures if need be.
=2D--
 MAINTAINERS                                |   1 +
 arch/arm/boot/dts/zte/zx297520v3-pinfunc.h | 582 +++++++++++++++++++++
 drivers/pinctrl/Kconfig                    |   1 +
 drivers/pinctrl/Makefile                   |   1 +
 drivers/pinctrl/zte/Kconfig                |  20 +
 drivers/pinctrl/zte/Makefile               |   5 +
 drivers/pinctrl/zte/pinctrl-zx.c           | 544 +++++++++++++++++++
 drivers/pinctrl/zte/pinctrl-zx.h           |  68 +++
 drivers/pinctrl/zte/pinctrl-zx297520.c     | 249 +++++++++
 9 files changed, 1471 insertions(+)
 create mode 100644 arch/arm/boot/dts/zte/zx297520v3-pinfunc.h
 create mode 100644 drivers/pinctrl/zte/Kconfig
 create mode 100644 drivers/pinctrl/zte/Makefile
 create mode 100644 drivers/pinctrl/zte/pinctrl-zx.c
 create mode 100644 drivers/pinctrl/zte/pinctrl-zx.h
 create mode 100644 drivers/pinctrl/zte/pinctrl-zx297520.c

diff --git a/MAINTAINERS b/MAINTAINERS
index cbe4b77bbb46..94c5b9bb19c4 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4070,6 +4070,7 @@ F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	drivers/phy/phy-zx29-usb.c
+F:	drivers/pinctrl/zte/
 F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
diff --git a/arch/arm/boot/dts/zte/zx297520v3-pinfunc.h b/arch/arm/boot/dts=
/zte/zx297520v3-pinfunc.h
new file mode 100644
index 000000000000..47ee6c8cd6be
=2D-- /dev/null
+++ b/arch/arm/boot/dts/zte/zx297520v3-pinfunc.h
@@ -0,0 +1,582 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Stefan D=C3=B6singer <stefandoesinger@gmail.com>
+ *
+ * This file defines pinmux settings for ZTE zx297520v3's pinmux system. T=
he
+ * information is taken from ZTE's downstream kernel, but only a part of t=
he
+ * pins are actually tested. If actual hardware behavior differs from this
+ * list, the list is likely incorrect.
+ */
+
+#ifndef __DTS_ZX297520V3_PINFUNC_H
+#define __DTS_ZX297520V3_PINFUNC_H
+
+#include <dt-bindings/pinctrl/zte,zx-pinctrl.h>
+
+/* Pins 0 to 14: Either Denali NAND or some sort of LCD. GPIO is generally=
 on
+ * aon=3D0.
+ */
+#define ZX297520V3_PIN_000_GPIO			ZTE_ZX_PIN(0,     0, 0, 0)
+#define ZX297520V3_PIN_000_NAND_WE		ZTE_ZX_PIN(0,     0, 1, 0)
+#define ZX297520V3_PIN_000_LCD_OE_N		ZTE_ZX_PIN(0,     1, 1, 0)
+#define ZX297520V3_PIN_001_GPIO			ZTE_ZX_PIN(1,     0, 0, 0)
+#define ZX297520V3_PIN_001_NAND_CS0		ZTE_ZX_PIN(1,     0, 1, 0)
+#define ZX297520V3_PIN_001_LCD_CS_N		ZTE_ZX_PIN(1,     1, 1, 0)
+#define ZX297520V3_PIN_002_GPIO			ZTE_ZX_PIN(2,     0, 0, 0)
+#define ZX297520V3_PIN_002_NAND_READY		ZTE_ZX_PIN(2,     0, 1, 0)
+#define ZX297520V3_PIN_002_LCD_RS		ZTE_ZX_PIN(2,     1, 1, 0)
+#define ZX297520V3_PIN_003_GPIO			ZTE_ZX_PIN(3,     0, 0, 0)
+#define ZX297520V3_PIN_003_NAND_CLE		ZTE_ZX_PIN(3,     0, 1, 0)
+#define ZX297520V3_PIN_003_LCD_RESET_N		ZTE_ZX_PIN(3,     1, 1, 0)
+#define ZX297520V3_PIN_004_GPIO			ZTE_ZX_PIN(4,     0, 0, 0)
+#define ZX297520V3_PIN_004_NAND_ALE		ZTE_ZX_PIN(4,     0, 1, 0)
+#define ZX297520V3_PIN_004_LCD_WE_N		ZTE_ZX_PIN(4,     1, 1, 0)
+#define ZX297520V3_PIN_005_GPIO			ZTE_ZX_PIN(5,     0, 0, 0)
+#define ZX297520V3_PIN_005_NAND_RE		ZTE_ZX_PIN(5,     0, 1, 0)
+#define ZX297520V3_PIN_005_LCD_TE		ZTE_ZX_PIN(5,     1, 1, 0)
+#define ZX297520V3_PIN_006_GPIO			ZTE_ZX_PIN(6,     0, 0, 0)
+#define ZX297520V3_PIN_006_NAND_WRITE_PROT	ZTE_ZX_PIN(6,     0, 1, 0)
+#define ZX297520V3_PIN_006_LCD_D0		ZTE_ZX_PIN(6,     1, 1, 0)
+#define ZX297520V3_PIN_007_GPIO			ZTE_ZX_PIN(7,     0, 0, 0)
+#define ZX297520V3_PIN_007_NAND_DATA0		ZTE_ZX_PIN(7,     0, 1, 0)
+#define ZX297520V3_PIN_007_LCD_D1		ZTE_ZX_PIN(7,     1, 1, 0)
+#define ZX297520V3_PIN_008_GPIO			ZTE_ZX_PIN(8,     0, 0, 0)
+#define ZX297520V3_PIN_008_NAND_DATA1		ZTE_ZX_PIN(8,     0, 1, 0)
+#define ZX297520V3_PIN_008_LCD_D2		ZTE_ZX_PIN(8,     1, 1, 0)
+#define ZX297520V3_PIN_009_GPIO			ZTE_ZX_PIN(9,     0, 0, 0)
+#define ZX297520V3_PIN_009_NAND_DATA2		ZTE_ZX_PIN(9,     0, 1, 0)
+#define ZX297520V3_PIN_009_LCD_D3		ZTE_ZX_PIN(9,     1, 1, 0)
+#define ZX297520V3_PIN_010_GPIO			ZTE_ZX_PIN(10,    0, 0, 0)
+#define ZX297520V3_PIN_010_NAND_DATA3		ZTE_ZX_PIN(10,    0, 1, 0)
+#define ZX297520V3_PIN_010_LCD_D4		ZTE_ZX_PIN(10,    1, 1, 0)
+#define ZX297520V3_PIN_011_GPIO			ZTE_ZX_PIN(11,    0, 0, 0)
+#define ZX297520V3_PIN_011_NAND_DATA4		ZTE_ZX_PIN(11,    0, 1, 0)
+#define ZX297520V3_PIN_011_LCD_D5		ZTE_ZX_PIN(11,    1, 1, 0)
+#define ZX297520V3_PIN_012_GPIO			ZTE_ZX_PIN(12,    0, 0, 0)
+#define ZX297520V3_PIN_012_NAND_DATA5		ZTE_ZX_PIN(12,    0, 1, 0)
+#define ZX297520V3_PIN_012_LCD_D6		ZTE_ZX_PIN(12,    1, 1, 0)
+#define ZX297520V3_PIN_013_GPIO			ZTE_ZX_PIN(13,    0, 0, 0)
+#define ZX297520V3_PIN_013_NAND_DATA6		ZTE_ZX_PIN(13,    0, 1, 0)
+#define ZX297520V3_PIN_013_LCD_D7		ZTE_ZX_PIN(13,    1, 1, 0)
+#define ZX297520V3_PIN_014_GPIO			ZTE_ZX_PIN(14,    0, 0, 0)
+#define ZX297520V3_PIN_014_NAND_DATA7		ZTE_ZX_PIN(14,    0, 1, 0)
+#define ZX297520V3_PIN_014_LCD_D8		ZTE_ZX_PIN(14,    1, 1, 0)
+
+/* Pins 15-23: Externally accessible clock signals. They can be configured
+ * through the clock controller and are useful for debugging PLLs.
+ *
+ * Some of them have the GPIO selection on aon=3D1 and the clk, but not all
+ */
+#define ZX297520V3_PIN_015_GPIO			ZTE_ZX_PIN(15,    0, 0, 1)
+#define ZX297520V3_PIN_015_CLK_OUT0		ZTE_ZX_PIN(15,    0, 0, 0)
+#define ZX297520V3_PIN_016_GPIO			ZTE_ZX_PIN(16,    0, 0, 0)
+#define ZX297520V3_PIN_016_CLK_OUT1		ZTE_ZX_PIN(16,    0, 0, 1)
+#define ZX297520V3_PIN_017_GPIO			ZTE_ZX_PIN(17,    0, 0, 0)
+#define ZX297520V3_PIN_017_CLK_OUT2		ZTE_ZX_PIN(17,    0, 0, 1)
+#define ZX297520V3_PIN_017_TEST_CLK_OUT		ZTE_ZX_PIN(17,    0, 0, 2)
+#define ZX297520V3_PIN_017_TDM_MCLK_OUT		ZTE_ZX_PIN(17,    0, 1, 0)
+#define ZX297520V3_PIN_017_I2S0_MCLK_OUT	ZTE_ZX_PIN(17,    1, 1, 0)
+#define ZX297520V3_PIN_017_I2S1_MCLK_OUT	ZTE_ZX_PIN(17,    2, 1, 0)
+#define ZX297520V3_PIN_018_GPIO			ZTE_ZX_PIN(18,    0, 0, 0)
+#define ZX297520V3_PIN_018_CLK_32K_OUT		ZTE_ZX_PIN(18,    0, 0, 1)
+#define ZX297520V3_PIN_019_GPIO			ZTE_ZX_PIN(19,    0, 0, 0)
+#define ZX297520V3_PIN_019_RMII_CLK_I		ZTE_ZX_PIN(19,    0, 1, 0)
+#define ZX297520V3_PIN_020_GPIO			ZTE_ZX_PIN(20,    0, 0, 0)
+#define ZX297520V3_PIN_020_RMII_CLK_O		ZTE_ZX_PIN(20,    0, 1, 0)
+#define ZX297520V3_PIN_021_GPIO			ZTE_ZX_PIN(21,    0, 0, 1)
+#define ZX297520V3_PIN_021_CLK_REQ0		ZTE_ZX_PIN(21,    0, 0, 0)
+#define ZX297520V3_PIN_022_GPIO			ZTE_ZX_PIN(22,    0, 0, 1)
+#define ZX297520V3_PIN_022_CLK_REQ1		ZTE_ZX_PIN(22,    0, 0, 0)
+
+/* No idea what PWRCTRL does */
+#define ZX297520V3_PIN_023_GPIO			ZTE_ZX_PIN(23,    0, 0, 1)
+#define ZX297520V3_PIN_023_PWRCTRL		ZTE_ZX_PIN(23,    0, 0, 0)
+
+/* Pin 24: GPIO only. There are no mux registers defined. */
+#define ZX297520V3_PIN_024_GPIO			ZTE_ZX_PIN(24,    0, 0, 0)
+
+/* Pins 25-28: SPI0. GPIO is on aon=3D0. Some boards have an SPI display c=
onnected
+ * to these pins.
+ */
+#define ZX297520V3_PIN_025_GPIO			ZTE_ZX_PIN(25,    0, 0, 0)
+#define ZX297520V3_PIN_025_SPI0_CS		ZTE_ZX_PIN(25,    0, 1, 0)
+#define ZX297520V3_PIN_026_GPIO			ZTE_ZX_PIN(26,    0, 0, 0)
+#define ZX297520V3_PIN_026_SPI0_CLK		ZTE_ZX_PIN(26,    0, 1, 0)
+#define ZX297520V3_PIN_027_GPIO			ZTE_ZX_PIN(27,    0, 0, 0)
+#define ZX297520V3_PIN_027_SPI0_RXD		ZTE_ZX_PIN(27,    0, 1, 0)
+#define ZX297520V3_PIN_028_GPIO			ZTE_ZX_PIN(28,    0, 0, 0)
+#define ZX297520V3_PIN_028_SPI0_TXD		ZTE_ZX_PIN(28,    0, 1, 0)
+
+/* Pins 29-32: UART0. GPIO is on aon=3D1. Beware of accidental double-conn=
ection
+ * of UART0_RXD and UART0_TXD to pins 29 and 30.
+ */
+#define ZX297520V3_PIN_029_GPIO			ZTE_ZX_PIN(29,    0, 0, 1)
+#define ZX297520V3_PIN_029_UART0_RXD		ZTE_ZX_PIN(29,    0, 0, 0)
+#define ZX297520V3_PIN_029_UART0_TXD		ZTE_ZX_PIN(29,    0, 0, 2)
+#define ZX297520V3_PIN_029_FRAME_SYNC		ZTE_ZX_PIN(29,    0, 1, 1)
+#define ZX297520V3_PIN_029_TEST_PIN10		ZTE_ZX_PIN(29,    1, 1, 1)
+#define ZX297520V3_PIN_030_GPIO			ZTE_ZX_PIN(30,    0, 0, 1)
+#define ZX297520V3_PIN_030_UART0_TXD		ZTE_ZX_PIN(30,    0, 0, 0)
+#define ZX297520V3_PIN_030_UART0_RXD		ZTE_ZX_PIN(30,    0, 0, 2)
+#define ZX297520V3_PIN_030_LTE_PRE_TX		ZTE_ZX_PIN(30,    0, 1, 1)
+#define ZX297520V3_PIN_030_TEST_PIN11		ZTE_ZX_PIN(30,    1, 1, 1)
+#define ZX297520V3_PIN_031_GPIO			ZTE_ZX_PIN(31,    0, 0, 1)
+#define ZX297520V3_PIN_031_UART0_CTS		ZTE_ZX_PIN(31,    0, 0, 0)
+#define ZX297520V3_PIN_031_LTE_TPU_OUT3		ZTE_ZX_PIN(31,    0, 1, 1)
+#define ZX297520V3_PIN_031_UART1_TXD		ZTE_ZX_PIN(31,    1, 1, 1)
+#define ZX297520V3_PIN_031_TEST_PIN12		ZTE_ZX_PIN(31,    2, 1, 1)
+#define ZX297520V3_PIN_032_GPIO			ZTE_ZX_PIN(32,    0, 0, 1)
+#define ZX297520V3_PIN_032_UART0_RTS		ZTE_ZX_PIN(32,    0, 0, 0)
+#define ZX297520V3_PIN_032_LTE_TPU_OUT4		ZTE_ZX_PIN(32,    0, 1, 1)
+#define ZX297520V3_PIN_032_UART1_RXD		ZTE_ZX_PIN(32,    1, 1, 1)
+
+/* Pins 33, 34: UART1. GPIO is on aon=3D0. When using UART1 on pins 33/34,=
 make
+ * sure it is not selected on pins 31/32. Pins 33 and 34 are the highest p=
ins
+ * that can select UART1_RXD and UART1_TXD, so PD value 0 is used to preve=
nt
+ * accidental PD double selection here.
+ */
+#define ZX297520V3_PIN_033_GPIO			ZTE_ZX_PIN(33,    0, 0, 0)
+#define ZX297520V3_PIN_033_UART1_RXD		ZTE_ZX_PIN(33,    0, 1, 0)
+#define ZX297520V3_PIN_033_UART2_TXD		ZTE_ZX_PIN(33,    1, 1, 0)
+#define ZX297520V3_PIN_033_UART2_RXD		ZTE_ZX_PIN(33,    2, 1, 0)
+#define ZX297520V3_PIN_034_GPIO			ZTE_ZX_PIN(34,    0, 0, 0)
+#define ZX297520V3_PIN_034_UART1_TXD		ZTE_ZX_PIN(34,    0, 1, 0)
+#define ZX297520V3_PIN_034_UART2_RXD		ZTE_ZX_PIN(34,    1, 1, 0)
+#define ZX297520V3_PIN_034_UART2_TXD		ZTE_ZX_PIN(34,    2, 1, 0)
+
+#define ZX297520V3_PIN_035_GPIO			ZTE_ZX_PIN(35,    0, 0, 0)
+#define ZX297520V3_PIN_035_I2S0_WS		ZTE_ZX_PIN(35,    0, 1, 0)
+#define ZX297520V3_PIN_035_TEST_PIN0		ZTE_ZX_PIN(35,    1, 1, 0)
+#define ZX297520V3_PIN_035_TDM_FS		ZTE_ZX_PIN(35,    2, 1, 0)
+
+#define ZX297520V3_PIN_036_GPIO			ZTE_ZX_PIN(36,    0, 0, 0)
+#define ZX297520V3_PIN_036_I2S0_CLK		ZTE_ZX_PIN(36,    0, 1, 0)
+#define ZX297520V3_PIN_036_TEST_PIN1		ZTE_ZX_PIN(36,    1, 1, 0)
+#define ZX297520V3_PIN_036_TDM_CLK		ZTE_ZX_PIN(36,    2, 1, 0)
+
+#define ZX297520V3_PIN_037_GPIO			ZTE_ZX_PIN(37,    0, 0, 0)
+#define ZX297520V3_PIN_037_I2S0_DIN		ZTE_ZX_PIN(37,    0, 1, 0)
+#define ZX297520V3_PIN_037_TEST_PIN2		ZTE_ZX_PIN(37,    1, 1, 0)
+#define ZX297520V3_PIN_037_TDM_DATA_IN		ZTE_ZX_PIN(37,    2, 1, 0)
+
+#define ZX297520V3_PIN_038_GPIO			ZTE_ZX_PIN(38,    0, 0, 0)
+#define ZX297520V3_PIN_038_I2S0_DOUT		ZTE_ZX_PIN(38,    0, 1, 0)
+#define ZX297520V3_PIN_038_TEST_PIN3		ZTE_ZX_PIN(38,    1, 1, 0)
+#define ZX297520V3_PIN_038_TDM_DATA_OUT		ZTE_ZX_PIN(38,    2, 1, 0)
+
+#define ZX297520V3_PIN_039_GPIO			ZTE_ZX_PIN(39,    0, 0, 0)
+#define ZX297520V3_PIN_039_I2S1_WS		ZTE_ZX_PIN(39,    0, 1, 0)
+#define ZX297520V3_PIN_039_TEST_PIN4		ZTE_ZX_PIN(39,    1, 1, 0)
+#define ZX297520V3_PIN_039_TDM_FS		ZTE_ZX_PIN(39,    2, 1, 0)
+#define ZX297520V3_PIN_039_PWM0			ZTE_ZX_PIN(39,    3, 1, 0)
+
+#define ZX297520V3_PIN_040_GPIO			ZTE_ZX_PIN(40,    0, 0, 0)
+#define ZX297520V3_PIN_040_I2S1_CLK		ZTE_ZX_PIN(40,    0, 1, 0)
+#define ZX297520V3_PIN_040_TEST_PIN5		ZTE_ZX_PIN(40,    1, 1, 0)
+#define ZX297520V3_PIN_040_TDM_CLK		ZTE_ZX_PIN(40,    2, 1, 0)
+#define ZX297520V3_PIN_040_PWM1			ZTE_ZX_PIN(40,    3, 1, 0)
+
+#define ZX297520V3_PIN_041_GPIO			ZTE_ZX_PIN(41,    0, 0, 0)
+#define ZX297520V3_PIN_041_I2S1_DIN		ZTE_ZX_PIN(41,    0, 1, 0)
+#define ZX297520V3_PIN_041_TEST_PIN6		ZTE_ZX_PIN(41,    1, 1, 0)
+#define ZX297520V3_PIN_041_TDM_DATA_IN		ZTE_ZX_PIN(41,    2, 1, 0)
+
+#define ZX297520V3_PIN_042_GPIO			ZTE_ZX_PIN(42,    0, 0, 0)
+#define ZX297520V3_PIN_042_I2S1_DOUT		ZTE_ZX_PIN(42,    0, 1, 0)
+#define ZX297520V3_PIN_042_TEST_PIN7		ZTE_ZX_PIN(42,    1, 1, 0)
+#define ZX297520V3_PIN_042_TDM_DATA_OUT		ZTE_ZX_PIN(42,    2, 1, 0)
+
+/* Pins 43, 44: I2C0, connects to the PMIC. GPIO is on aon=3D1 */
+#define ZX297520V3_PIN_043_GPIO			ZTE_ZX_PIN(43,    0, 0, 1)
+#define ZX297520V3_PIN_043_I2C0_SCL		ZTE_ZX_PIN(43,    0, 0, 0)
+#define ZX297520V3_PIN_044_GPIO			ZTE_ZX_PIN(44,    0, 0, 1)
+#define ZX297520V3_PIN_044_I2C0_SDA		ZTE_ZX_PIN(44,    0, 0, 0)
+
+/* Pins 45, 46: I2C1, unlike I2C0, is selected via top */
+#define ZX297520V3_PIN_045_GPIO			ZTE_ZX_PIN(45,    0, 0, 0)
+#define ZX297520V3_PIN_045_I2C1_SCL		ZTE_ZX_PIN(45,    0, 1, 0)
+#define ZX297520V3_PIN_046_GPIO			ZTE_ZX_PIN(46,    0, 0, 0)
+#define ZX297520V3_PIN_046_I2C1_SDA		ZTE_ZX_PIN(46,    0, 1, 0)
+
+/* Pins 47-54: "External" interrupts.
+ *
+ * The zx297520v3 GPIO controller can't generate IRQs. Instead, these pins=
 can
+ * be connected to the GIC to raise IRQs. The PMIC is connected to pin 47 =
aka
+ * extint0.
+ */
+#define ZX297520V3_PIN_047_GPIO			ZTE_ZX_PIN(47,    0, 0, 0)
+#define ZX297520V3_PIN_047_EXT_INT0		ZTE_ZX_PIN(47,    0, 0, 1)
+#define ZX297520V3_PIN_048_GPIO			ZTE_ZX_PIN(48,    0, 0, 0)
+#define ZX297520V3_PIN_048_EXT_INT1		ZTE_ZX_PIN(48,    0, 0, 1)
+#define ZX297520V3_PIN_049_GPIO			ZTE_ZX_PIN(49,    0, 0, 0)
+#define ZX297520V3_PIN_049_EXT_INT2		ZTE_ZX_PIN(49,    0, 0, 1)
+#define ZX297520V3_PIN_050_GPIO			ZTE_ZX_PIN(50,    0, 0, 0)
+#define ZX297520V3_PIN_050_EXT_INT3		ZTE_ZX_PIN(50,    0, 0, 1)
+#define ZX297520V3_PIN_050_TEST_PIN8		ZTE_ZX_PIN(50,    0, 1, 0)
+#define ZX297520V3_PIN_051_GPIO			ZTE_ZX_PIN(51,    0, 0, 0)
+#define ZX297520V3_PIN_051_EXT_INT4		ZTE_ZX_PIN(51,    0, 0, 1)
+#define ZX297520V3_PIN_051_TEST_PIN9		ZTE_ZX_PIN(51,    0, 1, 0)
+#define ZX297520V3_PIN_052_GPIO			ZTE_ZX_PIN(52,    0, 0, 0)
+#define ZX297520V3_PIN_052_EXT_INT5		ZTE_ZX_PIN(52,    0, 0, 1)
+#define ZX297520V3_PIN_052_TEST_PIN13		ZTE_ZX_PIN(52,    0, 1, 0)
+#define ZX297520V3_PIN_053_GPIO			ZTE_ZX_PIN(53,    0, 0, 0)
+#define ZX297520V3_PIN_053_EXT_INT6		ZTE_ZX_PIN(53,    0, 0, 1)
+#define ZX297520V3_PIN_053_TEST_PIN14		ZTE_ZX_PIN(53,    0, 1, 0)
+#define ZX297520V3_PIN_054_GPIO			ZTE_ZX_PIN(54,    0, 0, 0)
+#define ZX297520V3_PIN_054_EXT_INT7		ZTE_ZX_PIN(54,    0, 0, 1)
+#define ZX297520V3_PIN_054_TEST_PIN15		ZTE_ZX_PIN(54,    0, 1, 0)
+
+/* Pin 55-64: RMII and MDIO */
+#define ZX297520V3_PIN_055_GPIO			ZTE_ZX_PIN(55,    0, 0, 0)
+#define ZX297520V3_PIN_055_RMII_TXEN		ZTE_ZX_PIN(55,    0, 1, 0)
+#define ZX297520V3_PIN_056_GPIO			ZTE_ZX_PIN(56,    0, 0, 0)
+#define ZX297520V3_PIN_056_RMII_RXEN		ZTE_ZX_PIN(56,    0, 1, 0)
+#define ZX297520V3_PIN_057_GPIO			ZTE_ZX_PIN(57,    0, 0, 0)
+#define ZX297520V3_PIN_057_RMII_RXD0		ZTE_ZX_PIN(57,    0, 1, 0)
+#define ZX297520V3_PIN_058_GPIO			ZTE_ZX_PIN(58,    0, 0, 0)
+#define ZX297520V3_PIN_058_RMII_RXD1		ZTE_ZX_PIN(58,    0, 1, 0)
+#define ZX297520V3_PIN_059_GPIO			ZTE_ZX_PIN(59,    0, 0, 0)
+#define ZX297520V3_PIN_059_RMII_TXD0		ZTE_ZX_PIN(59,    0, 1, 0)
+#define ZX297520V3_PIN_060_GPIO			ZTE_ZX_PIN(60,    0, 0, 0)
+#define ZX297520V3_PIN_060_RMII_TXD1		ZTE_ZX_PIN(60,    0, 1, 0)
+#define ZX297520V3_PIN_061_GPIO			ZTE_ZX_PIN(61,    0, 0, 0)
+#define ZX297520V3_PIN_061_MDC_SCLK		ZTE_ZX_PIN(61,    0, 1, 0)
+#define ZX297520V3_PIN_062_GPIO			ZTE_ZX_PIN(62,    0, 0, 0)
+#define ZX297520V3_PIN_062_MDC_SDIO		ZTE_ZX_PIN(62,    0, 1, 0)
+#define ZX297520V3_PIN_063_GPIO			ZTE_ZX_PIN(63,    0, 0, 0)
+#define ZX297520V3_PIN_063_PHY_RST		ZTE_ZX_PIN(63,    0, 1, 0)
+#define ZX297520V3_PIN_064_GPIO			ZTE_ZX_PIN(64,    0, 0, 0)
+#define ZX297520V3_PIN_064_PHY_INT		ZTE_ZX_PIN(64,    0, 1, 0)
+
+/* Pin 65: GPIO only. There are no mux registers defined. */
+#define ZX297520V3_PIN_065_GPIO			ZTE_ZX_PIN(65,    0, 0, 0)
+
+/* Pins 66-71: Primary SDIO controller, usually connects to the wifi chip.=
 */
+#define ZX297520V3_PIN_066_GPIO			ZTE_ZX_PIN(66,    0, 0, 0)
+#define ZX297520V3_PIN_066_KEY_COL2		ZTE_ZX_PIN(66,    0, 0, 1)
+#define ZX297520V3_PIN_066_SD0_CLK		ZTE_ZX_PIN(66,    0, 1, 0)
+#define ZX297520V3_PIN_067_GPIO			ZTE_ZX_PIN(67,    0, 0, 0)
+#define ZX297520V3_PIN_067_KEY_COL3		ZTE_ZX_PIN(67,    0, 0, 1)
+#define ZX297520V3_PIN_067_SD0_CMD		ZTE_ZX_PIN(67,    0, 1, 0)
+#define ZX297520V3_PIN_068_GPIO			ZTE_ZX_PIN(68,    0, 0, 0)
+#define ZX297520V3_PIN_068_KEY_COL4		ZTE_ZX_PIN(68,    0, 0, 1)
+#define ZX297520V3_PIN_068_SD0_DATA0		ZTE_ZX_PIN(68,    0, 1, 0)
+#define ZX297520V3_PIN_069_GPIO			ZTE_ZX_PIN(69,    0, 0, 0)
+#define ZX297520V3_PIN_069_KEY_ROW2		ZTE_ZX_PIN(69,    0, 0, 1)
+#define ZX297520V3_PIN_069_SD0_DATA1		ZTE_ZX_PIN(69,    0, 1, 0)
+#define ZX297520V3_PIN_070_GPIO			ZTE_ZX_PIN(70,    0, 0, 0)
+#define ZX297520V3_PIN_070_KEY_ROW3		ZTE_ZX_PIN(70,    0, 0, 1)
+#define ZX297520V3_PIN_070_SD0_DATA2		ZTE_ZX_PIN(70,    0, 1, 0)
+#define ZX297520V3_PIN_071_GPIO			ZTE_ZX_PIN(71,    0, 0, 0)
+#define ZX297520V3_PIN_071_KEY_ROW4		ZTE_ZX_PIN(71,    0, 0, 1)
+#define ZX297520V3_PIN_071_SD0_DATA3		ZTE_ZX_PIN(71,    0, 1, 0)
+
+/* Pins 72-77: Secondary SDIO controller. It connects to an SD card slot o=
n some
+ * boards. Can alternatively be configured to JTAG.
+ */
+#define ZX297520V3_PIN_072_GPIO			ZTE_ZX_PIN(72,    0, 0, 0)
+#define ZX297520V3_PIN_072_SD1_CLK		ZTE_ZX_PIN(72,    0, 1, 0)
+#define ZX297520V3_PIN_073_GPIO			ZTE_ZX_PIN(73,    0, 0, 0)
+#define ZX297520V3_PIN_073_M_JTAG_TDO		ZTE_ZX_PIN(73,    0, 0, 1)
+#define ZX297520V3_PIN_073_SD1_CMD		ZTE_ZX_PIN(73,    0, 1, 0)
+#define ZX297520V3_PIN_073_PS_JTAG_TDO		ZTE_ZX_PIN(73,    1, 1, 0)
+#define ZX297520V3_PIN_073_PHY_JTAG_TDO		ZTE_ZX_PIN(73,    2, 1, 0)
+#define ZX297520V3_PIN_073_AP_JTAG_TDO		ZTE_ZX_PIN(73,    3, 1, 0)
+#define ZX297520V3_PIN_074_GPIO			ZTE_ZX_PIN(74,    0, 0, 0)
+#define ZX297520V3_PIN_074_M_JTAG_TCK		ZTE_ZX_PIN(74,    0, 0, 1)
+#define ZX297520V3_PIN_074_SD1_DATA0		ZTE_ZX_PIN(74,    0, 1, 0)
+#define ZX297520V3_PIN_074_PS_JTAG_TCK		ZTE_ZX_PIN(74,    1, 1, 0)
+#define ZX297520V3_PIN_074_PHY_JTAG_TCK		ZTE_ZX_PIN(74,    2, 1, 0)
+#define ZX297520V3_PIN_074_AP_JTAG_TCK		ZTE_ZX_PIN(74,    3, 1, 0)
+#define ZX297520V3_PIN_075_GPIO			ZTE_ZX_PIN(75,    0, 0, 0)
+#define ZX297520V3_PIN_075_M_JTAG_TRST		ZTE_ZX_PIN(75,    0, 0, 1)
+#define ZX297520V3_PIN_075_SD1_DATA1		ZTE_ZX_PIN(75,    0, 1, 0)
+#define ZX297520V3_PIN_075_PS_JTAG_TRST		ZTE_ZX_PIN(75,    1, 1, 0)
+#define ZX297520V3_PIN_075_PHY_JTAG_TRST	ZTE_ZX_PIN(75,    2, 1, 0)
+#define ZX297520V3_PIN_075_AP_JTAG_TRST		ZTE_ZX_PIN(75,    3, 1, 0)
+#define ZX297520V3_PIN_076_GPIO			ZTE_ZX_PIN(76,    0, 0, 0)
+#define ZX297520V3_PIN_076_M_JTAG_TMS		ZTE_ZX_PIN(76,    0, 0, 1)
+#define ZX297520V3_PIN_076_SD1_DATA2		ZTE_ZX_PIN(76,    0, 1, 0)
+#define ZX297520V3_PIN_076_PS_JTAG_TMS		ZTE_ZX_PIN(76,    1, 1, 0)
+#define ZX297520V3_PIN_076_PHY_JTAG_TMS		ZTE_ZX_PIN(76,    2, 1, 0)
+#define ZX297520V3_PIN_076_AP_JTAG_TMS		ZTE_ZX_PIN(76,    3, 1, 0)
+#define ZX297520V3_PIN_077_GPIO			ZTE_ZX_PIN(77,    0, 0, 0)
+#define ZX297520V3_PIN_077_M_JTAG_TDI		ZTE_ZX_PIN(77,    0, 0, 1)
+#define ZX297520V3_PIN_077_SD1_DATA3		ZTE_ZX_PIN(77,    0, 1, 0)
+#define ZX297520V3_PIN_077_PS_JTAG_TDI		ZTE_ZX_PIN(77,    1, 1, 0)
+#define ZX297520V3_PIN_077_PHY_JTAG_TDI		ZTE_ZX_PIN(77,    2, 1, 0)
+#define ZX297520V3_PIN_077_AP_JTAG_TDI		ZTE_ZX_PIN(77,    3, 1, 0)
+
+/* 78-82: JTAG. Aon=3D0 is Cortex M0 jtag, GPIO is on aon=3D1 */
+#define ZX297520V3_PIN_078_GPIO			ZTE_ZX_PIN(78,    0, 0, 1)
+#define ZX297520V3_PIN_078_M_JTAG_TCK		ZTE_ZX_PIN(78,    0, 0, 0)
+#define ZX297520V3_PIN_078_PS_JTAG_TCK		ZTE_ZX_PIN(78,    0, 1, 1)
+#define ZX297520V3_PIN_078_PHY_JTAG_TCK		ZTE_ZX_PIN(78,    1, 1, 1)
+#define ZX297520V3_PIN_078_AP_JTAG_TCK		ZTE_ZX_PIN(78,    2, 1, 0)
+#define ZX297520V3_PIN_079_GPIO			ZTE_ZX_PIN(79,    0, 0, 1)
+#define ZX297520V3_PIN_079_M_JTAG_TDI		ZTE_ZX_PIN(79,    0, 0, 0)
+#define ZX297520V3_PIN_079_PS_JTAG_TDI		ZTE_ZX_PIN(79,    0, 1, 1)
+#define ZX297520V3_PIN_079_PHY_JTAG_TDI		ZTE_ZX_PIN(79,    1, 1, 1)
+#define ZX297520V3_PIN_079_AP_JTAG_TDI		ZTE_ZX_PIN(79,    2, 1, 1)
+#define ZX297520V3_PIN_080_GPIO			ZTE_ZX_PIN(80,    0, 0, 1)
+#define ZX297520V3_PIN_080_M_JTAG_TDO		ZTE_ZX_PIN(80,    0, 0, 0)
+#define ZX297520V3_PIN_080_PS_JTAG_TDO		ZTE_ZX_PIN(80,    0, 1, 1)
+#define ZX297520V3_PIN_080_PHY_JTAG_TDO		ZTE_ZX_PIN(80,    1, 1, 1)
+#define ZX297520V3_PIN_080_AP_JTAG_TDO		ZTE_ZX_PIN(80,    2, 1, 1)
+#define ZX297520V3_PIN_081_GPIO			ZTE_ZX_PIN(81,    0, 0, 1)
+#define ZX297520V3_PIN_081_M_JTAG_TMS		ZTE_ZX_PIN(81,    0, 0, 0)
+#define ZX297520V3_PIN_081_PS_JTAG_TMS		ZTE_ZX_PIN(81,    0, 1, 1)
+#define ZX297520V3_PIN_081_PHY_JTAG_TMS		ZTE_ZX_PIN(81,    1, 1, 1)
+#define ZX297520V3_PIN_081_AP_JTAG_TMS		ZTE_ZX_PIN(81,    2, 1, 1)
+#define ZX297520V3_PIN_082_GPIO			ZTE_ZX_PIN(82,    0, 0, 1)
+#define ZX297520V3_PIN_082_M_JTAG_TRST		ZTE_ZX_PIN(82,    0, 0, 0)
+#define ZX297520V3_PIN_082_PS_JTAG_TRST		ZTE_ZX_PIN(82,    0, 1, 1)
+#define ZX297520V3_PIN_082_PHY_JTAG_TRST	ZTE_ZX_PIN(82,    1, 1, 1)
+#define ZX297520V3_PIN_082_AP_JTAG_TRST		ZTE_ZX_PIN(82,    2, 1, 1)
+
+/* Pins 83-86: The keypad col/row keys that were "missing" in 66-71. They =
are on
+ * aon=3D0, GPIO is on aon=3D1.
+ *
+ * Many boards have a WiFi power enable GPIO on Pin 85.
+ */
+#define ZX297520V3_PIN_083_GPIO			ZTE_ZX_PIN(83,    0, 0, 1)
+#define ZX297520V3_PIN_083_KEY_COL0		ZTE_ZX_PIN(83,    0, 0, 0)
+#define ZX297520V3_PIN_084_GPIO			ZTE_ZX_PIN(84,    0, 0, 1)
+#define ZX297520V3_PIN_084_KEY_COL1		ZTE_ZX_PIN(84,    0, 0, 0)
+#define ZX297520V3_PIN_085_GPIO			ZTE_ZX_PIN(85,    0, 0, 1)
+#define ZX297520V3_PIN_085_KEY_ROW0		ZTE_ZX_PIN(85,    0, 0, 0)
+#define ZX297520V3_PIN_086_GPIO			ZTE_ZX_PIN(86,    0, 0, 1)
+#define ZX297520V3_PIN_086_KEY_ROW1		ZTE_ZX_PIN(86,    0, 0, 0)
+
+/* Pins 87-92: SPI1 */
+#define ZX297520V3_PIN_087_GPIO			ZTE_ZX_PIN(87,    0, 0, 0)
+#define ZX297520V3_PIN_087_SPI1_CS		ZTE_ZX_PIN(87,    0, 1, 0)
+#define ZX297520V3_PIN_088_GPIO			ZTE_ZX_PIN(88,    0, 0, 0)
+#define ZX297520V3_PIN_088_SPI1_CLK		ZTE_ZX_PIN(88,    0, 1, 0)
+#define ZX297520V3_PIN_089_GPIO			ZTE_ZX_PIN(89,    0, 0, 0)
+#define ZX297520V3_PIN_089_SPI1_DATA0		ZTE_ZX_PIN(89,    0, 1, 0)
+#define ZX297520V3_PIN_090_GPIO			ZTE_ZX_PIN(90,    0, 0, 0)
+#define ZX297520V3_PIN_090_SPI1_DATA1		ZTE_ZX_PIN(90,    0, 1, 0)
+#define ZX297520V3_PIN_090_SPI1_TXD		ZTE_ZX_PIN(90,    1, 1, 0)
+#define ZX297520V3_PIN_091_GPIO			ZTE_ZX_PIN(91,    0, 0, 0)
+#define ZX297520V3_PIN_091_SPI1_DATA2		ZTE_ZX_PIN(91,    0, 1, 0)
+#define ZX297520V3_PIN_092_GPIO			ZTE_ZX_PIN(92,    0, 0, 0)
+#define ZX297520V3_PIN_092_SPI1_DATA3		ZTE_ZX_PIN(92,    0, 1, 0)
+
+/* Pins 93-98: SPI Flash. NOR or NAND storage usually connects here. The
+ * controller is distinct from the other two flash controllers in that it =
is a
+ * dedicated flash SPI controller and can't send arbitrary bitstreams - he=
nce
+ * the different name.
+ */
+#define ZX297520V3_PIN_093_GPIO			ZTE_ZX_PIN(93,    0, 0, 0)
+#define ZX297520V3_PIN_093_SPIFC_CS		ZTE_ZX_PIN(93,    0, 1, 0)
+#define ZX297520V3_PIN_094_GPIO			ZTE_ZX_PIN(94,    0, 0, 0)
+#define ZX297520V3_PIN_094_SPIFC_CLK		ZTE_ZX_PIN(94,    0, 1, 0)
+#define ZX297520V3_PIN_095_GPIO			ZTE_ZX_PIN(95,    0, 0, 0)
+#define ZX297520V3_PIN_095_SPIFC_DATA0		ZTE_ZX_PIN(95,    0, 1, 0)
+#define ZX297520V3_PIN_096_GPIO			ZTE_ZX_PIN(96,    0, 0, 0)
+#define ZX297520V3_PIN_096_SPIFC_DATA1		ZTE_ZX_PIN(96,    0, 1, 0)
+#define ZX297520V3_PIN_097_GPIO			ZTE_ZX_PIN(97,    0, 0, 0)
+#define ZX297520V3_PIN_097_SPIFC_DATA2		ZTE_ZX_PIN(97,    0, 1, 0)
+#define ZX297520V3_PIN_098_GPIO			ZTE_ZX_PIN(98,    0, 0, 0)
+#define ZX297520V3_PIN_098_SPIFC_DATA3		ZTE_ZX_PIN(98,    0, 1, 0)
+
+/* Pin 99: GPIO only. There are no mux registers defined. */
+#define ZX297520V3_PIN_099_GPIO			ZTE_ZX_PIN(99,    0, 0, 0)
+
+/* Pins 100-102: Mystery SPI-like bus used by the ZSP firmware to talk to =
the
+ * LTE radio.
+ */
+#define ZX297520V3_PIN_100_GPIO			ZTE_ZX_PIN(100,    0, 0, 0)
+#define ZX297520V3_PIN_100_RFSPI_STR		ZTE_ZX_PIN(100,    0, 1, 0)
+#define ZX297520V3_PIN_101_GPIO			ZTE_ZX_PIN(101,    0, 0, 0)
+#define ZX297520V3_PIN_101_RFSPI_CLK		ZTE_ZX_PIN(101,    0, 1, 0)
+#define ZX297520V3_PIN_102_GPIO			ZTE_ZX_PIN(102,    0, 0, 0)
+#define ZX297520V3_PIN_102_RFSPI_DATA		ZTE_ZX_PIN(102,    0, 1, 0)
+
+/* Pin 103: GPIO only. There are no mux registers defined. */
+#define ZX297520V3_PIN_103_GPIO			ZTE_ZX_PIN(103,    0, 0, 0)
+
+/* Pins 104-111: More Mystery LTE pins.
+ *
+ * Question: Do all the PD values work on every one of these pins? E.g. co=
uld
+ * pd=3D6 select MIPI_RFFE on pin 104?
+ */
+#define ZX297520V3_PIN_104_GPIO			ZTE_ZX_PIN(104,   0, 0, 0)
+#define ZX297520V3_PIN_104_LTE_TPU_OUT0_5	ZTE_ZX_PIN(104,   9, 1, 0)
+#define ZX297520V3_PIN_104_W_G0_GPIO2		ZTE_ZX_PIN(104,  17, 1, 0)
+#define ZX297520V3_PIN_104_GSM_T_OUT_O0		ZTE_ZX_PIN(104,  33, 1, 0)
+#define ZX297520V3_PIN_104_TD_G0_GPIO2		ZTE_ZX_PIN(104, 129, 1, 0)
+#define ZX297520V3_PIN_105_GPIO			ZTE_ZX_PIN(105,   0, 0, 0)
+#define ZX297520V3_PIN_105_LTE_TPU_OUT0_6	ZTE_ZX_PIN(105,   9, 1, 0)
+#define ZX297520V3_PIN_105_W_G0_GPIO3		ZTE_ZX_PIN(105,  17, 1, 0)
+#define ZX297520V3_PIN_105_GSM_T_OUT_O1		ZTE_ZX_PIN(105,  33, 1, 0)
+#define ZX297520V3_PIN_105_TD_G0_GPIO3		ZTE_ZX_PIN(105, 129, 1, 0)
+#define ZX297520V3_PIN_106_GPIO			ZTE_ZX_PIN(106,   0, 0, 0)
+#define ZX297520V3_PIN_106_LTE_TPU_OUT0_7	ZTE_ZX_PIN(106,   9, 1, 0)
+#define ZX297520V3_PIN_106_W_G0_GPIO4		ZTE_ZX_PIN(106,  17, 1, 0)
+#define ZX297520V3_PIN_106_GSM_T_OUT_O2		ZTE_ZX_PIN(106,  33, 1, 0)
+#define ZX297520V3_PIN_106_TD_G0_GPIO4		ZTE_ZX_PIN(106, 129, 1, 0)
+#define ZX297520V3_PIN_107_GPIO			ZTE_ZX_PIN(107,   0, 0, 0)
+#define ZX297520V3_PIN_107_LTE_TPU_OUT0_8	ZTE_ZX_PIN(107,   9, 1, 0)
+#define ZX297520V3_PIN_107_W_G0_GPIO5		ZTE_ZX_PIN(107,  17, 1, 0)
+#define ZX297520V3_PIN_107_GSM_T_OUT_O3		ZTE_ZX_PIN(107,  33, 1, 0)
+#define ZX297520V3_PIN_107_TD_G0_GPIO5		ZTE_ZX_PIN(107, 129, 1, 0)
+#define ZX297520V3_PIN_108_GPIO			ZTE_ZX_PIN(108,   0, 0, 0)
+#define ZX297520V3_PIN_108_LTE_TPU_OUT0_9	ZTE_ZX_PIN(108,   9, 1, 0)
+#define ZX297520V3_PIN_108_W_G0_GPIO6		ZTE_ZX_PIN(108,  17, 1, 0)
+#define ZX297520V3_PIN_108_GSM_T_OUT_O4		ZTE_ZX_PIN(108,  33, 1, 0)
+#define ZX297520V3_PIN_108_TD_G0_GPIO6		ZTE_ZX_PIN(108, 129, 1, 0)
+#define ZX297520V3_PIN_109_GPIO			ZTE_ZX_PIN(109,   0, 0, 0)
+#define ZX297520V3_PIN_109_LTE_TPU_OUT0_10	ZTE_ZX_PIN(109,   9, 1, 0)
+#define ZX297520V3_PIN_109_W_G0_GPIO7		ZTE_ZX_PIN(109,  17, 1, 0)
+#define ZX297520V3_PIN_109_GSM_T_OUT_O5		ZTE_ZX_PIN(109,  33, 1, 0)
+#define ZX297520V3_PIN_109_TD_G0_GPIO7		ZTE_ZX_PIN(109, 129, 1, 0)
+#define ZX297520V3_PIN_110_GPIO			ZTE_ZX_PIN(110,   0, 0, 0)
+#define ZX297520V3_PIN_110_LTE_TPU_OUT0_11	ZTE_ZX_PIN(110,   9, 1, 0)
+#define ZX297520V3_PIN_110_W_G0_GPIO8		ZTE_ZX_PIN(110,  17, 1, 0)
+#define ZX297520V3_PIN_110_GSM_T_OUT_O6		ZTE_ZX_PIN(110,  33, 1, 0)
+#define ZX297520V3_PIN_110_TD_G0_GPIO8		ZTE_ZX_PIN(110, 129, 1, 0)
+#define ZX297520V3_PIN_111_GPIO			ZTE_ZX_PIN(111,   0, 0, 0)
+#define ZX297520V3_PIN_111_LTE_TPU_OUT0_12	ZTE_ZX_PIN(111,   9, 1, 0)
+#define ZX297520V3_PIN_111_W_G0_GPIO9		ZTE_ZX_PIN(111,  17, 1, 0)
+#define ZX297520V3_PIN_111_GSM_T_OUT_O7		ZTE_ZX_PIN(111,  33, 1, 0)
+#define ZX297520V3_PIN_111_TD_G0_GPIO9		ZTE_ZX_PIN(111, 129, 1, 0)
+#define ZX297520V3_PIN_112_GPIO			ZTE_ZX_PIN(112,   0, 0, 0)
+#define ZX297520V3_PIN_112_MIPI_RFFE_CLK0	ZTE_ZX_PIN(112,   6, 1, 0)
+#define ZX297520V3_PIN_112_LTE_TPU_OUT0_13	ZTE_ZX_PIN(112,   9, 1, 0)
+#define ZX297520V3_PIN_112_W_G0_GPIO10		ZTE_ZX_PIN(112,  17, 1, 0)
+#define ZX297520V3_PIN_112_GSM_T_OUT_O8		ZTE_ZX_PIN(112,  33, 1, 0)
+#define ZX297520V3_PIN_112_TD_G0_GPIO10		ZTE_ZX_PIN(112, 129, 1, 0)
+#define ZX297520V3_PIN_113_GPIO			ZTE_ZX_PIN(113,   0, 0, 0)
+#define ZX297520V3_PIN_113_RFFE_DATA0		ZTE_ZX_PIN(113,   6, 1, 0)
+#define ZX297520V3_PIN_113_LTE_TPU_OUT0_14	ZTE_ZX_PIN(113,   9, 1, 0)
+#define ZX297520V3_PIN_113_W_G0_GPIO11		ZTE_ZX_PIN(113,  17, 1, 0)
+#define ZX297520V3_PIN_113_GSM_T_OUT_O9		ZTE_ZX_PIN(113,  33, 1, 0)
+#define ZX297520V3_PIN_113_TD_G0_GPIO11		ZTE_ZX_PIN(113, 129, 1, 0)
+#define ZX297520V3_PIN_114_GPIO			ZTE_ZX_PIN(114,   0, 0, 0)
+#define ZX297520V3_PIN_114_ABB_I2C_SEL		ZTE_ZX_PIN(114,   0, 0, 1)
+#define ZX297520V3_PIN_114_RFFE_CLK1		ZTE_ZX_PIN(114,   6, 1, 0)
+#define ZX297520V3_PIN_114_LTE_TPU_OUT0_15	ZTE_ZX_PIN(114,   9, 1, 0)
+#define ZX297520V3_PIN_114_W_G0_GPIO12		ZTE_ZX_PIN(114,  17, 1, 0)
+#define ZX297520V3_PIN_114_GSM_T_OUT_O10	ZTE_ZX_PIN(114,  33, 1, 0)
+#define ZX297520V3_PIN_114_TD_G0_GPIO12		ZTE_ZX_PIN(114, 129, 1, 0)
+#define ZX297520V3_PIN_115_GPIO			ZTE_ZX_PIN(115,   0, 0, 0)
+#define ZX297520V3_PIN_115_ABB_I2C_SDA		ZTE_ZX_PIN(115,   0, 0, 1)
+#define ZX297520V3_PIN_115_RFFE_DATA1		ZTE_ZX_PIN(115,   6, 1, 0)
+#define ZX297520V3_PIN_115_LTE_TPU_OUT1_0	ZTE_ZX_PIN(115,   9, 1, 0)
+#define ZX297520V3_PIN_115_W_G1_GPIO0		ZTE_ZX_PIN(115,  17, 1, 0)
+#define ZX297520V3_PIN_115_GSM_T_OUT_O11	ZTE_ZX_PIN(115,  33, 1, 0)
+#define ZX297520V3_PIN_115_TD_G1_GPIO0		ZTE_ZX_PIN(115, 129, 1, 0)
+
+/* Pins 116-118: Physical SIM card slot. GPIO is on aon=3D1. */
+#define ZX297520V3_PIN_116_GPIO			ZTE_ZX_PIN(116,   0, 0, 1)
+#define ZX297520V3_PIN_116_SIM0_RST		ZTE_ZX_PIN(116,   0, 0, 0)
+#define ZX297520V3_PIN_117_GPIO			ZTE_ZX_PIN(117,   0, 0, 1)
+#define ZX297520V3_PIN_117_SIM0_CLK		ZTE_ZX_PIN(117,   0, 0, 0)
+#define ZX297520V3_PIN_118_GPIO			ZTE_ZX_PIN(118,   0, 0, 1)
+#define ZX297520V3_PIN_118_SIM0_DATA		ZTE_ZX_PIN(118,   0, 0, 0)
+
+/* Pins 119-132: More external interrupts, alternate pins for JTAG and UAR=
T.
+ * Some boards connect LEDs here, others use them as additional wifi enable
+ * controls.
+ *
+ * When attempting to use UART0_RTS and UART0_CTS on these pins, make sure
+ * to configure pins 29 and 30 to something else, e.g. GPIO. Likewise, when
+ * attempting to use UART2_RXD/TXD here, make sure pins 33 and 34 do not s=
elect
+ * UART2_RXD/TXD too.
+ */
+#define ZX297520V3_PIN_119_GPIO			ZTE_ZX_PIN(119,   0, 0, 0)
+#define ZX297520V3_PIN_119_EXT_INT8		ZTE_ZX_PIN(119,   0, 0, 1)
+#define ZX297520V3_PIN_119_M_JTAG_TDO		ZTE_ZX_PIN(119,   0, 0, 2)
+#define ZX297520V3_PIN_119_UART0_RTS		ZTE_ZX_PIN(119,   0, 0, 3)
+#define ZX297520V3_PIN_119_PS_JTAG_TDO		ZTE_ZX_PIN(119,   0, 1, 0)
+#define ZX297520V3_PIN_119_PHY_JTAG_TDO		ZTE_ZX_PIN(119,   1, 1, 0)
+#define ZX297520V3_PIN_119_AP_JTAG_TDO		ZTE_ZX_PIN(119,   2, 1, 0)
+#define ZX297520V3_PIN_119_PWM0			ZTE_ZX_PIN(119,   3, 1, 0)
+#define ZX297520V3_PIN_120_GPIO			ZTE_ZX_PIN(120,   0, 0, 0)
+#define ZX297520V3_PIN_120_EXT_INT9		ZTE_ZX_PIN(120,   0, 0, 1)
+#define ZX297520V3_PIN_120_M_JTAG_TCK		ZTE_ZX_PIN(120,   0, 0, 2)
+#define ZX297520V3_PIN_120_UART0_CTS		ZTE_ZX_PIN(120,   0, 0, 3)
+#define ZX297520V3_PIN_120_PS_JTAG_TCK		ZTE_ZX_PIN(120,   0, 1, 0)
+#define ZX297520V3_PIN_120_PHY_JTAG_TCK		ZTE_ZX_PIN(120,   1, 1, 0)
+#define ZX297520V3_PIN_120_AP_JTAG_TCK		ZTE_ZX_PIN(120,   2, 1, 0)
+#define ZX297520V3_PIN_120_PWM1			ZTE_ZX_PIN(120,   3, 1, 0)
+#define ZX297520V3_PIN_121_GPIO			ZTE_ZX_PIN(121,   0, 0, 0)
+#define ZX297520V3_PIN_121_EXT_INT10		ZTE_ZX_PIN(121,   0, 0, 1)
+#define ZX297520V3_PIN_121_M_JTAG_TRST		ZTE_ZX_PIN(121,   0, 0, 2)
+#define ZX297520V3_PIN_121_PS_JTAG_TRST		ZTE_ZX_PIN(121,   0, 1, 0)
+#define ZX297520V3_PIN_121_PHY_JTAG_TRST	ZTE_ZX_PIN(121,   1, 1, 0)
+#define ZX297520V3_PIN_121_AP_JTAG_TRST		ZTE_ZX_PIN(121,   2, 1, 0)
+#define ZX297520V3_PIN_121_UART2_RXD		ZTE_ZX_PIN(121,   3, 1, 0)
+#define ZX297520V3_PIN_122_GPIO			ZTE_ZX_PIN(122,   0, 0, 0)
+#define ZX297520V3_PIN_122_EXT_INT11		ZTE_ZX_PIN(122,   0, 0, 1)
+#define ZX297520V3_PIN_122_M_JTAG_TMS		ZTE_ZX_PIN(122,   0, 0, 2)
+#define ZX297520V3_PIN_122_PS_JTAG_TMS		ZTE_ZX_PIN(122,   0, 1, 0)
+#define ZX297520V3_PIN_122_PHY_JTAG_TMS		ZTE_ZX_PIN(122,   1, 1, 0)
+#define ZX297520V3_PIN_122_AP_JTAG_TMS		ZTE_ZX_PIN(122,   2, 1, 0)
+#define ZX297520V3_PIN_122_UART2_TXD		ZTE_ZX_PIN(122,   3, 1, 0)
+#define ZX297520V3_PIN_123_GPIO			ZTE_ZX_PIN(123,   0, 0, 0)
+#define ZX297520V3_PIN_123_EXT_INT12		ZTE_ZX_PIN(123,   0, 0, 1)
+#define ZX297520V3_PIN_123_M_JTAG_TDI		ZTE_ZX_PIN(123,   0, 0, 2)
+#define ZX297520V3_PIN_123_PS_JTAG_TDI		ZTE_ZX_PIN(123,   0, 1, 0)
+#define ZX297520V3_PIN_123_PHY_JTAG_TDI		ZTE_ZX_PIN(123,   1, 1, 0)
+#define ZX297520V3_PIN_123_AP_JTAG_TDI		ZTE_ZX_PIN(123,   2, 1, 0)
+#define ZX297520V3_PIN_123_UART2_RTS		ZTE_ZX_PIN(123,   3, 1, 0)
+#define ZX297520V3_PIN_124_GPIO			ZTE_ZX_PIN(124,   0, 0, 0)
+#define ZX297520V3_PIN_124_EXT_INT13		ZTE_ZX_PIN(124,   0, 0, 1)
+#define ZX297520V3_PIN_124_UART2_CTS		ZTE_ZX_PIN(124,   0, 1, 0)
+#define ZX297520V3_PIN_125_GPIO			ZTE_ZX_PIN(125,   0, 0, 0)
+#define ZX297520V3_PIN_125_EXT_INT14		ZTE_ZX_PIN(125,   0, 0, 1)
+#define ZX297520V3_PIN_125_UART1_RTS		ZTE_ZX_PIN(125,   0, 1, 0)
+#define ZX297520V3_PIN_126_GPIO			ZTE_ZX_PIN(126,   0, 0, 0)
+#define ZX297520V3_PIN_126_EXT_INT15		ZTE_ZX_PIN(126,   0, 0, 1)
+#define ZX297520V3_PIN_126_KEY_COL2		ZTE_ZX_PIN(126,   0, 0, 2)
+#define ZX297520V3_PIN_126_UART1_CTS		ZTE_ZX_PIN(126,   0, 1, 0)
+#define ZX297520V3_PIN_127_GPIO			ZTE_ZX_PIN(127,   0, 0, 0)
+#define ZX297520V3_PIN_127_EXT_INT8		ZTE_ZX_PIN(127,   0, 0, 1)
+#define ZX297520V3_PIN_127_KEY_COL3		ZTE_ZX_PIN(127,   0, 0, 2)
+#define ZX297520V3_PIN_128_GPIO			ZTE_ZX_PIN(128,   0, 0, 0)
+#define ZX297520V3_PIN_128_EXT_INT9		ZTE_ZX_PIN(128,   0, 0, 1)
+#define ZX297520V3_PIN_128_KEY_COL4		ZTE_ZX_PIN(128,   0, 0, 2)
+#define ZX297520V3_PIN_129_GPIO			ZTE_ZX_PIN(129,   0, 0, 0)
+#define ZX297520V3_PIN_129_EXT_INT10		ZTE_ZX_PIN(129,   0, 0, 1)
+#define ZX297520V3_PIN_129_KEY_COL5		ZTE_ZX_PIN(129,   0, 0, 2)
+#define ZX297520V3_PIN_130_GPIO			ZTE_ZX_PIN(130,   0, 0, 0)
+#define ZX297520V3_PIN_130_EXT_INT11		ZTE_ZX_PIN(130,   0, 0, 1)
+#define ZX297520V3_PIN_130_KEY_ROW2		ZTE_ZX_PIN(130,   0, 0, 2)
+#define ZX297520V3_PIN_131_GPIO			ZTE_ZX_PIN(131,   0, 0, 0)
+#define ZX297520V3_PIN_131_EXT_INT12		ZTE_ZX_PIN(131,   0, 0, 1)
+#define ZX297520V3_PIN_131_KEY_ROW3		ZTE_ZX_PIN(131,   0, 0, 2)
+#define ZX297520V3_PIN_132_GPIO			ZTE_ZX_PIN(132,   0, 0, 0)
+#define ZX297520V3_PIN_132_EXT_INT13		ZTE_ZX_PIN(132,   0, 0, 1)
+#define ZX297520V3_PIN_132_KEY_ROW4		ZTE_ZX_PIN(132,   0, 0, 2)
+
+/* 133-135: A secondary SIM card, advertised to be an eUICC. The controller
+ * exists, but I have not seen any eUICC or physical SIM card connected to
+ * it yet.
+ *
+ * Alternatively more LTE pins.
+ */
+#define ZX297520V3_PIN_133_GPIO			ZTE_ZX_PIN(133,   0, 0, 0)
+#define ZX297520V3_PIN_133_SIM1_RST		ZTE_ZX_PIN(133,   0, 0, 1)
+#define ZX297520V3_PIN_133_LTE_TPU_OUT1_1	ZTE_ZX_PIN(133,   9, 1, 0)
+#define ZX297520V3_PIN_133_W_G1_GPIO1		ZTE_ZX_PIN(133,  17, 1, 0)
+#define ZX297520V3_PIN_133_GSM_T_OUT_O12	ZTE_ZX_PIN(133,  33, 1, 0)
+#define ZX297520V3_PIN_133_TD_G1_GPIO1		ZTE_ZX_PIN(133, 129, 1, 0)
+
+#define ZX297520V3_PIN_134_GPIO			ZTE_ZX_PIN(134,    0, 0, 0)
+#define ZX297520V3_PIN_134_SIM1_CLK		ZTE_ZX_PIN(134,    0, 0, 1)
+#define ZX297520V3_PIN_134_LTE_TPU_OUT1_2	ZTE_ZX_PIN(134,    9, 1, 0)
+#define ZX297520V3_PIN_134_W_G1_GPIO2		ZTE_ZX_PIN(134,  17, 1, 0)
+#define ZX297520V3_PIN_134_GSM_T_OUT_O13	ZTE_ZX_PIN(134,  33, 1, 0)
+#define ZX297520V3_PIN_134_TD_G1_GPIO2		ZTE_ZX_PIN(134, 129, 1, 0)
+
+#define ZX297520V3_PIN_135_GPIO			ZTE_ZX_PIN(135,    0, 0, 0)
+#define ZX297520V3_PIN_135_SIM1_DATA		ZTE_ZX_PIN(135,    0, 0, 1)
+#define ZX297520V3_PIN_135_LTE_TPU_OUT1_3	ZTE_ZX_PIN(135,    9, 1, 0)
+#define ZX297520V3_PIN_135_W_G1_GPIO3		ZTE_ZX_PIN(135,  17, 1, 0)
+#define ZX297520V3_PIN_135_GSM_T_OUT_O14	ZTE_ZX_PIN(135,  33, 1, 0)
+#define ZX297520V3_PIN_135_TD_G1_GPIO3		ZTE_ZX_PIN(135, 129, 1, 0)
+
+#endif /* __DTS_ZX297520V3_PINFUNC_H */
diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 93df68259ca7..006d24c20014 100644
=2D-- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -775,5 +775,6 @@ source "drivers/pinctrl/ultrarisc/Kconfig"
 source "drivers/pinctrl/uniphier/Kconfig"
 source "drivers/pinctrl/visconti/Kconfig"
 source "drivers/pinctrl/vt8500/Kconfig"
+source "drivers/pinctrl/zte/Kconfig"
=20
 endif
diff --git a/drivers/pinctrl/Makefile b/drivers/pinctrl/Makefile
index 0d8aad5ed129..122f65b87755 100644
=2D-- a/drivers/pinctrl/Makefile
+++ b/drivers/pinctrl/Makefile
@@ -105,3 +105,4 @@ obj-$(CONFIG_PINCTRL_ULTRARISC)	+=3D ultrarisc/
 obj-$(CONFIG_PINCTRL_UNIPHIER)	+=3D uniphier/
 obj-$(CONFIG_PINCTRL_VISCONTI)	+=3D visconti/
 obj-$(CONFIG_PINCTRL_WMT)	+=3D vt8500/
+obj-$(CONFIG_PINCTRL_ZTE)	+=3D zte/
diff --git a/drivers/pinctrl/zte/Kconfig b/drivers/pinctrl/zte/Kconfig
new file mode 100644
index 000000000000..06290d52b500
=2D-- /dev/null
+++ b/drivers/pinctrl/zte/Kconfig
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config PINCTRL_ZTE
+	tristate
+	select PINMUX
+	select GENERIC_PINCONF
+	select GENERIC_PINCTRL_GROUPS
+	select GENERIC_PINMUX_FUNCTIONS
+
+config PINCTRL_ZX297520
+	tristate "ZTE zx297520v3 pinctrl driver"
+	depends on ARCH_ZTE || COMPILE_TEST
+	default SOC_ZX297520V3
+	select PINCTRL_ZTE
+	help
+	  Say Y or M here to enable the pin control driver for the ZTE
+	  zx297520v3 SoC. This driver is required to operate peripherals on
+	  boards based on this SoC. Enable it if you plan to boot your kernel on
+	  a zx297520v3 based board.
+
+	  If M is selected, the module will be called pinctrl-zx297520.
diff --git a/drivers/pinctrl/zte/Makefile b/drivers/pinctrl/zte/Makefile
new file mode 100644
index 000000000000..f7cc7224ca96
=2D-- /dev/null
+++ b/drivers/pinctrl/zte/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_PINCTRL_ZTE)		+=3D pinctrl-zte.o
+obj-$(CONFIG_PINCTRL_ZX297520)		+=3D pinctrl-zx297520.o
+
+pinctrl-zte-y +=3D pinctrl-zx.o
diff --git a/drivers/pinctrl/zte/pinctrl-zx.c b/drivers/pinctrl/zte/pinctrl=
=2Dzx.c
new file mode 100644
index 000000000000..8a1a188191ff
=2D-- /dev/null
+++ b/drivers/pinctrl/zte/pinctrl-zx.c
@@ -0,0 +1,544 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Stefan D=C3=B6singer
+ */
+
+#include <dt-bindings/pinctrl/zte,zx-pinctrl.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/pinctrl/pinconf-generic.h>
+#include <linux/pinctrl/pinconf.h>
+#include <linux/pinctrl/pinctrl.h>
+#include <linux/pinctrl/pinmux.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+
+#include "../core.h"
+#include "../pinconf.h"
+#include "../pinctrl-utils.h"
+#include "../pinmux.h"
+#include "pinctrl-zx.h"
+
+struct zx_pinctrl {
+	struct pinctrl_dev			*pctl_dev;
+	struct device				*dev;
+	const struct zx_pinctrl_soc_info	*data;
+	struct regmap				*regmap;
+};
+
+/* Note: These bit semantics are for zx297520v3. On other zx SoCs the pinc=
onf registers have other
+ * meanings. When adding support for other SoCs consider either adding a s=
tructure describing the
+ * pinconf registers to struct zx_pinctrl_soc_info or moving the pinconf f=
unctions into the SoC-
+ * specific files.
+ */
+#define ZX_PIN_2BIT_BIAS_ENABLE			BIT(0)
+#define ZX_PIN_2BIT_BIAS_UP			BIT(1)
+
+#define ZX_PIN_8BIT_DRIVE_STRENGTH		GENMASK(2, 0)
+#define ZX_PIN_8BIT_INPUT_ENABLE		BIT(3)
+#define ZX_PIN_8BIT_SCHMITT_TRIGGER		BIT(4)
+#define ZX_PIN_8BIT_BIAS_UP			BIT(5)
+#define ZX_PIN_8BIT_BIAS_DOWN			BIT(6)
+#define ZX_PIN_8BIT_SLEW			BIT(7)
+
+static int zx_set_mux(struct pinctrl_dev *pctldev, unsigned int func_selec=
tor,
+		      unsigned int group_selector)
+{
+	struct zx_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
+	const struct zx_pinctrl_soc_info *soc_data =3D pctrl->data;
+	const struct pinctrl_pin_desc *pindesc;
+	const struct zx_pin_data *pin_data;
+	u32 mask, val_aon, val_pd, val_top;
+	const struct group_desc *group;
+	unsigned int *configs;
+	unsigned int i;
+	int ret;
+
+	group =3D pinctrl_generic_get_group(pctldev, group_selector);
+	if (!group)
+		return -EINVAL;
+
+	for (i =3D 0; i < group->grp.npins; i++) {
+		if (group->grp.pins[i] >=3D soc_data->desc->npins)
+			return -EINVAL;
+	}
+
+	configs =3D group->data;
+
+	for (i =3D 0; i < group->grp.npins; i++) {
+		pindesc =3D soc_data->desc->pins + group->grp.pins[i];
+		pin_data =3D pindesc->drv_data;
+		val_aon =3D FIELD_GET(ZTE_ZX_PIN_AON_MASK << ZTE_ZX_PIN_AON_SHIFT, confi=
gs[i]);
+		val_top =3D FIELD_GET(ZTE_ZX_PIN_TOP_MASK << ZTE_ZX_PIN_TOP_SHIFT, confi=
gs[i]);
+		val_pd =3D FIELD_GET(ZTE_ZX_PIN_PD_MASK << ZTE_ZX_PIN_PD_SHIFT, configs[=
i]);
+
+		dev_dbg(pctldev->dev, "Entry %u: pin %u setting 0x%08x, aon=3D%u, top=3D=
%u, pd=3D%u\n",
+			i, group->grp.pins[i], configs[i], val_aon, val_top, val_pd);
+
+		if (soc_data->flags & ZTE_ZX_PINCTRL_HAS_AON && pin_data->aon_w) {
+			mask =3D GENMASK(pin_data->aon_w - 1, 0) << pin_data->aon_b;
+			ret =3D regmap_write_bits(pctrl->regmap,
+						pin_data->aon_o + soc_data->aon_offset,
+						mask, val_aon << pin_data->aon_b);
+			if (ret)
+				return ret;
+		}
+
+		if (soc_data->flags & ZTE_ZX_PINCTRL_HAS_TOP && pin_data->top_w) {
+			mask =3D GENMASK(pin_data->top_w - 1, 0) << pin_data->top_b;
+			ret =3D regmap_write_bits(pctrl->regmap,
+						pin_data->top_o + soc_data->top_offset,
+						mask, val_top << pin_data->top_b);
+			if (ret)
+				return ret;
+		}
+
+		if (soc_data->flags & ZTE_ZX_PINCTRL_HAS_PD && pin_data->pd_w) {
+			mask =3D GENMASK(pin_data->pd_w - 1, 0) << pin_data->pd_b;
+			ret =3D regmap_write_bits(pctrl->regmap, pin_data->pd_o + soc_data->pd_=
offset,
+						mask, val_pd << pin_data->pd_b);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int zx_pin_config_get(struct pinctrl_dev *pctldev, unsigned int pin,
+			     unsigned long *config)
+{
+	enum pin_config_param param =3D pinconf_to_config_param(config[0]);
+	struct zx_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
+	const struct zx_pinctrl_soc_info *soc_data =3D pctrl->data;
+	const struct pinctrl_pin_desc *pindesc;
+	const struct zx_pin_data *pin_data;
+	u32 val, ret =3D 0;
+
+	dev_warn(pctldev->dev, "Readback attempt from pin %u, untested\n", pin);
+
+	if (pin >=3D soc_data->desc->npins)
+		return -EINVAL;
+
+	pindesc =3D soc_data->desc->pins + pin;
+	pin_data =3D pindesc->drv_data;
+
+	if (!pin_data->iocfg_w)
+		return -EOPNOTSUPP;
+
+	regmap_read(pctrl->regmap, soc_data->iocfg_offset + pin_data->iocfg_o, &v=
al);
+	val >>=3D pin_data->iocfg_b;
+	val &=3D ((1 << pin_data->iocfg_w) - 1);
+
+	if (pin_data->iocfg_w =3D=3D 8) {
+		static const u32 bias_mask =3D ZX_PIN_8BIT_BIAS_DOWN | ZX_PIN_8BIT_BIAS_=
UP;
+
+		switch (param) {
+		case PIN_CONFIG_BIAS_DISABLE:
+			ret =3D !(val & bias_mask);
+			break;
+
+		case PIN_CONFIG_BIAS_PULL_DOWN:
+			ret =3D (val & bias_mask) =3D=3D ZX_PIN_8BIT_BIAS_DOWN;
+			break;
+
+		case PIN_CONFIG_BIAS_PULL_UP:
+			ret =3D (val & bias_mask) =3D=3D ZX_PIN_8BIT_BIAS_UP;
+			break;
+
+		case PIN_CONFIG_INPUT_ENABLE:
+			ret =3D !!(val & ZX_PIN_8BIT_INPUT_ENABLE);
+			break;
+
+		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+			ret =3D !!(val & ZX_PIN_8BIT_SCHMITT_TRIGGER);
+			break;
+
+		case PIN_CONFIG_DRIVE_STRENGTH:
+			ret =3D val & ZX_PIN_8BIT_DRIVE_STRENGTH;
+			break;
+
+		case PIN_CONFIG_SLEW_RATE:
+			ret =3D !!(val & ZX_PIN_8BIT_SLEW);
+			break;
+
+		default:
+			ret =3D 0;
+			break;
+		}
+	} else {
+		switch (param) {
+		case PIN_CONFIG_BIAS_DISABLE:
+			ret =3D !(val & ZX_PIN_2BIT_BIAS_ENABLE);
+			break;
+
+		case PIN_CONFIG_BIAS_PULL_DOWN:
+			ret =3D val =3D=3D ZX_PIN_2BIT_BIAS_ENABLE;
+			break;
+
+		case PIN_CONFIG_BIAS_PULL_UP:
+			ret =3D val =3D=3D (ZX_PIN_2BIT_BIAS_ENABLE | ZX_PIN_2BIT_BIAS_UP);
+			break;
+
+		case PIN_CONFIG_INPUT_ENABLE:
+			ret =3D 1;
+			break;
+
+		default:
+			ret =3D 0;
+			break;
+		}
+	}
+
+	*config =3D pinconf_to_config_packed(param, ret);
+
+	return 0;
+}
+
+static int zx_pin_config_validate(unsigned long *configs, unsigned int num=
_configs, bool *need_8bit)
+{
+	enum pin_config_param param;
+	unsigned int i;
+	u32 arg;
+
+	*need_8bit =3D false;
+	for (i =3D 0; i < num_configs; i++) {
+		param =3D pinconf_to_config_param(configs[i]);
+		arg =3D pinconf_to_config_argument(configs[i]);
+
+		switch (param) {
+		case PIN_CONFIG_BIAS_DISABLE:
+			break;
+
+		case PIN_CONFIG_BIAS_PULL_DOWN:
+		case PIN_CONFIG_BIAS_PULL_UP:
+			if (arg !=3D 1)
+				return -EINVAL;
+			continue;
+
+		case PIN_CONFIG_INPUT_ENABLE:
+			/* 2 bit pinconf pins always are input-capable */
+			if (!arg)
+				*need_8bit =3D 1;
+			break;
+
+		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+			if (arg)
+				*need_8bit =3D 1;
+			break;
+
+		case PIN_CONFIG_DRIVE_STRENGTH:
+			if (arg > 7)
+				return -EINVAL;
+			if (arg)
+				*need_8bit =3D 1;
+			break;
+
+		case PIN_CONFIG_SLEW_RATE:
+			*need_8bit =3D 1;
+			break;
+
+		default:
+			return -EOPNOTSUPP;
+		}
+	}
+
+	return 0;
+}
+
+static int zx_pin_config_set_one(struct zx_pinctrl *pctrl, unsigned int pi=
n,
+				 unsigned long *configs, unsigned int num_configs)
+{
+	const struct zx_pinctrl_soc_info *soc_data =3D pctrl->data;
+	const struct pinctrl_pin_desc *pindesc =3D soc_data->desc->pins + pin;
+	const struct zx_pin_data *pin_data =3D pindesc->drv_data;
+	u32 val =3D 0, mask =3D 0, old, arg;
+	enum pin_config_param param;
+	unsigned int i;
+	int ret;
+
+	dev_dbg(pctrl->dev, "%s %s, pin width =3D %u\n", __func__, pindesc->name,
+		pin_data->iocfg_w);
+
+	/* This is used for debugging only. */
+	regmap_read(pctrl->regmap, soc_data->iocfg_offset + pin_data->iocfg_o, &o=
ld);
+
+	if (pin_data->iocfg_w =3D=3D 8) {
+		dev_dbg(pctrl->dev, "Setting 8 bit pin. Old value offset %#x 0x%08x\n",
+			pin_data->iocfg_o, old);
+
+		for (i =3D 0; i < num_configs; i++) {
+			param =3D pinconf_to_config_param(configs[i]);
+			arg =3D pinconf_to_config_argument(configs[i]);
+
+			switch (param) {
+			case PIN_CONFIG_BIAS_DISABLE:
+				mask |=3D ZX_PIN_8BIT_BIAS_UP | ZX_PIN_8BIT_BIAS_DOWN;
+				val &=3D ~(ZX_PIN_8BIT_BIAS_UP | ZX_PIN_8BIT_BIAS_DOWN);
+				break;
+
+			case PIN_CONFIG_BIAS_PULL_DOWN:
+				mask |=3D ZX_PIN_8BIT_BIAS_UP | ZX_PIN_8BIT_BIAS_DOWN;
+				val |=3D ZX_PIN_8BIT_BIAS_DOWN;
+				val &=3D ~ZX_PIN_8BIT_BIAS_UP;
+				break;
+
+			case PIN_CONFIG_BIAS_PULL_UP:
+				mask |=3D ZX_PIN_8BIT_BIAS_UP | ZX_PIN_8BIT_BIAS_DOWN;
+				val |=3D ZX_PIN_8BIT_BIAS_UP;
+				val &=3D ~ZX_PIN_8BIT_BIAS_DOWN;
+				break;
+
+			case PIN_CONFIG_INPUT_ENABLE:
+				mask |=3D ZX_PIN_8BIT_INPUT_ENABLE;
+				if (arg)
+					val |=3D ZX_PIN_8BIT_INPUT_ENABLE;
+				else
+					val &=3D ~ZX_PIN_8BIT_INPUT_ENABLE;
+				break;
+
+			case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+				mask |=3D ZX_PIN_8BIT_SCHMITT_TRIGGER;
+				if (arg)
+					val |=3D ZX_PIN_8BIT_SCHMITT_TRIGGER;
+				else
+					val &=3D ~ZX_PIN_8BIT_SCHMITT_TRIGGER;
+				break;
+
+			case PIN_CONFIG_DRIVE_STRENGTH:
+				mask |=3D ZX_PIN_8BIT_DRIVE_STRENGTH;
+				val =3D u32_replace_bits(val, arg, ZX_PIN_8BIT_DRIVE_STRENGTH);
+				break;
+
+			case PIN_CONFIG_SLEW_RATE:
+				/* Set in BIT(7) */
+				dev_err(pctrl->dev, "PIN_CONFIG_SLEW_RATE not implemented\n");
+				return -EOPNOTSUPP;
+
+			default:
+				/* Should have been sorted out by the callers already */
+				return -EOPNOTSUPP;
+			}
+		}
+	} else {
+		dev_dbg(pctrl->dev, "Setting 2 bit pin. Old value offset %#x 0x%08x\n",
+			pin_data->iocfg_o, old);
+
+		for (i =3D 0; i < num_configs; i++) {
+			param =3D pinconf_to_config_param(configs[i]);
+			arg =3D pinconf_to_config_argument(configs[i]);
+
+			switch (param) {
+			case PIN_CONFIG_BIAS_DISABLE:
+				mask |=3D ZX_PIN_2BIT_BIAS_UP | ZX_PIN_2BIT_BIAS_ENABLE;
+				val &=3D ~(ZX_PIN_2BIT_BIAS_UP | ZX_PIN_2BIT_BIAS_ENABLE);
+				break;
+
+			case PIN_CONFIG_BIAS_PULL_DOWN:
+				mask |=3D ZX_PIN_2BIT_BIAS_UP | ZX_PIN_2BIT_BIAS_ENABLE;
+				val &=3D ~ZX_PIN_2BIT_BIAS_UP;
+				val |=3D ZX_PIN_2BIT_BIAS_ENABLE;
+				break;
+
+			case PIN_CONFIG_BIAS_PULL_UP:
+				mask |=3D ZX_PIN_2BIT_BIAS_UP | ZX_PIN_2BIT_BIAS_ENABLE;
+				val |=3D ZX_PIN_2BIT_BIAS_UP | ZX_PIN_2BIT_BIAS_ENABLE;
+				break;
+
+			case PIN_CONFIG_INPUT_ENABLE:
+				/* Always enabled on 2 bit pins, checked in validate() */
+				break;
+
+			case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+				/* Always disabled on 2 bit pins, checked in validate() */
+				break;
+
+			default:
+				/* Should have been sorted out by the callers already */
+				return -EOPNOTSUPP;
+			}
+		}
+	}
+
+	mask <<=3D pin_data->iocfg_b;
+	val <<=3D pin_data->iocfg_b;
+	ret =3D regmap_write_bits(pctrl->regmap, pin_data->iocfg_o + soc_data->io=
cfg_offset,
+				mask, val);
+	old &=3D ~mask;
+	old |=3D val;
+	dev_dbg(pctrl->dev, "new value 0x%08x\n", old);
+
+	return ret;
+}
+
+static int zx_pin_config_validate_and_set(struct pinctrl_dev *pctldev, uns=
igned int pin,
+					  unsigned long *configs, unsigned int num_configs)
+{
+	struct zx_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
+	const struct zx_pinctrl_soc_info *soc_data =3D pctrl->data;
+	const struct pinctrl_pin_desc *pindesc;
+	const struct zx_pin_data *pin_data;
+	bool need_8bit;
+	int ret;
+
+	if (pin >=3D soc_data->desc->npins)
+		return -EINVAL;
+
+	pindesc =3D soc_data->desc->pins + pin;
+	pin_data =3D pindesc->drv_data;
+
+	if (!pin_data->iocfg_w)
+		return -EOPNOTSUPP;
+
+	ret =3D zx_pin_config_validate(configs, num_configs, &need_8bit);
+	if (ret)
+		return ret;
+
+	if (need_8bit && pin_data->iocfg_w !=3D 8) {
+		dev_err(pctldev->dev, "Unsupported settings for pin %u\n", pin);
+		return -EINVAL;
+	}
+
+	return zx_pin_config_set_one(pctrl, pin, configs, num_configs);
+}
+
+static int zx_pin_config_group_set(struct pinctrl_dev *pctldev, unsigned i=
nt group_selector,
+				   unsigned long *configs, unsigned int num_configs)
+{
+	struct zx_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
+	const struct zx_pinctrl_soc_info *soc_data =3D pctrl->data;
+	const struct pinctrl_pin_desc *pindesc;
+	const struct group_desc *group;
+	const struct zx_pin_data *data;
+	unsigned int i;
+	bool need_8bit;
+	int ret;
+
+	group =3D pinctrl_generic_get_group(pctldev, group_selector);
+	if (!group)
+		return -EINVAL;
+
+	ret =3D zx_pin_config_validate(configs, num_configs, &need_8bit);
+	if (ret < 0)
+		return ret;
+
+	for (i =3D 0; i < group->grp.npins; i++) {
+		if (group->grp.pins[i] >=3D soc_data->desc->npins)
+			return -EINVAL;
+
+		pindesc =3D soc_data->desc->pins + group->grp.pins[i];
+		data =3D pindesc->drv_data;
+
+		if (!data->iocfg_w)
+			return -EOPNOTSUPP;
+
+		if (data->iocfg_w !=3D 8 && need_8bit) {
+			dev_err(pctldev->dev, "Unsupported settings for pin %u\n",
+				group->grp.pins[i]);
+			return -EINVAL;
+		}
+	}
+
+	for (i =3D 0; i < group->grp.npins; i++) {
+		ret =3D zx_pin_config_set_one(pctrl, group->grp.pins[i], configs, num_co=
nfigs);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+int zx_pinctrl_probe(struct platform_device *pdev)
+{
+	struct device *dev =3D &pdev->dev;
+	const struct zx_pinctrl_soc_info *data =3D device_get_match_data(dev);
+	struct reset_control *reset;
+	struct zx_pinctrl *pctrl;
+	struct resource *res;
+	void __iomem *regs;
+	struct clk *wclk;
+	int ret;
+
+	struct regmap_config regmap_config =3D {
+		.reg_bits	=3D 32,
+		.val_bits	=3D 32,
+		.reg_stride	=3D 4,
+	};
+
+	if (!data)
+		return dev_err_probe(dev, -ENODEV, "No device match data\n");
+
+	reset =3D devm_reset_control_get_exclusive(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get reset control\n=
");
+
+	regs =3D devm_platform_get_and_ioremap_resource(pdev, 0, &res);
+	if (IS_ERR(regs))
+		return dev_err_probe(dev, PTR_ERR(regs), "Failed to map mmio area\n");
+	regmap_config.max_register =3D resource_size(res) - 4;
+
+	pctrl =3D devm_kzalloc(dev, sizeof(*pctrl), GFP_KERNEL);
+	if (!pctrl)
+		return -ENOMEM;
+
+	pctrl->dev =3D dev;
+	pctrl->data =3D data;
+
+	wclk =3D devm_clk_get_enabled(dev, "wclk");
+	if (IS_ERR(wclk))
+		return dev_err_probe(dev, PTR_ERR(wclk), "Failed to get 'wclk'\n");
+
+	pctrl->regmap =3D devm_regmap_init_mmio_clk(dev, "pclk", regs, &regmap_co=
nfig);
+	if (IS_ERR(pctrl->regmap))
+		return dev_err_probe(dev, PTR_ERR(pctrl->regmap), "Failed to create regm=
ap\n");
+
+	/* We don't want to reset the pinmux on probe failure. This would disconn=
ect the debug UART
+	 * on at least some zx297520v3 boards (BROM sets up a state that's differ=
ent from hardware
+	 * default), making it impossible to show an error message.
+	 */
+	ret =3D reset_control_deassert(reset);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to deassert reset\n");
+
+	ret =3D devm_pinctrl_register_and_init(dev, data->desc, pctrl, &pctrl->pc=
tl_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "fail to register pinctrl driver\n");
+
+	return pinctrl_enable(pctrl->pctl_dev);
+}
+EXPORT_SYMBOL_NS_GPL(zx_pinctrl_probe, "ZTE_PINCTRL");
+
+const struct pinctrl_ops zx_pinctrl_ops =3D {
+	.get_groups_count	=3D pinctrl_generic_get_group_count,
+	.get_group_name		=3D pinctrl_generic_get_group_name,
+	.get_group_pins		=3D pinctrl_generic_get_group_pins,
+	.dt_node_to_map		=3D pinctrl_generic_pinmux_dt_node_to_map,
+	.dt_free_map		=3D pinctrl_utils_free_map,
+};
+EXPORT_SYMBOL_NS_GPL(zx_pinctrl_ops, "ZTE_PINCTRL");
+
+const struct pinmux_ops zx_pinmux_ops =3D {
+	.get_functions_count =3D pinmux_generic_get_function_count,
+	.get_function_name =3D pinmux_generic_get_function_name,
+	.get_function_groups =3D pinmux_generic_get_function_groups,
+	.set_mux =3D zx_set_mux,
+};
+EXPORT_SYMBOL_NS_GPL(zx_pinmux_ops, "ZTE_PINCTRL");
+
+const struct pinconf_ops zx_pinconf_ops =3D {
+	.pin_config_set =3D zx_pin_config_validate_and_set,
+	.pin_config_get =3D zx_pin_config_get,
+	.pin_config_group_set =3D zx_pin_config_group_set,
+	.is_generic =3D true,
+};
+EXPORT_SYMBOL_NS_GPL(zx_pinconf_ops, "ZTE_PINCTRL");
+
+MODULE_AUTHOR("Stefan D=C3=B6singer <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx pinctrl driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pinctrl/zte/pinctrl-zx.h b/drivers/pinctrl/zte/pinctrl=
=2Dzx.h
new file mode 100644
index 000000000000..91719b25db60
=2D-- /dev/null
+++ b/drivers/pinctrl/zte/pinctrl-zx.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Stefan D=C3=B6singer
+ */
+
+#ifndef __PINCTRL_ZX_H
+#define __PINCTRL_ZX_H
+
+#include <linux/pinctrl/pinctrl.h>
+#include <linux/pinctrl/pinmux.h>
+#include <linux/pinctrl/pinconf.h>
+
+/**
+ * struct zx_pin_data - hardware per-pin data
+ * @aon_w: bit width within aon pinmux register, can be 0
+ * @aon_o: register offset within aon pinmux controller, ignored if aon_w =
=3D 0
+ * @aon_b: bit position within aon pinmux register, ignored if aon_w =3D 0
+ * @top_w: bit width within top pinmux register, can be 0
+ * @top_o: register offset within top pinmux controller, ignored if top_w =
=3D 0
+ * @top_b: bit position within top pinmux register, ignored if top_w =3D 0
+ * @pd_w: bit width within pd pinmux register, can be 0
+ * @pd_o: register offset within pd pinmux controller, ignored if pd_w =3D=
 0
+ * @pd_b: bit position within pd pinmux register, ignored if pd_w =3D 0
+ * @iocfg_w: bit width within the iocfg register. So far is never 0.
+ * @iocfg_o: register offset within the iocfg controller
+ * @iocfg_b: bit position within the iocfg controller register
+ */
+struct zx_pin_data {
+	u8 aon_w;
+	u8 aon_o;
+	u8 aon_b;
+	u8 top_w;
+	u8 top_o;
+	u8 top_b;
+	u8 pd_w;
+	u8 pd_o;
+	u8 pd_b;
+	u8 iocfg_w;
+	u8 iocfg_o;
+	u8 iocfg_b;
+};
+
+#define ZX_PIN(_idx, _name, _aon_w, _aon_o, _aon_b, _top_w, _top_o, _top_b=
, \
+	      _pd_w, _pd_o, _pd_b, _iocfg_w, _iocfg_o, _iocfg_b) \
+	      [_idx] =3D {_idx, _name, (void *)&(const struct zx_pin_data){ _aon_=
w, _aon_o, _aon_b, \
+		      _top_w, _top_o, _top_b, _pd_w, _pd_o, _pd_b, _iocfg_w, _iocfg_o, _=
iocfg_b }}
+
+#define ZTE_ZX_PINCTRL_HAS_AON		BIT(0)
+#define ZTE_ZX_PINCTRL_HAS_TOP		BIT(1)
+#define ZTE_ZX_PINCTRL_HAS_PD		BIT(2)
+#define ZTE_ZX_PINCTRL_HAS_IOCFG	BIT(3)
+
+struct zx_pinctrl_soc_info {
+	uint32_t flags;
+	size_t aon_offset;
+	size_t top_offset;
+	size_t pd_offset;
+	size_t iocfg_offset;
+	const struct pinctrl_desc *desc;
+};
+
+int zx_pinctrl_probe(struct platform_device *pdev);
+
+extern const struct pinctrl_ops zx_pinctrl_ops;
+extern const struct pinmux_ops zx_pinmux_ops;
+extern const struct pinconf_ops zx_pinconf_ops;
+
+#endif /* __PINCTRL_ZX_H */
diff --git a/drivers/pinctrl/zte/pinctrl-zx297520.c b/drivers/pinctrl/zte/p=
inctrl-zx297520.c
new file mode 100644
index 000000000000..1ad04ed4553d
=2D-- /dev/null
+++ b/drivers/pinctrl/zte/pinctrl-zx297520.c
@@ -0,0 +1,249 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2025 Stefan D=C3=B6singer
+ *
+ * This is the SoC-specific pinctrl data for ZTE zx297520v3. It defines th=
e locations of the pins
+ * in the controllers memory and binds to the two controllers' .compatibles
+ */
+
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_device.h>
+#include <linux/pinctrl/pinctrl.h>
+#include <linux/platform_device.h>
+
+#include "pinctrl-zx.h"
+
+MODULE_IMPORT_NS("ZTE_PINCTRL");
+
+static const struct pinctrl_pin_desc zx297520v3_pins[] =3D {
+	/* NAND:		    aon  */	 /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(0,   "pin000",	0,  0x0,  0,	1, 0x1c,  0,	 1, 0x00,  0,	 2,  0x0,  =
0),
+	ZX_PIN(1,   "pin001",	0,  0x0,  0,	1, 0x1c,  1,	 1, 0x00,  1,	 2,  0x0,  =
2),
+	ZX_PIN(2,   "pin002",	0,  0x0,  0,	1, 0x1c,  2,	 1, 0x00,  2,	 2,  0x0,  =
4),
+	ZX_PIN(3,   "pin003",	0,  0x0,  0,	1, 0x1c,  3,	 1, 0x00,  3,	 2,  0x0,  =
6),
+	ZX_PIN(4,   "pin004",	0,  0x0,  0,	1, 0x1c,  4,	 1, 0x00,  4,	 2,  0x0,  =
8),
+	ZX_PIN(5,   "pin005",	0,  0x0,  0,	1, 0x1c,  5,	 1, 0x00,  5,	 2,  0x0, 1=
0),
+	ZX_PIN(6,   "pin006",	0,  0x0,  0,	1, 0x1c,  6,	 1, 0x00,  6,	 2,  0x0, 1=
2),
+	ZX_PIN(7,   "pin007",	0,  0x0,  0,	1, 0x1c,  7,	 1, 0x00,  7,	 2,  0x0, 1=
4),
+	ZX_PIN(8,   "pin008",	0,  0x0,  0,	1, 0x1c,  8,	 1, 0x00,  8,	 2,  0x0, 1=
6),
+	ZX_PIN(9,   "pin009",	0,  0x0,  0,	1, 0x1c,  9,	 1, 0x00,  9,	 2,  0x0, 1=
8),
+	ZX_PIN(10,  "pin010",	0,  0x0,  0,	1, 0x1c, 10,	 1, 0x00, 10,	 2,  0x0, 2=
0),
+	ZX_PIN(11,  "pin011",	0,  0x0,  0,	1, 0x1c, 11,	 1, 0x00, 11,	 2,  0x0, 2=
2),
+	ZX_PIN(12,  "pin012",	0,  0x0,  0,	1, 0x1c, 12,	 1, 0x00, 12,	 2,  0x0, 2=
4),
+	ZX_PIN(13,  "pin013",	0,  0x0,  0,	1, 0x1c, 13,	 1, 0x00, 13,	 2,  0x0, 2=
6),
+	ZX_PIN(14,  "pin014",	0,  0x0,  0,	1, 0x1c, 14,	 1, 0x00, 14,	 2,  0x0, 2=
8),
+
+	/* CLKs:		    aon  */	 /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(15,  "pin015",	2,  0x0,  0,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 1=
0),
+	ZX_PIN(16,  "pin016",	2,  0x0,  2,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 1=
2),
+	ZX_PIN(17,  "pin017",	2,  0x0,  4,	1, 0x30,  0,	 2,  0x0, 15,	 2,  0x4, 1=
4),
+	ZX_PIN(18,  "pin018",	2,  0x0,  6,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 1=
6),
+	ZX_PIN(19,  "pin019",	0,  0x0,  0,	1, 0x1c, 15,	 0,  0x0,  0,	 8, 0x3c,  =
0),
+	ZX_PIN(20,  "pin020",	0,  0x0,  0,	1, 0x1c, 16,	 0,  0x0,  0,	 8, 0x3c,  =
0),
+	ZX_PIN(21,  "pin021",	2,  0x0,  8,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 1=
8),
+	ZX_PIN(22,  "pin022",	2,  0x0, 10,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 2=
0),
+	ZX_PIN(23,  "pin023",	2,  0x0, 12,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 2=
2),
+	ZX_PIN(24,  "pin024",	0,  0x0,  0,	0,  0x0,  0,	 0,  0x0,  0,	 2,  0x4, 2=
8),
+
+	/* SPI0:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(25,  "pin025",	0,  0x0,  0,	 1, 0x1c, 17,	 0,  0x0,  0,	 2,  0x8, =
 0),
+	ZX_PIN(26,  "pin026",	0,  0x0,  0,	 1, 0x1c, 18,	 0,  0x0,  0,	 2,  0x8, =
 2),
+	ZX_PIN(27,  "pin027",	0,  0x0,  0,	 1, 0x1c, 19,	 0,  0x0,  0,	 2,  0x8, =
 4),
+	ZX_PIN(28,  "pin028",	0,  0x0,  0,	 1, 0x1c, 20,	 0,  0x0,  0,	 2,  0x8, =
 6),
+
+	/* UARTs:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(29,  "pin029",	2,  0x0, 14,	 1, 0x20,  0,	 1,  0x4,  0,	 2,  0x8, =
10),
+	ZX_PIN(30,  "pin030",	2,  0x0, 16,	 1, 0x20,  1,	 1,  0x4,  1,	 2,  0x8, =
12),
+	ZX_PIN(31,  "pin031",	2,  0x0, 18,	 1, 0x20,  2,	 2,  0x4,  2,	 2,  0x8, =
14),
+	ZX_PIN(32,  "pin032",	2,  0x0, 20,	 1, 0x20,  3,	 2,  0x4,  4,	 2,  0x8, =
16),
+	ZX_PIN(33,  "pin033",	0,  0x0,  0,	 1, 0x20,  4,	 2,  0x4,  6,	 2,  0x8, =
18),
+	ZX_PIN(34,  "pin034",	0,  0x0,  0,	 1, 0x20,  5,	 2,  0x4,  8,	 2,  0x8, =
20),
+
+	/* I2S:			    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(35,  "pin035",	0,  0x0,  0,	 1, 0x20,  6,	 2,  0x4, 10,	 2,  0x8, =
22),
+	ZX_PIN(36,  "pin036",	0,  0x0,  0,	 1, 0x20,  7,	 2,  0x4, 12,	 2,  0x8, =
24),
+	ZX_PIN(37,  "pin037",	0,  0x0,  0,	 1, 0x20,  8,	 2,  0x4, 14,	 2,  0x8, =
26),
+	ZX_PIN(38,  "pin038",	0,  0x0,  0,	 1, 0x20,  9,	 2,  0x4, 16,	 2,  0x8, =
28),
+	ZX_PIN(39,  "pin039",	0,  0x0,  0,	 1, 0x20, 10,	 2,  0x4, 18,	 2,  0x8, =
30),
+	ZX_PIN(40,  "pin040",	0,  0x0,  0,	 1, 0x20, 11,	 2,  0x4, 20,	 2,  0xc, =
 0),
+	ZX_PIN(41,  "pin041",	0,  0x0,  0,	 1, 0x20, 12,	 2,  0x4, 22,	 2,  0xc, =
 2),
+	ZX_PIN(42,  "pin042",	0,  0x0,  0,	 1, 0x20, 13,	 2,  0x4, 24,	 2,  0xc, =
 4),
+
+	/* I2C:			    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(43,  "pin043",	2,  0x4,  0,	 0,  0x0,  0,	 0,  0x0,  0,	 2,  0xc, =
 6),
+	ZX_PIN(44,  "pin044",	2,  0x4,  2,	 0,  0x0,  0,	 0,  0x0,  0,	 2,  0xc, =
 8),
+	ZX_PIN(45,  "pin045",	0,  0x0,  0,	 1, 0x20, 14,	 0,  0x0,  0,	 2,  0xc, =
10),
+	ZX_PIN(46,  "pin046",	0,  0x0,  0,	 1, 0x20, 15,	 0,  0x0,  0,	 2,  0xc, =
12),
+
+	/* extint:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(47,  "pin047",	2,  0x4,  4,	 0,  0x0,  0,	 0,  0x0,  0,	 2,  0xc, =
14),
+	ZX_PIN(48,  "pin048",	2,  0x4,  6,	 0,  0x0,  0,	 0,  0x0,  0,	 2,  0xc, =
16),
+	ZX_PIN(49,  "pin049",	2,  0x4,  8,	 0,  0x0,  0,	 0,  0x0,  0,	 2,  0xc, =
18),
+	ZX_PIN(50,  "pin050",	2,  0x4, 10,	 1, 0x20, 16,	 0,  0x0,  0,	 2,  0xc, =
20),
+	ZX_PIN(51,  "pin051",	2,  0x4, 12,	 1, 0x20, 17,	 0,  0x0,  0,	 2,  0xc, =
22),
+	ZX_PIN(52,  "pin052",	2,  0x4, 14,	 1, 0x20, 18,	 0,  0x0,  0,	 2,  0xc, =
24),
+	ZX_PIN(53,  "pin053",	2,  0x4, 16,	 1, 0x20, 19,	 0,  0x0,  0,	 2,  0xc, =
26),
+	ZX_PIN(54,  "pin054",	2,  0x4, 18,	 1, 0x20, 20,	 0,  0x0,  0,	 2,  0xc, =
28),
+
+	/* RMII/MDIO:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(55,  "pin055",	0,  0x0,  0,	 1, 0x24,  0,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(56,  "pin056",	0,  0x0,  0,	 1, 0x24,  1,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(57,  "pin057",	0,  0x0,  0,	 1, 0x24,  2,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(58,  "pin058",	0,  0x0,  0,	 1, 0x24,  3,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(59,  "pin059",	0,  0x0,  0,	 1, 0x24,  4,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(60,  "pin060",	0,  0x0,  0,	 1, 0x24,  5,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(61,  "pin061",	0,  0x0,  0,	 1, 0x24,  6,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(62,  "pin062",	0,  0x0,  0,	 1, 0x24,  7,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(63,  "pin063",	0,  0x0,  0,	 1, 0x24,  8,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(64,  "pin064",	0,  0x0,  0,	 1, 0x24,  9,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+	ZX_PIN(65,  "pin065",	0,  0x0,  0,	 0,  0x0,  0,	 0,  0x0,  0,	 8, 0x3c, =
 0),
+
+	/* SDIO:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(66,  "pin066",	2,  0x8,  0,	 1, 0x24, 10,	 0,  0x0,  0,	 8, 0x10, =
 0),
+	ZX_PIN(67,  "pin067",	2,  0x8,  2,	 1, 0x24, 11,	 0,  0x0,  0,	 8, 0x10, =
 8),
+	ZX_PIN(68,  "pin068",	2,  0x8,  4,	 1, 0x24, 12,	 0,  0x0,  0,	 8, 0x10, =
16),
+	ZX_PIN(69,  "pin069",	2,  0x8,  6,	 1, 0x24, 13,	 0,  0x0,  0,	 8, 0x10, =
24),
+	ZX_PIN(70,  "pin070",	2,  0x8,  8,	 1, 0x24, 14,	 0,  0x0,  0,	 8, 0x14, =
 0),
+	ZX_PIN(71,  "pin071",	2,  0x8, 10,	 1, 0x24, 15,	 0,  0x0,  0,	 8, 0x14, =
 8),
+	ZX_PIN(72,  "pin072",	0,  0x0,  0,	 1, 0x24, 16,	 0,  0x0,  0,	 8, 0x14, =
16),
+	ZX_PIN(73,  "pin073",	2,  0x8, 12,	 1, 0x24, 17,	 2,  0x8,  0,	 8, 0x14, =
24),
+	ZX_PIN(74,  "pin074",	2,  0x8, 14,	 1, 0x24, 18,	 2,  0x8,  2,	 8, 0x18, =
 0),
+	ZX_PIN(75,  "pin075",	2,  0x8, 16,	 1, 0x24, 19,	 2,  0x8,  4,	 8, 0x18, =
 8),
+	ZX_PIN(76,  "pin076",	2,  0x8, 18,	 1, 0x24, 20,	 2,  0x8,  6,	 8, 0x18, =
16),
+	ZX_PIN(77,  "pin077",	2,  0x8, 20,	 1, 0x24, 21,	 2,  0x8,  8,	 8, 0x18, =
24),
+
+	/* JTAG:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(78,  "pin078",	2,  0xc,  0,	 1, 0x24, 22,	 2,  0xc,  0,	 2, 0x1c, =
 0),
+	ZX_PIN(79,  "pin079",	2,  0xc,  2,	 1, 0x24, 23,	 2,  0xc,  2,	 2, 0x1c, =
 2),
+	ZX_PIN(80,  "pin080",	2,  0xc,  4,	 1, 0x24, 24,	 2,  0xc,  4,	 2, 0x1c, =
 4),
+	ZX_PIN(81,  "pin081",	2,  0xc,  6,	 1, 0x24, 25,	 2,  0xc,  6,	 2, 0x1c, =
 6),
+	ZX_PIN(82,  "pin082",	2,  0xc,  8,	 1, 0x24, 26,	 2,  0xc,  8,	 2, 0x1c, =
 8),
+
+	/* KBD:			    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(83,  "pin083",	2,  0xc, 10,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x1c, =
10),
+	ZX_PIN(84,  "pin084",	2,  0xc, 12,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x1c, =
12),
+	/* FIXME: Double check aon. Note from previously:
+	 *
+	 * This is the wifi power on pin on at least some devices. It works regar=
dless of what
+	 * value I set for the AON mux, so I am not sure if the values here are c=
orrect.
+	 */
+	ZX_PIN(85,  "pin085",	2,  0xc, 14,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x1c, =
14),
+	ZX_PIN(86,  "pin086",	2,  0xc, 16,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x1c, =
16),
+
+	/* SPI:			    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(87,  "pin087",	0,  0x0,  0,	 1, 0x28,  0,	 0,  0x0,  0,	 2, 0x1c, =
18),
+	ZX_PIN(88,  "pin088",	0,  0x0,  0,	 1, 0x28,  1,	 0,  0x0,  0,	 2, 0x1c, =
20),
+	ZX_PIN(89,  "pin089",	0,  0x0,  0,	 1, 0x28,  2,	 0,  0x0,  0,	 2, 0x1c, =
22),
+	ZX_PIN(90,  "pin090",	0,  0x0,  0,	 1, 0x28,  3,	 1,  0xc, 10,	 2, 0x1c, =
24),
+	ZX_PIN(91,  "pin091",	0,  0x0,  0,	 1, 0x28,  4,	 0,  0x0,  0,	 2, 0x1c, =
26),
+	ZX_PIN(92,  "pin092",	0,  0x0,  0,	 1, 0x28,  5,	 0,  0x0,  0,	 2, 0x1c, =
28),
+
+	/* SPIFC:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(93,  "pin093",	0,  0x0,  0,	 1, 0x28,  6,	 0,  0x0,  0,	 2, 0x20, =
 0),
+	ZX_PIN(94,  "pin094",	0,  0x0,  0,	 1, 0x28,  7,	 0,  0x0,  0,	 2, 0x20, =
 2),
+	ZX_PIN(95,  "pin095",	0,  0x0,  0,	 1, 0x28,  8,	 0,  0x0,  0,	 2, 0x20, =
 4),
+	ZX_PIN(96,  "pin096",	0,  0x0,  0,	 1, 0x28,  9,	 0,  0x0,  0,	 2, 0x20, =
 6),
+	ZX_PIN(97,  "pin097",	0,  0x0,  0,	 1, 0x28, 10,	 0,  0x0,  0,	 2, 0x20, =
 8),
+	ZX_PIN(98,  "pin098",	0,  0x0,  0,	 1, 0x28, 11,	 0,  0x0,  0,	 2, 0x20, =
10),
+
+	/* LTE:			    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(99,  "pin099",	0,  0x0,  0,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x20, =
12),
+	ZX_PIN(100, "pin100",	0,  0x0,  0,	 1, 0x28, 12,	 0,  0x0,  0,	 2, 0x20, =
14),
+	ZX_PIN(101, "pin101",	0,  0x0,  0,	 1, 0x28, 13,	 0,  0x0,  0,	 2, 0x20, =
16),
+	ZX_PIN(102, "pin102",	0,  0x0,  0,	 1, 0x28, 14,	 0,  0x0,  0,	 2, 0x20, =
18),
+	ZX_PIN(103, "pin103",	0,  0x0,  0,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x20, =
20),
+	ZX_PIN(104, "pin104",	0,  0x0,  0,	 1, 0x28, 15,	10, 0x10,  0,	 2, 0x24, =
 0),
+	ZX_PIN(105, "pin105",	0,  0x0,  0,	 1, 0x28, 16,	10, 0x10, 10,	 2, 0x24, =
 2),
+	ZX_PIN(106, "pin106",	0,  0x0,  0,	 1, 0x28, 17,	10, 0x10, 20,	 2, 0x24, =
 4),
+	ZX_PIN(107, "pin107",	0,  0x0,  0,	 1, 0x28, 18,	10, 0x14,  0,	 2, 0x24, =
 6),
+	ZX_PIN(108, "pin108",	0,  0x0,  0,	 1, 0x28, 19,	10, 0x14, 10,	 2, 0x24, =
 8),
+	ZX_PIN(109, "pin109",	0,  0x0,  0,	 1, 0x28, 20,	10, 0x14, 20,	 2, 0x24, =
10),
+	ZX_PIN(110, "pin110",	0,  0x0,  0,	 1, 0x28, 21,	10, 0x18,  0,	 2, 0x24, =
12),
+	ZX_PIN(111, "pin111",	0,  0x0,  0,	 1, 0x28, 22,	10, 0x18, 10,	 2, 0x24, =
14),
+	ZX_PIN(112, "pin112",	0,  0x0,  0,	 1, 0x28, 23,	10, 0x18, 20,	 2, 0x24, =
16),
+	ZX_PIN(113, "pin113",	0,  0x0,  0,	 1, 0x28, 24,	10, 0x1c,  0,	 2, 0x24, =
18),
+	ZX_PIN(114, "pin114",	2,  0xc, 18,	 1, 0x28, 25,	10, 0x1c, 10,	 2, 0x24, =
20),
+	ZX_PIN(115, "pin115",	2,  0xc, 20,	 1, 0x28, 26,	10, 0x1c, 20,	 2, 0x24, =
22),
+
+	/* SIM0:		    aon  */	  /* top */	  /* pd */	 /* iocfg */
+	/* 116 (sim rst) shares the iocfg register with 117 (sim clk) */
+	ZX_PIN(116, "pin116",	2,  0xc, 22,	 0,  0x0,  0,	 0,  0x0,  0,	 8, 0x28, =
 0),
+	ZX_PIN(117, "pin117",	2,  0xc, 24,	 0,  0x0,  0,	 0,  0x0,  0,	 8, 0x28, =
 0),
+	ZX_PIN(118, "pin118",	2,  0xc, 26,	 0,  0x0,  0,	 0,  0x0,  0,	 8, 0x28, =
 8),
+
+	/* misc:      aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(119, "pin119",	2, 0x10,  0,	 1, 0x2c,  0,	 2, 0x28,  0,	 2, 0x2c, =
 0),
+	ZX_PIN(120, "pin120",	2, 0x10,  2,	 1, 0x2c,  1,	 2, 0x28,  2,	 2, 0x2c, =
 2),
+	ZX_PIN(121, "pin121",	2, 0x10,  4,	 1, 0x2c,  2,	 2, 0x28,  4,	 2, 0x2c, =
 4),
+	ZX_PIN(122, "pin122",	2, 0x10,  6,	 1, 0x2c,  3,	 2, 0x28,  6,	 2, 0x2c, =
 6),
+	ZX_PIN(123, "pin123",	2, 0x10,  8,	 1, 0x2c,  4,	 2, 0x28,  8,	 2, 0x2c, =
 8),
+	ZX_PIN(124, "pin124",	2, 0x10, 10,	 1, 0x2c,  5,	 0,  0x0,  0,	 2, 0x2c, =
10),
+	ZX_PIN(125, "pin125",	2, 0x10, 12,	 1, 0x2c,  6,	 0,  0x0,  0,	 2, 0x2c, =
12),
+	ZX_PIN(126, "pin126",	2, 0x10, 14,	 1, 0x2c,  7,	 0,  0x0,  0,	 2, 0x2c, =
14),
+	ZX_PIN(127, "pin127",	2, 0x10, 16,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
16),
+	ZX_PIN(128, "pin128",	2, 0x10, 18,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
18),
+	ZX_PIN(129, "pin129",	2, 0x10, 20,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
20),
+	ZX_PIN(130, "pin130",	2, 0x10, 22,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
22),
+	ZX_PIN(131, "pin131",	2, 0x10, 24,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
24),
+	ZX_PIN(132, "pin132",	2, 0x10, 26,	 0,  0x0,  0,	 0,  0x0,  0,	 2, 0x2c, =
26),
+
+	/* SIM1:      aon  */	  /* top */	  /* pd */	 /* iocfg */
+	ZX_PIN(133, "pin133",	2, 0x8, 22,	 1, 0x28, 27,	10, 0x20,  0,	 8, 0x40,  =
0),
+	ZX_PIN(134, "pin134",	2, 0x8, 24,	 1, 0x28, 28,	10, 0x20, 10,	 8, 0x40,  =
8),
+	ZX_PIN(135, "pin135",	2, 0x8, 26,	 1, 0x28, 29,	10, 0x20, 20,	 8, 0x40, 1=
6),
+};
+
+static const struct pinctrl_desc zx297520v3_pinctrl_desc =3D {
+	.name =3D "zx297520v3-pinctrl",
+	.pins =3D zx297520v3_pins,
+	.npins =3D ARRAY_SIZE(zx297520v3_pins),
+	.pctlops =3D &zx_pinctrl_ops,
+	.pmxops =3D &zx_pinmux_ops,
+	.confops =3D &zx_pinconf_ops,
+	.owner =3D THIS_MODULE,
+};
+
+static const struct zx_pinctrl_soc_info zx297520_pinctrl_info =3D {
+	.flags =3D ZTE_ZX_PINCTRL_HAS_AON | ZTE_ZX_PINCTRL_HAS_TOP | ZTE_ZX_PINCT=
RL_HAS_IOCFG,
+	.aon_offset =3D 0x0,
+	.top_offset =3D 0x0,
+	.iocfg_offset =3D 0x800,
+	.desc =3D &zx297520v3_pinctrl_desc,
+};
+
+static const struct pinctrl_desc zx297520v3_pd_desc =3D {
+	.name =3D "zx297520v3-pdmux",
+	.pins =3D zx297520v3_pins,
+	.npins =3D ARRAY_SIZE(zx297520v3_pins),
+	.pctlops =3D &zx_pinctrl_ops,
+	.pmxops =3D &zx_pinmux_ops,
+	.owner =3D THIS_MODULE,
+};
+
+static const struct zx_pinctrl_soc_info zx297520_pd_info =3D {
+	.flags =3D ZTE_ZX_PINCTRL_HAS_PD,
+	.pd_offset =3D 0x0,
+	.desc =3D &zx297520v3_pd_desc,
+};
+
+static const struct of_device_id zx297520_pinctrl_match[] =3D {
+	{ .compatible =3D "zte,zx297520v3-pinctrl", .data =3D &zx297520_pinctrl_i=
nfo},
+	{ .compatible =3D "zte,zx297520v3-pdmux", .data =3D &zx297520_pd_info},
+	{}
+};
+MODULE_DEVICE_TABLE(of, zx297520_pinctrl_match);
+
+static struct platform_driver zx297520_pinctrl_driver =3D {
+	.probe  =3D zx_pinctrl_probe,
+	.driver =3D {
+		.name =3D "zx297520v3-pinctrl",
+		.of_match_table =3D zx297520_pinctrl_match,
+	},
+};
+module_platform_driver(zx297520_pinctrl_driver);
+
+MODULE_AUTHOR("Stefan D=C3=B6singer <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx297520v3 pinctrl driver");
+MODULE_LICENSE("GPL");
=2D-=20
2.56.1


--nextPartCQBaAPgxTPeuuqP77agAQQ--

--nextPartFCwwHz4SRhONU6O2UWR3tA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsi7kAbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiyjYP/3wIoaNz4o3duDl5kbxw
KvLhBSCPQXK4uKBmk5BA722Ootn4GhhbdAifOGddl/IHqwpLsf57QLGPGsY15sUK
QyJXE7pq0mpiAFX9pcaq3sToslDtn/nX9nhAPkv1ImFGOCNfCFk83DqnnN4aKbTY
3FLh1oJLc5nnKxhZDr503FSePggjGfJLc9fxCA/bIpYzhpTk0Vf0ZXh8z0IP+20S
x8afl6e7fCBXGCXJOu+hyIRnadLh0Mjm+cO4rBiuC/vxL9kFntJNSrY/q4gTDoqy
IdyqAmXZCnUZZsIT/aRP3T/7vghJn0o2nibTEI/0ptokv1eIIkqoCfHNU9OrXYFy
5yCD2dFLF47Gwxrdxyd/YxFQyz7cAefCEbJqcebotELcsMjbxsJ3au13m56xjhtm
4dQ1p3uknssxUV3VCp9v6tW5QbE+ujdMSJ+tcs5VNcC6j4ZDOoXrbWjGsBdWQoDi
JTOI9rnwQy2EUfyjiIaPABDDt4GdEXvnoNcY56spwlHk8lqLdKjkz9Od3QtHAqSk
HpU7eCb3+NuJor5BBQL5Xmq73kaS19mIvQqv05X6HhukzUAorUlpZ6A4MWYJdSo9
RPgRnizjPZWyLAFhF3DzOlllH2Y2WW99JWP9ekPjPE3H7F3uSMbxvfm75LTXHIdz
f94F3C/DSaKDhUakokBxIqSJ
=Eu4S
-----END PGP SIGNATURE-----

--nextPartFCwwHz4SRhONU6O2UWR3tA--




