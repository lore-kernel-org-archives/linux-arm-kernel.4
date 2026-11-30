Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4045C606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=akNUWINB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dkzz+C6U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=; b=akNUWINBEowqBp
	rzmaZ9NQn6Gq5I8B4iiP5KtsuGk15hlEd+hKmMeiFdjXX+5VAqE4TFx5uRCHqS10g/l5X3QrxBVHi
	h49cwoNaPuZ83ec/g/uPRc2vYlNKMKdyq47/B85dVgMfIUWi03B2p7hlnIWbCULWaCHAUFPvCJhxZ
	xa5nEwiIzdACWIu0nYjr7TDK73rI3FHbn/Rm1QAhzh/rus6q7iStprIXBCy2xgB43syGcctpV679r
	jeCT0QinqM8JNdLTvNQlHNFDYvF8LTy4Ol/yStzuzWeZhXeVGvmXay1eWI+B6Gy1hOPPlywvD5Pse
	uRdFEJNt0mf0jIwd3BPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs07-000000035cE-1WBX;
	Mon, 30 Nov 2026 03:24:23 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrzw-000000035Wk-1YQ1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:24:13 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5138323a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 19:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009051; x=1796613851; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=Dkzz+C6UEHACuNKtEwVfdRZBLdJf1xEWE49qm6x/pK1JZmo61iljTMBT1mq0cs1fkF
         S51ZXB83/VOy4takAlMAiAsINJHuDu9/f+Salh7N4XqM/DgAcDo7ZOBSkSHl+qLSTB4Z
         kztsY2qLTPGNtEe8I/TymQE+3Qw8COn5PQ0kYkvHyGzkuZXNu+xyaS+6YHfD87T2Lnzb
         0LrwHm3SWheH10IDiEysq9x2xOo4cLB5PhnMNGfwNwlCFhMJyPBzZ9JKspP4rMuW35zl
         zZ6FfsBbU3RpzYF0LXFiPm1TNAyb5YTGNP+gq0PjvyHwROCf385f1sp1MOhiadDmDWYz
         zG+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009051; x=1796613851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=jXfaU+nteCtMahTMnvNNRljLSKKQWt9wbfQDLq4BfyKpDOdq5nABlN0OSw6NBChnhI
         TqQ+GzUm0c/LO6p+pHfz1SMt9SO0WzVaQGV9Z89pfHYv6CekdoSMz0+vwnL12/HNp/Io
         9QM1yMIhJQosWvdaLuE5yPWeyGUKvKxc3YZxv0IuIladQ3tYEGexUfIcS3Verrv+BJs9
         L8N4FlFGwCqi6KrAGW+89WwLs0oPDUAVZSXqLiZ+OxPE66Zf195AqLIN4NxEf9qnOEbq
         U7Qal9nuJUIlqv6jgqOCSY9Algqp1TyWuBl33w98qKevvHF/tjEzXUjTQxesCanoyGy+
         iOVw==
X-Forwarded-Encrypted: i=1; AL+hErH45iFrM5EoxtuZKgXsxt8EIDy2i3EQ9dql4Psk8Jr40MtDnU+GGwefUgRQ1FSlOh9NBIlmpgG7ogD1Ag6bc5L/@lists.infradead.org
X-Gm-Message-State: APuU4Z/FhvscjGOmDVDVK2GhTO+fHLjRQkix7/i1qS851ohAnX2jnKm/
	TiUTfkLTV/1/3+4yQd1z3oBGkiH8l3Y+coE4ECsCJv8JBn7Y+cdolI6y
X-Gm-Gg: AZFdTZeSD+gsMf9P8JwjVde/7MJ35Nj38lvdxUsObrrWV1iDaRzKuJnhjc59snWp4Yn
	trqMUcKdTNtDqtIYNbICztS1gh61ohCtfcXKfq/XZ/RhlF7p1tb6PkU2LJhvRhsMPOgrVn2wEc8
	Eehfcqs+id3vz73uVYu1GjVEUa31+MmO2OGOINPGpTBU2zffk064IwhHFkvzNZoJZRdlHxqnEqx
	3esuHC85BTyqPWA+sGZ2w9AvTOO3nj6JWfkm0U+r0xdBwgYXDMhgW/40tQF5OGmAhcfvkgke8kx
	vIadPAYNIPxN6T9593W3S2F/lgYj5OG5Y9xUa+R7+xjnzOgwBxaLXBHUpFyHG8YboHN8uvCBBPH
	bGaI4Mm4dns4bDVPua4XfE3wb9Ldkh+bHQHUYe7o/3IVypVRpm5Fo9FD7ujsXqNpUt15HMmH9nP
	/ZcLkIIVPVYGXGAQj0uxaIPPJUbSi8EwWYN9wDKIswnfJqqsEg/JlwcjGqI/O37s9L/ZU1TvoOJ
	NKbyk6bdDJKUp9zW760tp/n0s1t3Qg+w2FcLDD73qg8PQPL0Av2AiPfinm47mGlFJ76laP9cHNE
	772DWMxug7Mt7kfcfVd0X4iZE7J0LmuAXOpAyqWtLuyMnqpRKCOs7++E76pofBNo9lnTbR8AcLp
	8DEu+7j/X2x0=
X-Received: by 2002:a17:90b:4a48:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b41c7b60b5mr29738962a91.6.1796009051375;
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH RESEND v12 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:44 +0800
Message-Id: <20261130032346.1720769-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_192412_426143_06411C57 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree binding documentation for the I2C controller
found in the Nuvoton MA35D1 SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
new file mode 100644
index 000000000000..0713e1c1ecb8
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nuvoton,ma35d1-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 I2C Controller
+
+maintainers:
+  - Zi-Yu Chen <zychennvt@gmail.com>
+
+description:
+  The Nuvoton MA35D1 I2C controller supports controller and optional target mode.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-i2c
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
+  clock-frequency:
+    description:
+      Desired I2C bus clock frequency in Hz. The absence of this property
+      indicates the default frequency 100 kHz.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    i2c0: i2c@40800000 {
+      compatible = "nuvoton,ma35d1-i2c";
+      reg = <0x40800000 0x1000>;
+      interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&clk I2C0_GATE>;
+      clock-frequency = <100000>;
+      resets = <&sys MA35D1_RESET_I2C0>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+    };
-- 
2.34.1


