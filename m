Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE25A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 21:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZGWiSiOj;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IljsY1Kw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FO7wV1Gw37ez7OkKccdPVNVFcsJogWnSSVxbgyBAiIs=; b=ZGWiSiOj3C03EINwkkp+4YVHPh
	4pBJs+R0NwpTKU2XUp6DAOLPkB1T8O1Ha/lvp1T0COjvJvfih2YslN1DNOmKwOsm7C3IOzyNBF1df
	kPB/E8rdNtGIF1fjDQuiGmrtpJdr09g+TYtFCBCqPWUOiC+ELaQD6vL2K+BP5moTWX2QxxgcW5sRB
	QNfZ6cq63xRZuWlaeXeaUDQ9dwx2xGLoWJ+wVswxFzEE9elOSW7UVdvHJsF4cM/2QY54/1gUrREuB
	bK7wSMG+4lArkykvpW4Er9JEhxLPsV0jiPHMMLi5qGfqR6BhWAdfZ168irj2N2Hn7FFIuEf6DhZJM
	iHtO5YPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj18O-00000006Pma-0nu9;
	Wed, 30 Dec 2026 21:23:00 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj18L-00000006Pm9-2Q7Y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 21:22:59 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E1C310D189;
	Wed, 30 Dec 2026 22:22:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798665770; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=FO7wV1Gw37ez7OkKccdPVNVFcsJogWnSSVxbgyBAiIs=;
	b=IljsY1KwE6Yj5Z8K34J7D97O8xG73ss+QebtIUJhwlw6KNPCeikuPjfYRmkeefeSVEocfu
	y/+/qXZaCVWP59sOlXmHRrwonHgON6+KKF/xNyqPujAITmoI1ua2Ozl5ljXpRMf4hh2VDf
	UJv+M8Hu7uacJFhxs411rzP3lzvHOplTM6dW0gPK1X8eBJsSKczj9fxUuY1PbYej0kZIjF
	zVG/6A3SF8yLIMm3OtQYBJe0ukXapRZgrkdqEGrg+zLyo7U/0Kx8K9Ks77Bts/FivoF9G2
	+ChZWv+852wCxx8EzwAn4AY9G5QsYaIYkAn3veOM9HX4kosCttVGmLFItxjw1Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 22:22:19 +0100
Message-ID: <20261230212246.346447-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_132257_837225_9DFA846A 
X-CRM114-Status: GOOD (  10.66  )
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
superfluous "extended" entry from pinctrl-names.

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
 .../arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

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
-- 
2.53.0


