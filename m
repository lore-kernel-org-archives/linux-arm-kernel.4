Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34865606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 21:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bOYah9iJ;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hKBvGFFK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nCpl8eWjKHO8ehSXchufJWCx/rRJ4zazh02YcxC0Snw=; b=bOYah9iJDZ/qnvyBkrKO+07iQD
	NJdKnchbJWx/0Ok31IiMkQ2O6pq/4Y+OPXIUNIMJHGcmss+uZWFLbaJA9kMD+/HRSWI7/uxr/yBkQ
	/8TlXRI9jbheQTmq1qdchLHp1dQ53PsNBWxEMteKCrRo5hN2peI9V6JRvt28Nq9Jrke2wKaKzF2nF
	UWIK+lgAMev8nLy1cng25Wu0ZoaNfSn40jOhDRy0p7w+Ls6VaV8f7T99iE1IM0GgOr/ONFIZhKqBx
	G5rFf7RuHHOpA7WlYYidUSbet7pln/VennLDQ+7JtbFva2NysA2qSajn9v72oh2wQkP3RveZIEz38
	ClGPrsAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1hj-00000006RU1-0QhS;
	Wed, 30 Dec 2026 21:59:31 +0000
Received: from mx.nabladev.com ([2a00:f820:417:0:178:251:229:89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1hg-00000006RTU-1X7n
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 21:59:29 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 658C610B4D3;
	Wed, 30 Dec 2026 22:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798667962; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=nCpl8eWjKHO8ehSXchufJWCx/rRJ4zazh02YcxC0Snw=;
	b=hKBvGFFKmuftLz956Y5KD7lreY5Tc+7OG3qhOyCEO4su2hAwquWUzikeaIZQvijGxFtoA3
	tuXc+MOB8hNhOkRjHz6KQNLaSDKWAv3wuHACCpqgjqZ1R1bbetPVh6JDA6mnyJxWGr/DB6
	f8N1Igzmbw9JOoQXFzIvPDmm/ujYRrcSGm2lH1Ufhjko+L5xnrlPxR27EpMmz1tFXAs1xi
	EZfs/oLFqmlk2ZNPnBz1/1jFpXL/khH4PvsXT1qJgCwhctZqI1GqcN0W1H+oaDi+wo4vaD
	s+HZTY3W3PwnSjKDRh3kiCD5L6yKlcQBRTL03SL0f88qQaG3T9SDSPzB8Ozq3Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Split RTC pin control on ifm VHIP4 EvalBoard v2
Date: Wed, 30 Dec 2026 22:59:02 +0100
Message-ID: <20261230215920.352695-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_135928_545005_9A745DE0 
X-CRM114-Status: GOOD (  10.95  )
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

The RTC pin control setting should be in a separate node, not conflated
in i2c1 pinctrl settings. Move the RTC pin control settings to separate
node and update RTC node.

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
 .../dts/freescale/imx8mn-vhip4-evalboard-v2.dts     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index d17a6911090e9..ddfab6e2795c9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -81,6 +81,11 @@ can0: can@0 {
 	};
 };
 
+&hw_rtc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_rtc>;
+};
+
 &i2c1 {
 	scl-gpios = <&gpio2 6 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
 	sda-gpios = <&gpio2 7 GPIO_ACTIVE_HIGH>;
@@ -160,8 +165,6 @@ pinctrl_i2c1_gpio: i2c1-gpio-grp {
 		fsl,pins = <
 			MX8MN_IOMUXC_SD1_DATA4_GPIO2_IO6		0x56
 			MX8MN_IOMUXC_SD1_DATA5_GPIO2_IO7		0xd6
-			/* RTC_nIRQ */
-			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
 		>;
 	};
 
@@ -206,6 +209,12 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
 		>;
 	};
 
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
+		>;
+	};
+
 	pinctrl_uart3: uart3-grp {
 		fsl,pins = <
 			MX8MN_IOMUXC_SD1_DATA6_UART3_DCE_TX		0x142
-- 
2.53.0


