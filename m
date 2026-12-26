Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA72606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g5WZtwpe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knpQqOZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1ChBHkpdTPIXXBIYP2iQp2hFjIBP2xGxItsCvIzvRXQ=; b=g5WZtwpeKIkB172TXdqcxcm9nh
	wUcC8TTi3dH9AjItPL7ucPBWJy/YaOhYzio56gXkOpGkrF0xMP11jAJIybndrlA9yrBr9Jk6o6ZXn
	xXsR2G0x7Z1ZhxZzh9McCS/MFA738bZmUhkk3HcB2W13d1T3N56PQpy2viqFmAP/9EDmcfMWhh0t9
	6FUWJIB+q8muDIvrCT9yvmgdxy9Uz5Fp0wYCInkNxSxjBoARmbUlr2sXw0JuoyTqzESkICpyIomWr
	gmylSeP2YVrgFTe8CreKfVFBC4cP/jllP/67WIm9u/MVeO2Ap3tX4H5szO5Ko15GpZzcRq9x+gVLa
	ZXngoRlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJoe-0000000H01U-1rfI;
	Sat, 26 Dec 2026 04:55:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJoc-0000000H003-27gM;
	Sat, 26 Dec 2026 04:55:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2ADD9443F2;
	Sat, 26 Dec 2026 04:55:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260934;
	b=OcAnYc9opHODlv+H0/AIOqwOY7f9ZR5jRYSm5AGfsFMgM6U4CyvVCLo+K4QyU703ZF/5
	 uXLg5OEe4YkGEFbEi7tRbJotyCUFxxXa2QI91RHUzACRhQU6fqG4WWTNd3xpRaq1KwQ7u
	 ChxwHB4xdGTICJzhnq1heXmQ6Djjhdxfoiayn5Ir12mzIWRyeAWI+IObawXX6eEIdaBLM
	 RWOvTcgR26X0dL7eAXY2Nh11jtMv4W+7x/r3J3FHFpVysH2RjnH2FCrPLnCq1OTYANSL1
	 ltdjm51cCi4v6FSUbUo+73XC1eScoquH4KAbU55CytegU+21idWfTsKHoJyvraGz+DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ChBHkpdTPIXXBIYP2iQp2hFjIBP2xGxItsCvIzvRXQ=;
	b=Au16otBLrqTCvud9CY5w74VF6esQTnnhLBmyJokTGOBrWTy19GQyWYU4tAc23uy/P+kV
	 9PZnGysIelmrEojs40zmUXrYVmbZ4phVZXCvBgOTqCkZTYaRHmLE6/tdmMZnogRAtzyVZ
	 1l19/QIroooYYVO9tGf7DrWl/z1Jcv+lWoCgrmqX1MuH/EsCBtx2Yx+rKMAmzzb+G9YW6
	 q9WiOiFkL/xYJaCZiYf243gB8XuwWJaa6L6DGiGRsUMRll7fLwmPR0voRk5saAp/Ydvy3
	 q4DjnsqfotxlTQmNXclUFvlZZSz/9O4/tLjtqeCgbqlwIxYNL4N9gwX6R2qA4/BOfig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A16F1F000DC;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260934;
	bh=1ChBHkpdTPIXXBIYP2iQp2hFjIBP2xGxItsCvIzvRXQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=knpQqOZDHcx+BDwCbS/dtAk5QGW7NcoVXHyOAt7YqCYTDL9t4Bf2B7pkzcPju4lA2
	 JdesX4Z7YEOeKm5RwfWMJjm1d28J51Kyn9ECDOMAnrl4WKun+mAc0a8f7lNWc116Wo
	 eYejOEMmMzqlABE5gSUdPL+hdWyAU65HKQgjmk7ALHwpyOf/69jpgZKkqCouWCixok
	 L3nDt+P9BkA9fjDKqJSHqP4PjfQGCNFNjd+B89SjarGnsURBPEtMh6mXyq84RgK7Gu
	 uE0fO2gUyHFJ66vADXU/ISGM3Nif0xnY1dpAlOrfGaY3hdn+qm5f/WKh7iM9H4ba9G
	 alQ0hNuGWtGbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D90F657B3F;
	Sat, 26 Dec 2026 04:55:32 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:30 +0800
Subject: [PATCH v3 3/5] arm64: dts: rockchip: Add speaker amp and HP detect
 on Cool Pi CM5 GenBook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-3-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=3213;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=g2R7/r7jmYbxP0M6QG49zst5+lJ3UMpCjF64p8zPIT0=;
 b=jYE0iN5QtvCxxJ5NR5V8x6A9WBaK3h71iHuiOVoMx8Qt2ohAkldFqsxpZdtsHu/FhYpDmUvhA
 5rYv1Pv1n9xAWPz1bulJUuA/i/2Bg5AtlRyWeaOJeBoop05eObL3lbi
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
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
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Replace the inherited generic audio-graph-card node ("rk3588-es8316")
on Cool Pi CM5 GenBook with a dedicated simple-audio-card node named
"coolpi-genbook" to describe its GPIO-controlled stereo speaker
amplifier (GPIO1_PA6, active-high), 3.5 mm headphone jack detection
(GPIO1_PB5, active-high with pull-up), and separate internal (MIC1)
and headset (MIC2) microphone inputs without breaking the shared
rk3588-es8316 ALSA UCM2 profile used by other RK3588 boards.

VCC-supply is intentionally omitted on speaker-amplifier because no
carrier-board schematic is available to verify the exact physical power
rail feeding the amplifier.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 66e641d99..9a18cae5f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -16,6 +16,8 @@ / {
 	model = "CoolPi CM5 GenBook";
 	compatible = "coolpi,pi-cm5-genbook", "coolpi,pi-cm5", "rockchip,rk3588";
 
+	/delete-node/ analog-sound;
+
 	backlight: backlight {
 		compatible = "pwm-backlight";
 		enable-gpios = <&gpio4 RK_PA3 GPIO_ACTIVE_HIGH>;
@@ -164,6 +166,48 @@ vcc5v0_usb_host0: vcc5v0_usb30_host: regulator-vcc5v0-usb-host {
 		pinctrl-0 = <&usb_host_pwren>;
 		vin-supply = <&vcc5v0_usb>;
 	};
+
+	sound {
+		compatible = "simple-audio-card";
+		pinctrl-names = "default";
+		pinctrl-0 = <&hp_det>;
+		simple-audio-card,name = "coolpi-genbook";
+		simple-audio-card,aux-devs = <&speaker_amp>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,hp-det-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		simple-audio-card,mclk-fs = <256>;
+		simple-audio-card,pin-switches = "Speaker";
+		simple-audio-card,widgets =
+			"Microphone", "Mic Jack",
+			"Microphone", "Internal Mic",
+			"Headphone", "Headphones",
+			"Speaker", "Speaker";
+		simple-audio-card,routing =
+			"MIC1", "Internal Mic",
+			"MIC2", "Mic Jack",
+			"Headphones", "HPOL",
+			"Headphones", "HPOR",
+			"Speaker Amplifier INL", "HPOL",
+			"Speaker Amplifier INR", "HPOR",
+			"Speaker", "Speaker Amplifier OUTL",
+			"Speaker", "Speaker Amplifier OUTR";
+
+		simple-audio-card,cpu {
+			sound-dai = <&i2s0_8ch>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&es8316>;
+		};
+	};
+
+	speaker_amp: speaker-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&gpio1 RK_PA6 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&spk_amp_en>;
+		sound-name-prefix = "Speaker Amplifier";
+	};
 };
 
 &edp1 {
@@ -298,6 +342,16 @@ &pcie3x4 {
 };
 
 &pinctrl {
+	es8316 {
+		hp_det: hp-det {
+			rockchip,pins = <1 RK_PB5 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+
+		spk_amp_en: spk-amp-en {
+			rockchip,pins = <1 RK_PA6 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;

-- 
Git-157)



