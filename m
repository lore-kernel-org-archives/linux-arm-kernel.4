Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D28606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 21:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Q8TNqmb;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NqWvUnZv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vSp+eQco5LJRA3tY4uy5KQ1g1XXo4MbYSiA6E7CJX60=; b=3Q8TNqmb/6F41AiYrquYhPeAcA
	R8B86HN1kkFmLh68ki6tHNxqmyS3Kjg2sF3QDFDCDPan+e80W7kvj4aKEHsC69g+mEFL3cZZXFdKx
	EJ7Tc5U4zuPJgcHan2s9i95754N7Dk4HuYQdU5yhlswNu3TJ4Zy/Xsy/+JYntUv/URJVXCNG4bNFl
	Xzp3RtRzF+s/uSnR55MmstqOneOwBgp941RrnQpCpq5FdS9NT+6/vgSbpf+fkIwhr0mcHr9ojNJse
	e5zoxdVaOnAXeUtwBaVjKgx05VHgT2gyYz/fzA/Gf/yu9m84Wuk2Fa6L1cHsW5V2hALu7hpTFaGD0
	Jm3w7TzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1bY-00000006RE2-12MJ;
	Wed, 30 Dec 2026 21:53:08 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1bV-00000006RDc-3vK9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 21:53:07 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 94F04102E0A;
	Wed, 30 Dec 2026 22:52:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798667579; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=vSp+eQco5LJRA3tY4uy5KQ1g1XXo4MbYSiA6E7CJX60=;
	b=NqWvUnZvTqNCtiagXuT4lKSvDghO2dufWMG/mEPdQTEUH/EiCarO0uXSnCyY4ASZCyCA0x
	psAWwvUx8h8JmOF0NHAq8P3Z6rpudX2OVutEe7mJt7s30zxfTdqQHfEN8fh0efiTLL2zLz
	CToEYJBBk0rdV6e2EqVPOP4W3iaiqFyAn0GJASE6BgG4IKJ2DplbrDlLJcotyACLt3gcU9
	3NotHGCDcSqEwQn/c4gIqJKf3jiFX5V4P1ToYwQFCz1S1aFIL0qaZ2vX+qc+iaMl8qMjNZ
	jtwMbAPJTXjSFMncM3SD1B9PwP8i3p5FTHkXCXLpjiwby1yxHj6lrxrjSNq+3A==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH v2] arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 22:52:33 +0100
Message-ID: <20261230215257.351743-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_135306_123356_92D25EED 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pinctrl-names of the /led node contain superfluous "extended" entry,
even though there is only one pinctrl-N property in the node. Drop the
superfluous "extended" entry from pinctrl-names and update board DTs.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
V2: Update board DTs as well
---
 .../arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 2 +-
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts     | 2 +-
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index d420ab398b22e..5cb7f0af29c17 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -61,7 +61,7 @@ button-3 {
 	ifm_led: led {
 		compatible = "gpio-leds";
 		pinctrl-0 = <&pinctrl_gpio_led>;
-		pinctrl-names = "default", "extended";
+		pinctrl-names = "default";
 
 		led-0 {
 			function = LED_FUNCTION_STATUS;
diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
index 363f487f8c845..5373d1767b1e6 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
@@ -19,7 +19,7 @@ &cfg_eeprom {
 };
 
 &ifm_led {
-	pinctrl-1 = <&pinctrl_gpio_led_v1>;
+	pinctrl-0 = <&pinctrl_gpio_led>, <&pinctrl_gpio_led_v1>;
 
 	led-2 {
 		function = LED_FUNCTION_STATUS;
diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index 0fcffd168f6ac..d17a6911090e9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -27,7 +27,7 @@ &cfg_eeprom {
 };
 
 &ifm_led {
-	pinctrl-1 = <&pinctrl_gpio_led_v2>;
+	pinctrl-0 = <&pinctrl_gpio_led>, <&pinctrl_gpio_led_v2>;
 
 	rgb_0: rgb-led-red {
 		color = <LED_COLOR_ID_RED>;
-- 
2.53.0


