Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sx3clEy+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bzTS8nRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=; b=Sx3clEy+ZCTKOX
	UwKZEOuppGke+5eMOsOUhx4sv95E7oTS2KlxdIVGC4sqHbajzeY3bFFoqde73j29zasfNnj6HP7rI
	PxMw5A8x6W0IJjys2XT8iNRYo862EurDqluH5o+AyOQIqZYmbu5qoVcKk5aIEwIrd2+CY0SzuM6oS
	DZbTLcBfQOs/X8sV7bpHZZQahbH36/b+iVPsOFUY9g4r50MP4tUMOzrVHCFcbWXpoyTAkzSKwyqix
	NfKOWTO3EjqN28Krbmjamqo/FkFfwJFmI6Z3CyzyW4OersxSvYPv6EuXY2dew5JV+Qog1Zf2yqodK
	x/K2pGZBya4WE1nSO60Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqQ-00000000L3N-19vY;
	Thu, 17 Dec 2026 20:12:54 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqN-00000000L2O-30M2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:12:53 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11852795e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538370; x=1798143170; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=;
        b=bzTS8nRxRKoGRgtVOb5gNnwiR2s08s3sSO4UWEVxUK+D0ozoK0wbPJLbITpRSk2n4e
         HNN5VpYgHbqER3Qb7QUa1XG8FGvRE20goBPIoOTJ+kIOv+hZ0OxETZeLWwdFOWrYXt0H
         h2YHRd56vD7nuBHrevcgPJkfsZQfhoQeGffaes7SKqH8tVs4LPyhbKbtybMHskuRRoGQ
         VYxZ79AW6vU8m+mDDS1wU7/H72w0bY40yWeVH9LCCa2o/GkWRKfZM57ZrpGGOGkbOK8o
         0hzzb9G98g3x4kdpsZr4+TuMXS7fX5+f2cnYdDVt1+Y3tJB0EqSQoZNWfDsAAPSXFsZz
         S/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538370; x=1798143170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=;
        b=ISIvD2lZS/eP3qqeAFNKo1w6zNTqW2dYnoeKHuugmVRC7LfXjpy8S8samvgPXHdh1Z
         aAaPvsAX9sFmnFEKetopKLQjRc20u0NwWZmF5Qu/9q/4jZmv2dIz8w+HhflfEYWUsrNe
         eD+KoUWMt6HEshvqSUzmerfg0ipb6hJwI2FNzyxmNQDVtJ6ZxxyLZmEGLQazYC/49tHJ
         iQ5E+XomppYNrw1OX7YNYbbRV9Qb4Mv6Y/gLRtKmBHGe9MPqXr5blwItn2b8/VRRvDL2
         zmGCa9V0tp+aUcrWSok1IOOuNh6qKzbEGdRuj8wKNVcrLuIWICZz/Yjms7fH5nqFvuiR
         aGvQ==
X-Forwarded-Encrypted: i=1; AL+hErH3ImCwhVsWrADZoMkHqkzWWCWjFxxUj+DeTHsUGTiwisg+5CUCtZFyJNJpV1V0jIQX+4IAIB+IAe3id6lLzud6@lists.infradead.org
X-Gm-Message-State: AB4q+uFvnmlkwjEvdXrevu8on2DKPeXS0/X+psfOJ+tvxbcsf+pq2ThY
	V/lYsqAxj8bseVOthaQ/DXj0fdkbXO/VjInB+8xXPbujoZmyApRX+WBgyXeYN3z96Zlm33Ux8o1
	/UbgB
X-Gm-Gg: AZFdTZdkpdGYM7D9+0ium95qkSflb8NVEhBJtgZgTIswLtTRxEt91Lode6UwzWOroQn
	qgAUa+s7L7+V6hACqVDIu0XOZDo24lFA4GnWbhZOXAVlT1xfNDQtrK80cZXtI/ZTsv85NYoMISq
	YR+FgKP6h7BP/Y1pGAzEEa8FKt9w99sTCfELHMu/lHJ+Dux37FbAhO0pfBRxThDj0RzPHEZNbt6
	Uaj7pNlS6x7Dz/S/CRvsywUrmaiNojL/epfpCGS+YgLS/GvH9rmPS+uODZfiiiw1TLveE9syV29
	LSqIOxKfZvjDMvF/GCxMePG4PTwR0/HGS2DpxWUDNNRxrZMxp4OF9h3soMjHmthFaJ9Y5XYRlLK
	RPLKxjyB6NJYREaAKkgZuaHkqiyjP1ENirhBZO94tEZJ8hGIcjkp/M+IL2z5F/Bu3nnnCYBYhnl
	0YdNNrfQIl9mGxyD3cWozLeoHVVlVyOVL54pNY2QvFp89Gwginb2byY/6tlCndYK46e6Y584Hud
	wv7sD2uvvF2r3CbZ3zwvHRja4KoMfjdwtuAlDVfeGkQmjd/vxAgp7nOcfxJ9N17wIzyT0D2D50B
	6xPK4zYGTBivucUXNIcn510axG7Tjjgh/bAqLSGpPeIE0Q3DLBjYEkirSmojlb3NqEZioIi8WYh
	FBCpfNPyPF801XYU=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr49014315e9.18.1797538369947;
        Thu, 17 Dec 2026 12:12:49 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm207289435e9.4.2026.12.17.12.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:49 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:42 +0100
Subject: [PATCH 1/3] arm64: dts: allwinner: sun60i-a733: add dma support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8223; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=jQzCciC75b5VOcHhMqqyDL4JnLcEUdMdsZwWI1rNpGc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbFk1iOHNFgTZeezxd3co8kz5vVM1x2bn2xIpHb8
 NezH/XzO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRd8qMDPOaH3rfLEvSuFPa
 sdfvdKaxuWjd6nldTWvK/fw+vGYVT2JkeNSc99RHwWBH9NyJWeICj13XrLp1OGRLvYiigkOxBYM
 FKwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_121251_807257_321FFFBD 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the main DMA controller and the request lines of the UART
and I2C controllers.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e2222379765c..108eb3103109 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -223,6 +223,8 @@ uart0: serial@2500000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART0>;
 			resets = <&ccu RST_BUS_UART0>;
+			dmas = <&dma 14>, <&dma 14>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -235,6 +237,8 @@ uart1: serial@2501000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART1>;
 			resets = <&ccu RST_BUS_UART1>;
+			dmas = <&dma 15>, <&dma 15>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -247,6 +251,8 @@ uart2: serial@2502000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART2>;
 			resets = <&ccu RST_BUS_UART2>;
+			dmas = <&dma 16>, <&dma 16>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -259,6 +265,8 @@ uart3: serial@2503000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART3>;
 			resets = <&ccu RST_BUS_UART3>;
+			dmas = <&dma 17>, <&dma 17>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -271,6 +279,8 @@ uart4: serial@2504000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART4>;
 			resets = <&ccu RST_BUS_UART4>;
+			dmas = <&dma 18>, <&dma 18>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -283,6 +293,8 @@ uart5: serial@2505000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART5>;
 			resets = <&ccu RST_BUS_UART5>;
+			dmas = <&dma 19>, <&dma 19>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -295,6 +307,8 @@ uart6: serial@2506000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART6>;
 			resets = <&ccu RST_BUS_UART6>;
+			dmas = <&dma 20>, <&dma 20>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -306,6 +320,8 @@ i2c0: i2c@2510000 {
 			interrupts = <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C0>;
 			resets = <&ccu RST_BUS_I2C0>;
+			dmas = <&dma 37>, <&dma 37>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -319,6 +335,8 @@ i2c1: i2c@2511000 {
 			interrupts = <GIC_SPI 12 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C1>;
 			resets = <&ccu RST_BUS_I2C1>;
+			dmas = <&dma 38>, <&dma 38>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -332,6 +350,8 @@ i2c2: i2c@2512000 {
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C2>;
 			resets = <&ccu RST_BUS_I2C2>;
+			dmas = <&dma 39>, <&dma 39>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -345,6 +365,8 @@ i2c3: i2c@2513000 {
 			interrupts = <GIC_SPI 14 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C3>;
 			resets = <&ccu RST_BUS_I2C3>;
+			dmas = <&dma 40>, <&dma 40>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -358,6 +380,8 @@ i2c4: i2c@2514000 {
 			interrupts = <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C4>;
 			resets = <&ccu RST_BUS_I2C4>;
+			dmas = <&dma 41>, <&dma 41>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -371,6 +395,8 @@ i2c5: i2c@2515000 {
 			interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C5>;
 			resets = <&ccu RST_BUS_I2C5>;
+			dmas = <&dma 42>, <&dma 42>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -384,6 +410,8 @@ i2c6: i2c@2516000 {
 			interrupts = <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C6>;
 			resets = <&ccu RST_BUS_I2C6>;
+			dmas = <&dma 43>, <&dma 43>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -397,6 +425,8 @@ i2c7: i2c@2517000 {
 			interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C7>;
 			resets = <&ccu RST_BUS_I2C7>;
+			dmas = <&dma 44>, <&dma 44>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -410,6 +440,8 @@ i2c8: i2c@2518000 {
 			interrupts = <GIC_SPI 19 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C8>;
 			resets = <&ccu RST_BUS_I2C8>;
+			dmas = <&dma 45>, <&dma 45>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -423,6 +455,8 @@ i2c9: i2c@2519000 {
 			interrupts = <GIC_SPI 20 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C9>;
 			resets = <&ccu RST_BUS_I2C9>;
+			dmas = <&dma 58>, <&dma 58>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -436,6 +470,8 @@ i2c10: i2c@251a000 {
 			interrupts = <GIC_SPI 21 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C10>;
 			resets = <&ccu RST_BUS_I2C10>;
+			dmas = <&dma 59>, <&dma 59>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -449,6 +485,8 @@ i2c11: i2c@251b000 {
 			interrupts = <GIC_SPI 22 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C11>;
 			resets = <&ccu RST_BUS_I2C11>;
+			dmas = <&dma 60>, <&dma 60>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -462,6 +500,8 @@ i2c12: i2c@251c000 {
 			interrupts = <GIC_SPI 23 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C12>;
 			resets = <&ccu RST_BUS_I2C12>;
+			dmas = <&dma 61>, <&dma 61>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -546,6 +586,18 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		dma: dma-controller@4601000 {
+			compatible = "allwinner,sun60i-a733-dma";
+			reg = <0x04601000 0x2000>;
+			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_DMA0>, <&ccu CLK_MBUS_DMA0>;
+			clock-names = "bus", "mbus";
+			dma-channels = <16>;
+			dma-requests = <64>;
+			resets = <&ccu RST_BUS_DMA0>;
+			#dma-cells = <1>;
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
@@ -611,6 +663,8 @@ r_uart0: serial@7080000 {
 			reg-io-width = <4>;
 			clocks = <&r_ccu CLK_BUS_R_UART0>;
 			resets = <&r_ccu RST_BUS_R_UART0>;
+			dmas = <&dma 50>, <&dma 50>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -623,6 +677,8 @@ r_uart1: serial@7081000 {
 			reg-io-width = <4>;
 			clocks = <&r_ccu CLK_BUS_R_UART1>;
 			resets = <&r_ccu RST_BUS_R_UART1>;
+			dmas = <&dma 51>, <&dma 51>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -634,6 +690,8 @@ r_i2c0: i2c@7083000 {
 			interrupts = <GIC_SPI 203 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C0>;
 			resets = <&r_ccu RST_BUS_R_I2C0>;
+			dmas = <&dma 47>, <&dma 47>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -647,6 +705,8 @@ r_i2c1: i2c@7084000 {
 			interrupts = <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C1>;
 			resets = <&r_ccu RST_BUS_R_I2C1>;
+			dmas = <&dma 48>, <&dma 48>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -660,6 +720,8 @@ r_i2c2: i2c@7085000 {
 			interrupts = <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C2>;
 			resets = <&r_ccu RST_BUS_R_I2C2>;
+			dmas = <&dma 49>, <&dma 49>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";

-- 
2.53.0


