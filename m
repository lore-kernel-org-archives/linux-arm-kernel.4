Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D777606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=etdxE97p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2rwff8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=; b=etdxE97pACgEEV
	FG7mupS0B3MwDS3sXsk8wZjyW0DQUO6BwX3m4/g1DV2oJod0xLanGSazBzrSXk9GY+d3LH2t29KOm
	XsT78NcwWkpQKn22Ntnsiw2D5C+2LosTceAeYQdvb7wZhWj9DpN6XuNa+0tWpCt1yLnBOu8H555nx
	Q8IJEloc5meHg70B4NBpOw0cKAKnIiJfVds1SBujuxBBTuKkWdg4yUwOCRR2Qc0e48VyO9FAluGap
	s6PwO82v6zo0KwBn4ZQ5wTrp91SXKEXt9lF4nFBVo1KkIjJa9hmMpADXbV0gx3mr1W4Td06iInG6a
	nSUwblkxxa/uoRMizMpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCMs-0000000B8R9-1Rr1;
	Wed, 09 Dec 2026 07:45:38 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCMA-0000000B8Lq-18kl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:45:27 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5751755ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 23:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802293; x=1797407093; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=vG2rwff8FF1t34QrxAuV7O5YPE17hQttTwRskDsWMEUo9uZf+xEZTTy3ejJ0otSSFU
         g+5YKv9gbHsUAIADbsLN3jrt4LzYHXB9Jy/7rhedimkgLxzYiDS7xAR3iOQ3EYGN3Zh7
         pFFA/EuerrRFDGkHXfueUHIu2W4Ta5cD4H2rvF5teQqUV6Ey0ob4jpsK9WxsvN++UdwD
         0BicagOYxky8xfnPznGsCZdZ76NIAt7syz/qh8T8VtxqpGf8WAZ3XuQxIcDb+Hj2Lbk8
         OxwNuNxb+ALem9ysBBZdyJfUBHClLJVJlkr4p/m4MRryOfi3ZJShMOOlSbNfe2IcbvvV
         v7iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802293; x=1797407093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=sh3Ew/mcY7hIOvD9DDCRx2TVZlEuyChR1wlsB4tOK8M/3WPaeiH8p9GpNsPmRE7GCO
         7sVyoQ7FHmjpDUs3SjA7pEyWeg+lnXrT4UEWr8OJOOnj8uoPhbyVbglp3lmPBDmPws85
         DxWWSX794VmupJjGyC8k7z6k+7Axl290v0Hk8vO8hbEaDol706vBc9Nn8lhW+TQ97wEk
         2mvPEnYW3RfV8oWCtis1vM4lUxJOvo5kOKWmM7Z1qHVFSokZGdOi3SmsbDkeSH+i4+VC
         DxT6L5WCtI95/NXObaXU0N3/dMrDJFsfdKmC5VdXd0qiZj2/W8L8gtJl10X3RXwzwb5Y
         2pAQ==
X-Forwarded-Encrypted: i=1; AL+hErHSods5CvH/Aufv8qDj6UecY4LSpI2DrChNuXhxm053xRPHBcZGofIp6lrAFEyX2NbWjq/Fjs8+ql0JJoKVhNR8@lists.infradead.org
X-Gm-Message-State: AB4q+uE3/vJQQR6xFMIgCYPiVkZOISKXuj50RHtANgExXnhr7e8aMqDI
	K2vPUfY/dzz2zALX6D2OWuLejel6u2E0p9qJ7Q58AMv5XhWm0c1JOjQU
X-Gm-Gg: AZFdTZceEBLbps2q/PPFoRuCoasr2OU/Td2qs/yc1KR6DYZ+Imwprx/whySlKdDXmbZ
	8y2I4MYUljJdJtqFz6TxRFWs26KawE/MMkoIU9+8PwMKnWGACo2txbS0WCLl2DYqigYIc8oUjxT
	SHUJoNZrAnNQ6ut/zQXaYOyctxYXSI+VQ8f9dnOtJXmvbiDiVZ+2QH1mhlGv5r5BCLdMPdKery3
	FEHMTbg6w3cn529Dy1N5alqYwU6agzjEntxqR7Tp4NhkiITcxrL7VB0cAHA04oKaidU51Ps21tx
	1bG+ca5KgZDVHHPBS4k3l/yAFO1SvOxywCWH/jVY++ia/qEW2LI30lh27eVRzqKEb0dD5BPk7/a
	m4qNIFXblw/a0lXe1bblkBvDgerGb8nm+hT+EiAnJcb39VSSzoYMq1kUkXUTIsREDG2w9lFC1GA
	vfCL+bdG1gPvesa518oEXBYpd12pFwjIP0YFOtzxezABQK2o7z8cwhGNfzYx2qP9i+rK/X6JfNZ
	tYfcnFWV5pzX3p8MplMwDY0OT5gZEP3Upf1To1FjKmFF/KawcSPZp2pesDOAkRPzNUaFe0k47zX
	3E80Sc9/28wxiqavPS4J6LMvqK1YUmMU4kdlPGlEt4EWELesnSorSH09PCtONIHhiVb9eDXlUuz
	uTA6YCXGgzrs=
X-Received: by 2002:a17:903:906:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f42c53ab42mr23777765ad.45.1796802293206;
        Tue, 08 Dec 2026 23:44:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:52 -0800 (PST)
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
Subject: [PATCH v13 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:39 +0800
Message-Id: <20261209074441.2726458-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_234454_342271_43D9F5A6 
X-CRM114-Status: GOOD (  13.35  )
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


