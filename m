Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83221606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yKA5pAI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Huem6QQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=; b=1yKA5pAIJ5JYcy
	C5RtBtZX4Ka7L9kjRgctE/1z1F+yVlga2L8SZGmMTzT8QJ3cURyIk2nNFSGMSpfTVWVBf9ut/p02Z
	Dm0JvQk5rOyefBwZAauuglUZH/CLIkWENsKW5bo7D1SAsaOSXzJdwHYYTP+Uev3QzU4p1WQFWlfop
	AsEcnm3s8tnHh47PBheSOoG7Om2n0dPHmFnIdjTZr63LkLahPfW+b+QcggGURGtf+IotJo20UR7r7
	19f7ZTuNuUsLnYUuHE2Ci2esZXt2/NYWkfgxPPOXXjsGjaKhspYkTzQb1MK+UxZ+EN7sx4X1b1WXm
	b2Bv7d4/L6hJYndgjREw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNG-0000000D9fl-1wPG;
	Wed, 16 Dec 2026 09:32:38 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlN8-0000000D9dU-2SQf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:32:31 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1067010f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413549; x=1798018349; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=Huem6QQRyr4QzB2RpczRPzJ7sqEOELI3CUW/6TErtSszr3LzRnFQ5I1ZoD6N1YW8Ef
         hKM4rFL2ycK7UeM63Jb407iaspx3ANU7rUnEQ/IMlHYtlOonVl8Ke9zSG3crM0P1p2Yd
         GoJZh0BzRsUhRr7DtPCgJdnBA2UEZW/xApCHZ1HvxqVqCzvC/48uvG3p56tZn+ojFwhM
         8hPYryqUvpkZvUh11O2mqQQxO/M9J/YSWqvnei0nEYaZ3N0JF9OJ2PmxbGHg2nhlazzK
         sOegklJSpDFLs8ebgzTKWTIBLZJa8kNLWgNAF05yhnKLLqlpFsVX1mT1loMtX/02TfkC
         sIlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413549; x=1798018349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=j4dJ/hGFm7OAXy9+LCgc3IsGnOhBwhJ2u+GrlADHk+YpfJxTbmcQw5tmZ0pG+sZlWV
         XASYfRlCwHlCVGJNBiQrr5hPPyBiIGb3u1AF4k1VEEYiEmzlEP3cckHop8kH5CaxHuSv
         avoYuIrAlcpgknc1Fz5X3bcofNpfGraCJaC1RHR8OZj/ut1Y/NvMnpFMYIVE7XCb+fc5
         NqavnLrYuzjwIOjhsObB44n845ymgqmv0FgHb77LkFMnxfsdUnVz3kX64QHAAr3TtjmM
         DdAF3VxEPtU4yNmt3P/T/v7bISp374CaBqlOLQ6PC1y3hkH/V8oUZV0RFe7NgINPfXx3
         5qxg==
X-Forwarded-Encrypted: i=1; AL+hErFHjullnzwTyqUAZG9QtSZRrzJruIEvI69c/nsNIlMlgyZ9A3dZQMklON2dN74Yj3yC+VfnFKQuReeT40I/j2Ql@lists.infradead.org
X-Gm-Message-State: AB4q+uGCfL56Knzv9rWRmIk5SJiMBGELKhos25x3G7PJMkyxofBx26MD
	8UiwNq3tjKx8XBwJmHX48emddO9lpgv91eCnbxIbAWBN/78XDclKYSjN
X-Gm-Gg: AZFdTZchs91vGvct0H2xXh4L3ogY3H0ZdF2Hc+/cHq8IjMorZLgfgwhrFW38Wo58nvl
	S0iNjbKrrD7HxKXLv0YxSiE4fM4YvvP7Sj6cM6jBYsqSHfRgH3I4dPpqpUlYJN/1Cti1iInph89
	XOlS+HfSP6vt1SO2DXSH+5cOoY+RnKDTDd1aOy15lXfSUnRUegviCcOEYDCt1NMSA67qyjCLIlx
	6LZE50lkCqbRj2IKpmkUmA9Ye/ZGydl7b52uSveDFs3qGRFsMPnzVG6dBkn5wOiqNWknA5vnM0c
	Kobteh83NbRhX9ekIK+M3RwdnvY5Fl57w70VhpcEYKfZIeeFDKVKJCwwXdoUHrEVdtUlPwb/XtK
	3zahdAQA70qVY6Q9rKFBWkT88wv4OKLDRB6HhWfnxdo4DqETkJ2TRsrg46HCL66OmFvKOURQGKA
	G95QndumkDKxvKuSnzcoE5Qul/FeM6UcVJnHeFaUqZa2biCSKXcOgqV94lofQyj54oweq377irY
	Nws77Key4laO8urm93Nhsl3V+21twIsEsHUI2E9Q/1OlTH4OdmSr2mOKXAgp9YHgCGel7uzuERi
	IUF8+J6mr+lZeJgOyMuWYSnWPmuNXjl/Tr824pe5BIYbVYwABR4qAXig3qMlmICsspsKgqMLmo8
	=
X-Received: by 2002:a05:600c:c166:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9368c058mr33670505e9.3.1797413548765;
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Wed, 16 Dec 2026 10:32:23 +0100
Message-ID: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013230_651008_F8B0B763 
X-CRM114-Status: GOOD (  19.00  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.
Mode 0 gives the pads back to the GPIO controller, so it has no group.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio and
sstar,ssd20xd-timer. The SSD201 and SSD202D report the same chip ID
and differ in the DRAM in the package (64 MB of DDR2 and 128 MB of
DDR3). Their device trees already share one dtsi, so a compatible per
SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the file to the ARM/MStar entry of MAINTAINERS.
- Explain mode 0 and the family compatible in the commit message.

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index d8493a7a2c692..52b064c9bcc18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3331,6 +3331,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0


