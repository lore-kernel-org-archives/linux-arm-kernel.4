Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0462606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2T2zIzOw;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ixre2L/W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; b=2T2zIzOwnhGOZK
	YgMCJWw47C4sRb4MSU8XafdeS+ZxLDZAO3wGdGYIDQXu0m5emKWcPeFf1SCA7CTr6y/mzzAQlnuxv
	RLM0hFGFjnkZAanTG3zvtLBKTH6ImjGCKblqouUJhhg0NaNKYP115HU6TzBS4Rw2oWQEXmc5yk8aP
	X0IlAwfaspfsS3B+JAUOZ0DZOt6nDlnnYNwrtg1EIUDe+kHhkJN6T55S1k5OWR+LsfdHxW/1b8M0A
	gPHgy7bxKBg85GxZaJFutPnQzpdDlpWLkJoJszp70hfp8MzV+Rxm87AlNKwiQYThBNxSKhLHXozOs
	rYtO9Dzfe/59iVZgdDwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIP-0000000Cxzm-1dLk;
	Wed, 02 Dec 2026 22:59:29 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIM-0000000CxxY-2SeA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:59:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796252366; x=1797461966; 
	b=ixre2L/Wc9HBGo84wszW/lGZSCY8f6bAyCV/y/3kffPh39N6LEO8NxGk3RY7npzN31GaU3GGphY
	Y+rRWUa6q1jgVJEdtbQWRHleMtW6w+esqhnh8blUU8AjnC9GsfO7e7SMCmz/aaoI+RX44ctZdqpHy
	JvEVJbxR/TawJGsg5M4eCx0YDpZXoR2/SgTmTCddQcJvJPeQhuaZ2talnN3zt3JF8ApzXIMKpv8pI
	0GA4tXQ3a0NXoVMq7ar7z9p05/tp7oZIwjKxNQuPoh8pndo2PIKsE6d3VyWwoBUvhJgbzlXdfyVTF
	GfIsvhVciiucql75rqInDxykSNK4IaDxuysQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:38 +0100
Subject: [PATCH v2 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-3-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=J2eTPek+XZSVt5xH6C0Fpkf2b7GTYSl6MLt4R1eLb4U=;
 b=owEBbAKT/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKGZqxY3k5At79J7hGaHAqrY7SKVQ7Id68Tv
 jU9shG+uEeJAjIEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCihgAKCRCEYUX6QCjc
 8TusD/dvyQwgAme5CblzAhICVvOXDcjLXD9TspY4fk/90FuJB3W8H3wDD3hinGQP/ThhRGA8h5O
 6dZEwessvKcvmr+IIfgmjAmfbFeprHkCyj2bjWRei/JvwcDFg0TF34mikafsFJ7kvdxsDFmjdnp
 PrD2smAwi47W7BMOOoYycQKb99dWIKxtQ19XVEZLHFiOYcbHOrh7xyJJBgeeaWAXQ51YDpTjpgY
 /osFkrb7RoojjWuaJM++AJu19lv+Sgn4NNfb51vMQIk/WSB8kCKqSAHdcBXPonNN5a4qelT4Qyr
 FcLM43XHj2QYdRgPxImirDDIkmBuxJp1dxwJSWBeY/pXkylNWi2ILd6B1dYvPMwykTmKwPEjmmz
 88eFyh1tB/H9U7iZUJN6lFfLcYU99NMiE6tLTqlgFDC79U3R+BOngIyuZ0+dD5WGDgWc5aLI/S3
 f5Bnm/Z8k2oH8VTc+RkxkfggyXjCusFnijebG07Alqnqp4tYtvVGM+MK/AEEwtxugaNW/GgGrbF
 v80n46QRyVkEE6mD+KdRQBaonxqgdhMobDSD1SIh2z237vdjp8hJUY88HFM7N8kUg4+wdPpFTtq
 5WnPTBty7wciznVKXjTP/F0rK8XSoUKgSXYlSQ5PjTcYe8Dmzzv2pTRwSPLIfPNdeIAhL9ZE9C4
 k0bc+atJyknGk
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145926_630510_E976C5E4 
X-CRM114-Status: UNSURE (   9.62  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the backlights for Kobo Clara 2e. The device has two backlights
with different color temperature.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   | 34 ++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
index 6f2deb366e029..6b60c94e21579 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
@@ -53,6 +53,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	reg_bl: regulator-backlight {
+		compatible = "regulator-fixed";
+		regulator-name = "bl_power";
+		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <20000>;
+		enable-active-high;
+	};
+
 	reg_wifi: regulator-wifi {
 		compatible = "regulator-fixed";
 		regulator-name = "SD3_SPWR";
@@ -80,7 +88,18 @@ &i2c1 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "cold";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 };
 
 &i2c2 {
@@ -90,7 +109,18 @@ &i2c2 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "warm";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 
 	touchscreen@38 {
 		compatible = "focaltech,ft5426";

-- 
2.47.3


