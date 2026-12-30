Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66399606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 23:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q76f4PhT;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bHzzuASu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=; b=q76f4PhT4IoiPG561FeZUUV9CQ
	/fsEqk2rtC1l7XO8i0PSZDwGxqV5v2PvKsJc1xmSK0AjIKX6aRxI/K4XCHcYM/xtSS4RWuTWlfUGv
	x/oh5yvEawZ0zJ2LlRgZ7Zl99jrwGBJ80fbfJxZr3L7E+wrA2xMq8AO7FtY536VcAgRnhvy7eH5AY
	qnNuq6QwocCGdN8tT8N792mwPWGB4VOlV2q7gEbj2ZhidXxu4SfnhvMflCMqyCyssfWfsXz9FSSiN
	WJXk6WLminO4UO8qvBXsF+fJH+gZuqiA6rtwRCklNb+13EkBYfpeXMuA2G7scVV0yNnE3Ir2Q2gcy
	2N1Y0GXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2zx-00000006cTu-1yd1;
	Wed, 30 Dec 2026 23:22:25 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2zp-00000006cN1-1Gau
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 23:22:23 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 04A2E108AA0;
	Thu, 31 Dec 2026 00:22:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798672931; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=;
	b=bHzzuASuFqhOZpIppSl1s0AUF6TV1EBBaV+CWlRJSUBRS1h8jY3iWyCOHfSesRNEA8sLSn
	A1qBlfQwqU/WBCPdbCeBENxh4qYO7PDSiv26vYMuI03CYLyqv1srsTWfJQvicLP8Q/NLBt
	POPfqVKDHfuyOpELnNQozteylbsLSU8fd5DPAX61SIPfeQrJjlVKvqQCZADo5495NVwSkw
	nPBMltbgMiq9kRrirzTb+cRwqneqp014ytKzhJNh5GXQr8ihWl25oGZbNM8+MMKVWo0gSj
	d1BcAWx2iOnMFR92MNj8RK9OBty3f8DkpA0RU0XBZjjYp2QB1AvHlItYwpeP5Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Disable RTC pull resistor on ifm VHIP4 EvalBoard v2
Date: Thu, 31 Dec 2026 00:21:49 +0100
Message-ID: <20261230232205.376943-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_152217_502958_1232A149 
X-CRM114-Status: UNSURE (   9.80  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ifm VHIP4 EvalBoard v2 is populated with on-board pull resistor for
the RTC nINT signal. Disable unnecessary in-SoC pull resistor.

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
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index ddfab6e2795c9..49f9b8398cad9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -211,7 +211,7 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
 
 	pinctrl_rtc: rtc-grp {
 		fsl,pins = <
-			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
+			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x16
 		>;
 	};
 
-- 
2.53.0


