Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D90606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A9PW2vhY;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=luDHri/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a0fOnN7xHFfrbDwvlrrBVYeh6Fi2gjrg1ZpcDJN8Wjs=; b=A9PW2vhY2Py2FU6h47uIh5bvfW
	2tUbkqMsXHQsERKmDrwl7d1+yOrod+hM7GPUCcRyEBa5jNc1Yuvwzf8wZ9HWvdo3gdqsuDmRnW3vD
	bKZMjiqWwh1EMDxAv7LW93WiGW0hNjO5HDs7lpq3iDGINxx4zEU139AinTAU+wXlmWMWsEBEh1HvP
	ZsX2nF3K67FDl5LIRZGiLPdmyWEws8T7pw18BiKXBTVC/mRcqUngavwNhLPdssvGF4yrNVf5tVZJa
	J9ptXo8mYVNOtQl6zsbSU7uHDSSz2D8loWX6Px11yrFV1O/iQDP+OI0bmIjUe6+ZwyoNqNirP9SUq
	RK1vvjOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2eh-00000001BCa-3Ajx;
	Fri, 11 Dec 2026 15:35:31 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2ee-00000001BBy-2J1t
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:35:30 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1BF71A1A4E;
	Fri, 11 Dec 2026 15:35:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D1DB60223;
	Fri, 11 Dec 2026 15:35:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6883111ED0B7D;
	Fri, 11 Dec 2026 16:35:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797003320; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=a0fOnN7xHFfrbDwvlrrBVYeh6Fi2gjrg1ZpcDJN8Wjs=;
	b=luDHri/4drYpEcd1No7GrVm/rQC6+jgdxWwq5ONwc32lnJsaK4oFvtuvnM7NRK+CPk4NXo
	VnDfA33YF4HZb+WWivaf0Tcct4/TSZTS73MF2zOe1pFJxufURQ5VqLx9xqqQseXPsoQoDS
	0pV97ne+LHC6DjdOGIUIVi2ysiDxpDwDw6v7iGLnKaJEgoU3tmo+aKdQcAWkQoVTl360gO
	fNACfuIx+rfFLu5/T3cwbn6sWuwbhYwT6+TJxAygHcjq+6Gb205MCN81W3Ww3jDOjrGPWG
	98m0IspxgLpeHZG/e+XxMjPITPZtitCM6HxgSLCmUZEF6OGevuJa0GYEi6MRww==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: andrew@lunn.ch,
	sebastian.hesselbarth@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org
Cc: conor+dt@kernel.org,
	lee@kernel.org,
	simon.guinot@sequanux.org,
	pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [PATCH] ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs
Date: Fri, 11 Dec 2026 16:34:49 +0100
Message-ID: <20261211153450.2260429-1-gregory.clement@bootlin.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073528_869415_D11440E5 
X-CRM114-Status: GOOD (  11.23  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The regulators node was not a valid simple-bus: it had #size-cells = 0,
no ranges and a name not matching the bus pattern, and net5big put the
G762 clock and a second LED container inside it. The extra SATA LEDs
were then never part of the lacie,netxbig-leds device.

Turn regulators into a valid simple-bus, move the clocks to the root and
merge the net5big extra LEDs into the netxbig LEDs node. This fixes the
dtbs_check warnings on all netxbig boards and makes the 5Big SATA LEDs
usable.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 .../arm/boot/dts/marvell/kirkwood-nas2big.dts |  46 +++----
 .../arm/boot/dts/marvell/kirkwood-net2big.dts |   4 +-
 .../arm/boot/dts/marvell/kirkwood-net5big.dts | 127 +++++++++---------
 .../boot/dts/marvell/kirkwood-netxbig.dtsi    |  10 +-
 4 files changed, 95 insertions(+), 92 deletions(-)

diff --git a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
index 0b0a15093146..c610da1c668c 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
@@ -49,30 +49,28 @@ fan {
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
+};
+
+&regulators {
+	regulator@2 {
+		compatible = "regulator-fixed";
+		reg = <2 0>;
+		regulator-name = "hdd1power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
+	};
+};
+
+&{/} {
+	clocks {
+		g762_clk: g762-oscillator {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <32768>;
 		};
 	};
 };
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
index d5f6bb50ba11..dc9ddafa3712 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
@@ -35,7 +35,7 @@ fan {
 &regulators {
 	regulator@2 {
 		compatible = "regulator-fixed";
-		reg = <2>;
+		reg = <2 0>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -44,7 +44,9 @@ regulator@2 {
 		regulator-boot-on;
 		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
 	};
+};
 
+&{/} {
 	clocks {
 		g762_clk: g762-oscillator {
 			compatible = "fixed-clock";
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
index 49deeb40f4e2..f809eb93ec6f 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
@@ -31,7 +31,7 @@ memory {
 &regulators {
 	regulator@2 {
 		compatible = "regulator-fixed";
-		reg = <2>;
+		reg = <2 0>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -43,7 +43,7 @@ regulator@2 {
 
 	regulator@3 {
 		compatible = "regulator-fixed";
-		reg = <3>;
+		reg = <3 0>;
 		regulator-name = "hdd2power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -55,7 +55,7 @@ regulator@3 {
 
 	regulator@4 {
 		compatible = "regulator-fixed";
-		reg = <4>;
+		reg = <4 0>;
 		regulator-name = "hdd3power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -67,7 +67,7 @@ regulator@4 {
 
 	regulator@5 {
 		compatible = "regulator-fixed";
-		reg = <5>;
+		reg = <5 0>;
 		regulator-name = "hdd4power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -77,6 +77,9 @@ regulator@5 {
 		gpio = <&gpio1 11 GPIO_ACTIVE_HIGH>;
 	};
 
+};
+
+&{/} {
 	clocks {
 		g762_clk: g762-oscillator {
 			compatible = "fixed-clock";
@@ -84,65 +87,65 @@ g762_clk: g762-oscillator {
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
index 23e8e8b4597d..addbdc2c0d87 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
+++ b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
@@ -83,16 +83,16 @@ gpio-poweroff {
 		gpios = <&gpio0 7 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulators: regulators {
+	regulators: regulators-bus {
 		status = "okay";
 		compatible = "simple-bus";
 		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
+		#size-cells = <1>;
+		ranges;
 
 		regulator@1 {
 			compatible = "regulator-fixed";
-			reg = <1>;
+			reg = <1 0>;
 			regulator-name = "hdd0power";
 			regulator-min-microvolt = <5000000>;
 			regulator-max-microvolt = <5000000>;
@@ -115,7 +115,7 @@ &gpio1 13 GPIO_ACTIVE_HIGH
 		enable-gpio = <&gpio0 29 GPIO_ACTIVE_HIGH>;
 	};
 
-	leds {
+	netxbig_leds: leds {
 		compatible = "lacie,netxbig-leds";
 
 		gpio-ext = <&netxbig_gpio_ext>;
-- 
2.53.0


