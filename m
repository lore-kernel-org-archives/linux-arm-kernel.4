Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBA6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CuVkCCUE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGrNhZqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Js1wYoa7LJ4gU7RQV/Rlu4BB2yQI++mBV3QVKVMVR34=; b=CuVkCCUEmRR3uN
	NXMYVqTDNx2/91oDzZRp+NiyNQ4kEQBNjCaNV+RtqBsj2wjQXJo3Hgosaqiy7W9EYheMMvyOMNXDX
	bjNDtE+Gcng3kDus7aXN1rZHN4qXRmULD/l8gXnoQzVxZKdSpn1JL3j9q34CXN3CmnOFN5O7cC+NE
	x6Nuwx4YGyv9rF/OvyOIxW5s9CBeg03u0RfgUFB+kE4of3Z5yaW2Vu4uTsUdYEeGchC9xfMvZZVJa
	aTbIEwC133gLlh3b7aiV7eQlIFsN+H7IYSDEQOWYgDlTIEIFBlw7J9WTaRMTp+tyom7CvJB1EJqd/
	lInJJP9J4zi5oO8DHonw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr8-000000011UJ-10il;
	Fri, 04 Dec 2026 17:13:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWqz-000000011SQ-2Bk8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49C624410B;
	Fri,  4 Dec 2026 17:13:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258641F00A18;
	Fri,  4 Dec 2026 17:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404429;
	bh=Js1wYoa7LJ4gU7RQV/Rlu4BB2yQI++mBV3QVKVMVR34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RGrNhZqpa+j0xmebdqbPLeB0wxO/XgWze7pHLIDo01oJz9q8mshFU1MMgQ+4P4fUm
	 6NFUR8lyHWFJqjMLo6cAeqmN2B3+DIGlFQ4EMHIoYWCoISA/gZ31dLKuCJ+26aL7Gl
	 y1/ex9WX+u0OpzIWD2YoJMJS8u0Ncq/+ZwnVVzSiQoRu9CwA4yqoQSE3ydeDMf5z9p
	 KqOantOPCxEZhSLQvEvi94JPk1SykQLHNK3Eub5oiXdRPRzp3dn3JCcxWlL/AI2bl5
	 Dj6DWqTFwytMWmw+CaZ8d9GO7yHxRgPGNKcYyDNgxWpFOrkmTpscYxQ7aeklKqcprR
	 eekwbLElaQxdg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 5/9] arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
Date: Sat,  5 Dec 2026 01:12:55 +0800
Message-ID: <20261204171319.745792-6-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On all four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS), both
the red power LED (PL4) and green status LED (PL7) are wired directly
to ground with no current-limiting series resistors.

Move the per-LED pinctrl states selecting the weakest GPIO drive
strength (10 mA) from sun50i-h6-orangepi-3-lts.dts into the common
sun50i-h6-orangepi.dtsi.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
3 LTS DTB is identical (aside from phandle numbering), and One Plus,
Lite 2, and Orange Pi 3 only add the LED pinctrl nodes and references.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../allwinner/sun50i-h6-orangepi-3-lts.dts    | 26 -------------------
 .../dts/allwinner/sun50i-h6-orangepi.dtsi     | 16 ++++++++++++
 2 files changed, 16 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index 7e3c8e88d5f4..0d1a899a7446 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -14,18 +14,6 @@ aliases {
 		ethernet1 = &aw859a;
 	};
 
-	leds {
-		led-0 {
-			pinctrl-names = "default";
-			pinctrl-0 = <&led_red_pin>;
-		};
-
-		led-1 {
-			pinctrl-names = "default";
-			pinctrl-0 = <&led_green_pin>;
-		};
-	};
-
 	reg_gmac_3v3: gmac-3v3 {
 		compatible = "regulator-fixed";
 		regulator-name = "gmac-3v3";
@@ -121,20 +109,6 @@ &mmc2 {
 	status = "okay";
 };
 
-&r_pio {
-	led_green_pin: led-green-pin {
-		pins = "PL7";
-		function = "gpio_out";
-		drive-strength = <10>;
-	};
-
-	led_red_pin: led-red-pin {
-		pins = "PL4";
-		function = "gpio_out";
-		drive-strength = <10>;
-	};
-};
-
 &usb2phy {
 	/delete-property/ usb0_id_det-gpios;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index f1ce38fb3e04..fbf881ccaadc 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -46,12 +46,16 @@ leds {
 
 		led-0 {
 			label = "orangepi:red:power";
+			pinctrl-names = "default";
+			pinctrl-0 = <&led_red_pin>;
 			gpios = <&r_pio 0 4 GPIO_ACTIVE_HIGH>; /* PL4 */
 			default-state = "on";
 		};
 
 		led-1 {
 			label = "orangepi:green:status";
+			pinctrl-names = "default";
+			pinctrl-0 = <&led_green_pin>;
 			gpios = <&r_pio 0 7 GPIO_ACTIVE_HIGH>; /* PL7 */
 		};
 	};
@@ -244,6 +248,18 @@ &r_ir {
 
 &r_pio {
 	vcc-pm-supply = <&reg_bldo3>;
+
+	led_green_pin: led-green-pin {
+		pins = "PL7";
+		function = "gpio_out";
+		drive-strength = <10>;
+	};
+
+	led_red_pin: led-red-pin {
+		pins = "PL4";
+		function = "gpio_out";
+		drive-strength = <10>;
+	};
 };
 
 &rtc {
-- 
2.47.3


