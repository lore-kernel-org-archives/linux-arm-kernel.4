Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8411A606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9l4h6D6;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SZqMYl9S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BQ6Lex9nr9z8RrYfCBb4dgo9MhnzFthBb/7r4vnH8fk=; b=a9l4h6D6iXGYVo4r9n+ft7wizI
	MDDIsyFBKqMef7sfCRZCa42UYQ10bcdJOQkoXOZR67rdFfm593EBYTA4mYeNo/Rn2U+7Kq3RMqYoF
	PXVLsZh3Y9ewLl/iW/ZA1rH6lC95cW8BEoD13fUVshpc1DDakJH9t+gZtCS4lfacslvrxWCAqeNkv
	AP21EqMGw7GdTPPLWioJeFRHYbaMR9ngoTQ0BvWOz1Gfrbbk+A0XTfrE1TlwcaGis3uRZDoLPt9Zv
	9GdnmsAmUCT6Hf0kCqYha54x003WQEnrIgzARkRh3tH7Myt8eE1MWqLPtDojhg9CUZhL/3yFJvUv7
	Oh4gRtWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX8l-00000002Q4g-47Gu;
	Fri, 18 Dec 2026 12:32:51 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX8Z-00000002Q2e-2sMU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:32:41 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9B5031A1B21;
	Fri, 18 Dec 2026 12:32:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6E4A16054E;
	Fri, 18 Dec 2026 12:32:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33725103C1255;
	Fri, 18 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797597153; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=BQ6Lex9nr9z8RrYfCBb4dgo9MhnzFthBb/7r4vnH8fk=;
	b=SZqMYl9SLTSXvvVvNuJ64lt2vxK2cyPzMquq9AOmyLWjMpGOpeHsF/UbewfwIhLWpHQPLI
	wWSuWe/whS2IzuuK+Ln2KaGt6wvHar1od7GwpdH2kBYi6nkhuvI0EJMiIa/jKSWZsXTl1t
	u6HtYXNWCD3j1BrHKgi1g1wcfpuNAc+OP8EUbpvq11sauwPRUiAHdtyapAm/SGRAapHhay
	8xZ5explgtlvRtW8WrFYH3lfc/Ir8AoXnXXcX+suri9CNaJu23GMRhQ7m3UY6YPlJuiF7N
	tyng7b6h/zhXn2gD2yTXUbyIhmuYzg8sJitPDLIDBBBQci2kzXUE9o/027SCrA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: andrew@lunn.ch,
	sebastian.hesselbarth@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>,
	conor+dt@kernel.org,
	lee@kernel.org,
	simon.guinot@sequanux.org,
	pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs
Date: Fri, 18 Dec 2026 13:32:29 +0100
Message-ID: <20261218123229.2122981-1-gregory.clement@bootlin.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043240_026691_E007B16F 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The netxbig fixed regulators are in an invalid simple-bus with no ranges
and a name that does not match the bus pattern. The regulator-fixed
binding also rejects their reg property. The net5big board also puts the
G762 clock and a second LED container in this bus. As a result, the
lacie,netxbig-leds driver ignores the SATA LEDs.

Fixed regulators have no address or size and belong under the root node.
The fix moves them and the G762 clock there, and merges the SATA LEDs
into the netxbig LED node.

Fixes: 767361fac0f7 ("ARM: Kirkwood: add LED DT entries for netxbig boards")
Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
Changes in v2:
- Remove the fake simple-bus wrapper and the reg properties. Move the
  fixed regulators into the root node as regulator-hddNpower without
  unit addresses. This obeys the fixed-regulator schema and removes the
  bogus zero-length MMIO resources.
- Add the Fixes tag for the net5big SATA LEDs bug.

Link: https://lore.kernel.org/r/20261211153450.2260429-1-gregory.clement@bootlin.com
 .../arm/boot/dts/marvell/kirkwood-nas2big.dts |  40 +++---
 .../arm/boot/dts/marvell/kirkwood-net2big.dts |   5 +-
 .../arm/boot/dts/marvell/kirkwood-net5big.dts | 131 +++++++++---------
 .../boot/dts/marvell/kirkwood-netxbig.dtsi    |  29 ++--
 4 files changed, 89 insertions(+), 116 deletions(-)

diff --git a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
index 0b0a15093146..18685e45d2bf 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
@@ -49,30 +49,22 @@ fan {
 		alarm-gpios = <&gpio0 25 GPIO_ACTIVE_LOW>;
 	};
 
-	regulators: regulators {
-		status = "okay";
-		compatible = "simple-bus";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
-
-		regulator@2 {
-			compatible = "regulator-fixed";
-			reg = <2>;
-			regulator-name = "hdd1power";
-			regulator-min-microvolt = <5000000>;
-			regulator-max-microvolt = <5000000>;
-			enable-active-high;
-			regulator-always-on;
-			regulator-boot-on;
-			gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
-		};
-		clocks {
-			g762_clk: g762-oscillator {
-				compatible = "fixed-clock";
-				#clock-cells = <0>;
-				clock-frequency = <32768>;
-			};
+	regulator-hdd1power {
+		compatible = "regulator-fixed";
+		regulator-name = "hdd1power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
+	};
+
+	clocks {
+		g762_clk: g762-oscillator {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <32768>;
 		};
 	};
 };
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
index d5f6bb50ba11..a91214e6f696 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
@@ -30,12 +30,9 @@ fan {
 		compatible = "gpio-fan";
 		alarm-gpios = <&gpio0 25 GPIO_ACTIVE_LOW>;
 	};
-};
 
-&regulators {
-	regulator@2 {
+	regulator-hdd1power {
 		compatible = "regulator-fixed";
-		reg = <2>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
index 49deeb40f4e2..cffea91aace6 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
@@ -26,12 +26,8 @@ memory {
 		reg = <0x00000000 0x20000000>;
 	};
 
-};
-
-&regulators {
-	regulator@2 {
+	regulator-hdd1power {
 		compatible = "regulator-fixed";
-		reg = <2>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -41,9 +37,8 @@ regulator@2 {
 		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@3 {
+	regulator-hdd2power {
 		compatible = "regulator-fixed";
-		reg = <3>;
 		regulator-name = "hdd2power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -53,9 +48,8 @@ regulator@3 {
 		gpio = <&gpio1 9 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@4 {
+	regulator-hdd3power {
 		compatible = "regulator-fixed";
-		reg = <4>;
 		regulator-name = "hdd3power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -65,9 +59,8 @@ regulator@4 {
 		gpio = <&gpio1 10 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@5 {
+	regulator-hdd4power {
 		compatible = "regulator-fixed";
-		reg = <5>;
 		regulator-name = "hdd4power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -84,65 +77,65 @@ g762_clk: g762-oscillator {
 			clock-frequency = <32768>;
 		};
 	};
+};
 
-	leds {
-		led-0 {
-			label = "netxbig:blue:sata2";
-			mode-addr = <5>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-1 {
-			label = "netxbig:red:sata2";
-			mode-addr = <5>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-2 {
-			label = "netxbig:blue:sata3";
-			mode-addr = <6>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-3 {
-			label = "netxbig:red:sata3";
-			mode-addr = <6>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-4 {
-			label = "netxbig:blue:sata4";
-			mode-addr = <7>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-5 {
-			label = "netxbig:red:sata4";
-			mode-addr = <7>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
+&netxbig_leds {
+	led-6 {
+		label = "netxbig:blue:sata2";
+		mode-addr = <5>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-7 {
+		label = "netxbig:red:sata2";
+		mode-addr = <5>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-8 {
+		label = "netxbig:blue:sata3";
+		mode-addr = <6>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-9 {
+		label = "netxbig:red:sata3";
+		mode-addr = <6>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-10 {
+		label = "netxbig:blue:sata4";
+		mode-addr = <7>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-11 {
+		label = "netxbig:red:sata4";
+		mode-addr = <7>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
 	};
 };
 
diff --git a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
index 23e8e8b4597d..9312d472717d 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
+++ b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
@@ -83,24 +83,15 @@ gpio-poweroff {
 		gpios = <&gpio0 7 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulators: regulators {
-		status = "okay";
-		compatible = "simple-bus";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
-
-		regulator@1 {
-			compatible = "regulator-fixed";
-			reg = <1>;
-			regulator-name = "hdd0power";
-			regulator-min-microvolt = <5000000>;
-			regulator-max-microvolt = <5000000>;
-			enable-active-high;
-			regulator-always-on;
-			regulator-boot-on;
-			gpio = <&gpio0 16 GPIO_ACTIVE_HIGH>;
-		};
+	regulator-hdd0power {
+		compatible = "regulator-fixed";
+		regulator-name = "hdd0power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 16 GPIO_ACTIVE_HIGH>;
 	};
 
 	netxbig_gpio_ext: netxbig-gpio-ext {
@@ -115,7 +106,7 @@ &gpio1 13 GPIO_ACTIVE_HIGH
 		enable-gpio = <&gpio0 29 GPIO_ACTIVE_HIGH>;
 	};
 
-	leds {
+	netxbig_leds: leds {
 		compatible = "lacie,netxbig-leds";
 
 		gpio-ext = <&netxbig_gpio_ext>;
-- 
2.53.0


