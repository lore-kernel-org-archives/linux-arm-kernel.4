Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171F606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQUS3Nja;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmHV5bIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=; b=hQUS3NjaRq3nPH7yQbYFugGBcS
	Qy1XlUZTJih4cslp3FulFkIFOZg+E4/kx5h5G5rLH3u4AY0KoaaKo4juRm9Q6utRO2uR+0+peSKML
	Nom2w09Ygo1kpC0mZwV3AtiKZ2VTOVIyq/y7IG7q9BCaI0E1SBPamUQ4D0pDOLy0wuV+RiNvA7FbD
	zAfHpdduBlQM8Nkcg03ql/beWVLC8DTg/lseAgL8W+YdCgxw9KOtjx+3AP1fEyRIgyFyvUkTfP5Fd
	0HA32tkUN8FZHsNEoauO27+7aI9/P7yN029j1uhVVin36o+1Pim+9Cg2XHw71NOSzETYyjNJYUgn7
	6jiYKbSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwn-00000005ltv-29mR;
	Sun, 20 Dec 2026 07:03:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwN-00000005lfV-47Ep
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 07:02:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A2FE8416AD;
	Sun, 20 Dec 2026 07:02:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750163;
	b=CxfJbv4bQwA+VcZDXaXCixHctwReTKEOYwMw6tOGqeQrgU1nYjR171HFXSCf0Q18TYk6
	 wKo3vg39yUl+zKu/j3BYxZKq2+89uLHL2aVI+UQjvHj6AGp/B1YhmW/OXRJQ7hawRAig4
	 6e4k4MqKzOXJnFM5VYJBJfBiajm8Bs7ggd46xpQKGaAhhJggCrSGsCmsZCDy6aKaVqnQM
	 FD7s5r9OhHBIl4Z819yW6PbtzY7V6xc8horpe6imQ28p7nl56ofhBEk/YBZ9iN8GYHxeU
	 7HoYMhrLP3Wdg99/B7KsSPkl3BKysg52wS8x2vAbHpb9pE2KJJK1HRNQ/rtN25ONymA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750163;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=;
	b=g8xCXrBpk4HC23QKO5XRm7x3PHZRaYfniI3NcRbuio8cyxUrMXcYbJseaTEnuDAzT5u+
	 V+wSkDkCoNKMLAKmY8susL6jgzH8rdSTI45OslXAdMopjVUE/ZjPCPNMB/Rf8JqS/HY9C
	 TeqywIFC6fg0+yj6nm4uv/0aG7Zp+5P01RFiXMV67e4kO9YOS4GnDFEn2BjoYBfYkcoNU
	 gqRfm3+WOOqk3LefeOFXBpQXD5qTq+uaxRtA9gGCRO81P6CROsB9RPnRJ37t4G8U/MI1F
	 uMRdsngIxqo2so8WyLUivJr0N8E9s7lbQ/Ur7HyuRHF5RQX+rtWvH4jvssB/jJnqpJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0F8F1F000E7;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750163;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WmHV5bIwvJH7to6zQoDLPaGyNQJhvVbe9VNxGsn+Aee8g+Aa6ntj4dJ1e+uEbmkqx
	 mLgK9cGczRFUExPTdEfPImPJt0Jn9tzJ8Q15tIBSZAQRMYHfT3PuT44lTMI+ntZX19
	 5y5defXaDRdv7NBDwvduB+k8fZL4JZyx7LxWUxQEZXToy/f/4U30iBK/DeY4aX2CYR
	 61el2vlv7liSYtEIOF7mnvZ7oxLPn2GQ0UWCm1Wv/hmE0kP4jRq0KQF9ZlUO70JWmC
	 QPKBVNMYETuFCGoPUBoGwyBDszod0o66DV3fMC4wWtTq0kNsDSiy+LUObnyck2I90a
	 3gm+CbNNrTUvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 084B055B6E;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:35 +0900
Subject: [PATCH RFC v4 05/13] dt-bindings: timer: add SiRF AT550 system
 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-at550-rfc-v1-v4-5-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2417;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=5gGQGTX3cM+T0BMuz1s2NpjICGlgOs+GfmuaL+bCzNQ=;
 b=6xivNbe8TSgoKGo6yIzrCbnPbuLfaAyP9l3X9AqWS5ATU1KDBtOX81BnqaBqO5ROHJG7AO3LX
 ApWZ1BDRMmgBTo4LTjfNA0kauMMsI119IR6jaSQf/FyWVrfW7mMqqc2
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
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
Reply-To: yogo.0917.sabu@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Document the Devicetree binding for the SiRF AT550 64-bit free-running
system counter and six match channels.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../bindings/timer/sirf,at550-timer.yaml           | 51 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
new file mode 100644
index 000000000..48a8895cd
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/sirf,at550-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 system timer
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+description:
+  A 64-bit free-running system counter with six 32-bit match channels and an
+  internal clock divider. Match channel 5 can also operate as a watchdog timer.
+
+properties:
+  compatible:
+    const: sirf,at550-timer
+  reg:
+    maxItems: 1
+  clocks:
+    maxItems: 1
+  interrupts:
+    minItems: 1
+    items:
+      - description: Match channel 0 interrupt
+      - description: Match channel 1 interrupt
+      - description: Match channel 2 interrupt
+      - description: Match channel 3 interrupt
+      - description: Match channel 4 interrupt
+      - description: Match channel 5 interrupt
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    timer@90050000 {
+        compatible = "sirf,at550-timer";
+        reg = <0x90050000 0x1000>;
+        clocks = <&counter_clk>;
+        interrupt-parent = <&intc>;
+        interrupts = <0>;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 354466e29..3c5a814f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25852,6 +25852,7 @@ M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
+F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	drivers/irqchip/irq-at550.c
 
 SIS 190 ETHERNET DRIVER

-- 
2.56.1



