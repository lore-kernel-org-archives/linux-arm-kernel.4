Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mu6Ab4gI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZoUZhkY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=; b=mu6Ab4gIHgDp+w
	BEDNBj8BNQ+Gx6/cEmDZ3P3gWEpF4w3IrC1hTI/j7XY1c8vHTTB2EI+eU/gLsERLoxJDCiIkp1HlF
	Uz99Ee8IfgmMTMWoBVl3qrLfzdNT2Q9kZothH4486osDGwUGsStixauRGrxrpU8X7B/wwSlNze9rp
	s0g9yJVfg060Chlvr1iRfA7KjmyDG5W1u//0O8lwWMN5kqiMiflIE1fHnd31x26fgcixJcTqJOovU
	lD64QflLcKatFdqPb6pguG52fJHDg90KTicYYVpRrEffFiRuXBPawvOyxoc3CzIrjbXnQ7eFq4NKd
	pCKNUEEhbTDJiq6hUwOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqd-00000000L6s-3hkQ;
	Thu, 17 Dec 2026 20:13:07 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqP-00000000L2n-2TeW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:12:56 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so6333385e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538372; x=1798143172; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=ZZoUZhkYFqfrw787uZFNfhZ4yE+zFX6PExJCuc0r3WFgv+PTai3qi96Bokxns3wkK9
         ceX4ws3ZIAEjlgiPWmX3muNuUu/3IHaq74TP72a0OWeHdIph50ki77G8+5I5Jz3V4+27
         bdTkYP5eO5XzjSgfo0kn3sY9yPtA7vdRkmtXlCZqlFu0bHpi4k2Jvymc1IOYTXBgNEF9
         iXh/yL5gxZyUJEp9TabqyR3q88Lermk7OI1yyXHMzk66U1dT6SqwGhhPxhEL0lc4DlSx
         ApKGe6bMAUYyFztTU0s2N3Hdtn/5DV13ox8+haUPIQmlHkMGZts5VbTVqPyiz9bk1ryC
         MAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538372; x=1798143172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=HpLD7vfk54KuDnNhTAwkyPWajlk/IigAde9BxABEZsSxpeqxZvRwP16qRxJzX6n0Ui
         P4ZubTmxi0y6df9zmZD2JeJIFrtRgjsxRULt9TFUS6P9WMG0ZpvWkLQKOt2KTK41gNyz
         mOahikyHdCPYlB85zszxdZ8kodt74NzwyVymj9ZT67WAzXTJJAz45U26nYzN1DEDgDGO
         Wxyc0bxpxJJBzU2wz3+VnNZvdqoIIi36gm/iNwYUWxUujcpZMBR4h1RaGKFSKfCV3miW
         eKIrNcYKXT+qQQC7m1BoasSNUBcVG9F54VyIquCLiC9fv7Bs0uBVF5/LLtTPI0NkR+UP
         ywyw==
X-Forwarded-Encrypted: i=1; AL+hErGovE6EstbeBrtU1m9gkxmMVAI0JN/4nLJ/sG3mzMmtayvAaIwFTT9bzbUlLrQIYfRwHchGZtu2eHRG4mHmDh2Q@lists.infradead.org
X-Gm-Message-State: AB4q+uGFWIbO7S32/Ro8mX3rjjW/KNCWoKv+AIO6Az9DQcVYF+yVjzNP
	IKXxu4xzuzd2jwgHF3t8GO7jN7L9+cVpJW2OCQfDV+GfQ1jAMUFOiN48/rAWUrTSCO8PEnqUnR3
	xrGBA
X-Gm-Gg: AZFdTZevE35kWav+hRse96kefzKNdQjJEiX/anZReDYCQYoTIw6HUD8gmBh7QYHh5dQ
	rX4imN3gMEHQy4rpKNu7LMuZF/fAvnyZ7lO/E8EpwXXAFVWWnEwX96EQmdiVy6XZ7xybE+ssPcC
	s7fwa7j8fJW8oWRRlOp8h+QZmhY7aRm8msMOLrqIGKOjrtL8XHi7JbvmlkZYBUTYK7qxgpBKIyL
	ECN8bLNF9arDriA7TTELB+QNKBbPDGPI1/HREczY7h+hOHX1B/yBfciULghFca5IYi+Qb0hp/c3
	+eb7UKx1vibqSPRnqX1EzN5R8NzuK+/pyUjJcC7/vIODrIRizK/i/uAeFzbumxddl+/CHUo+5A/
	GzduxCHMJBzqBuKNv9XKrTqrfdo7pryCaQzTecv5JFbMBDLpDnb1MOw8MQGIAfdCAQU1BLd2H63
	Q0wmRR8nFRCNuE/Lef24UG+G2brH82Q4ZDzrrZkaOWGMxFoo+GNv5Qgm1+inJKBCHl42MAcdsbY
	nw8LocmdWcLn1VMamlupDngpFBC7APzmwBRLgekG+k8hkavzLYeStZusTFmaTt4a8ywb9UpmhZH
	h+SIgtFYKqCHyPOz6V9ColeXBiOaXkBionZ8Np+UYTroeRXEOsXUa8xlKjp2oXXokod5NA==
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bd9e0cc90cmr45149115e9.17.1797538371811;
        Thu, 17 Dec 2026 12:12:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm231971535e9.0.2026.12.17.12.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:43 +0100
Subject: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3896; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=eilfiDYRPy0esYFlXSCWhDXadlJ+Tobn8s5q2c7LNak=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvb38qUuHE8JDpgzqeLsqoKuW0eCTv5IuutcqTZ1o
 oPhk9lFHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIeQojw/ImgX06Ncy5Sbta
 bk+LcMlq5NFJcnibMuFxFue7pFmeMxgZtijcWHVnruTqPyeWWfsuDRO7ddU/Wyj17K7uVz36X9W
 EmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_121253_658942_DD4A5CFE 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A733 has five SPI controllers with the same IP as the A523.
Like the A523, one of them (spi1) also supports DBI mode.

Add device nodes for them, and the spi0 pin groups on port C.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 108eb3103109..d1988d7930bc 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
 				allwinner,pinmux = <3>;
 			};
 
+			/omit-if-no-ref/
+			spi0_pins: spi0-pins {
+				pins = "PC12", "PC2", "PC4";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
+			/omit-if-no-ref/
+			spi0_cs0_pins: spi0-cs0-pins {
+				pins = "PC3";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		spi0: spi@2540000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02540000 0x1000>;
+			interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 23>, <&dma 23>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi1: spi@2541000 {
+			compatible = "allwinner,sun60i-a733-spi-dbi",
+				     "allwinner,sun55i-a523-spi-dbi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02541000 0x1000>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 24>, <&dma 24>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi2: spi@2542000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02542000 0x1000>;
+			interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 25>, <&dma 25>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi3: spi@2543000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02543000 0x1000>;
+			interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 26>, <&dma 26>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
@@ -736,5 +813,20 @@ rtc: rtc@7090000 {
 			clock-names = "bus", "hosc", "ahb";
 			#clock-cells = <1>;
 		};
+
+		r_spi: spi@7092000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x07092000 0x1000>;
+			interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 53>, <&dma 53>;
+			dma-names = "rx", "tx";
+			resets = <&r_ccu RST_BUS_R_SPI>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
 	};
 };

-- 
2.53.0


