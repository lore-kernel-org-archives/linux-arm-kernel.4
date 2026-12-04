Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B1606A681
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3n35CxDN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUjsBBt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v5zwC0W0PTPnDx1gGCO+snhMAO26t2jUl+4O7bEIFAw=; b=3n35CxDN1DXXKH
	8QWKidNwOOZMg5JC/aCMIlnQTyJFYRv/eTThdT4ca9gn/QjL+122lloQ9FsnFSWcUtUsV0mWwJYMj
	Cm8Oew73crFJiG9rM3Gkbp+v2lo2nbP7cuqC7LhK7nX2/vKwX7Xgn2GUTVa7DN/DMFDDyXBYLh878
	dwwGiUC6Ric370ZqLcMtdb7tOInY298vYCT87qyriJ10HeOTOz1JuF2KqXAaZMB6LasLN3PFemnE7
	K30P6+nzkG7i4Jl5YADGHcMNb65HZzZZXYWrIdYs0N2LajPXrIwtyEsZzDDLMbIJU2Vlawmbbz7HW
	4aZXqbV/g6za7SVJ9Ztw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr7-000000011U7-49CV;
	Fri, 04 Dec 2026 17:13:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWqv-000000011SE-12Dx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E91961B79;
	Fri,  4 Dec 2026 17:13:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D23C1F00936;
	Fri,  4 Dec 2026 17:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404424;
	bh=v5zwC0W0PTPnDx1gGCO+snhMAO26t2jUl+4O7bEIFAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfUjsBBtI1StbpxNPtnA4dMyGYVQGTdbPY+kIW1TlT98qyFYCHQgSp8HpK0FuLdZU
	 IuhY8655hl0Bsq/dSRaET86HzSAAFMJA10M/ip/peYn032Ug3iBU61Cd1tGlGzNtGU
	 axrxgQIGl4GtsCdDeIiZXsyg0inl22uzJERe3LYG0jwQmx3dzHmvm1rWlw05lOSaZ3
	 f9ZePGrIrbjvPQGy5OJPLBilzMMHWVHuGXv69+vNfunGKdfn6sOYJmT5ZfSgbMrz3V
	 CobNF6vJlvJ55yXgsrHQ4W0otL2/njkzRe+p66Vv5Qg/CA1TSzfhfRJWR/nx4zX715
	 Q0TGIAec7ChGA==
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
Subject: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
Date: Sat,  5 Dec 2026 01:12:53 +0800
Message-ID: <20261204171319.745792-4-wens@kernel.org>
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

According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
vcc-wifi-io regulator.

Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
and One Plus configure Port G for the correct 1.8 V bias, and drop the
now redundant override from sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
change pio vcc-pg-supply from aldo1 to bldo3.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index 06d872a78ee5..4c500ccc34ba 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -125,10 +125,6 @@ &mmc2 {
 	status = "okay";
 };
 
-&pio {
-	vcc-pg-supply = <&reg_bldo3>;
-};
-
 &r_pio {
 	led_green_pin: led-green-pin {
 		pins = "PL7";
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index a6e9731b4e2b..0fe3e417f134 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -116,7 +116,7 @@ &ohci3 {
 &pio {
 	vcc-pc-supply = <&reg_bldo2>;
 	vcc-pd-supply = <&reg_cldo1>;
-	vcc-pg-supply = <&reg_aldo1>;
+	vcc-pg-supply = <&reg_bldo3>;
 };
 
 &r_i2c {
-- 
2.47.3


