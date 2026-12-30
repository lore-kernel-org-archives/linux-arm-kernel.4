Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274B6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 23:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1fA0LwP;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RcuvFVm/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7LTUwXcF/yHWt88rDVkdlA9ixJRCsXOTDmc0fLhWEyQ=; b=h1fA0LwPO/ERPsMBQW2XgJY1f5
	ErbSTnoEDkpY+l4yP9RpX8TVESoITGAzGfUFGEQe6Jn0T60o1SygDBAIqpF3GpU4+c3ZO+3EgBZHa
	/udG2qoYWUYcv68EvT4ZVUoLODFIkkWDSapJVXnVz/Razhmx1qrYayyxiSRkSJy0Cymv5wNYJwvu0
	SMnqtTHb6iTv/icJktile8lA9P2L4lTGUsvMeL71FpPYw1NnEpE4nUIvqs4WUZcYbUEBOcLc1TCtJ
	e6MiYHfIyU5WaB1O/HlbqDvWcmwCFWaaSXJ5f8gfkkKYMIAPNfCKqyE8RtdeZETPsJ9nYJb0zVQCi
	2WPovTtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2zY-00000006c4o-11KF;
	Wed, 30 Dec 2026 23:22:00 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2zN-00000006bni-1myg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 23:21:58 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D8476102997;
	Thu, 31 Dec 2026 00:21:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798672903; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7LTUwXcF/yHWt88rDVkdlA9ixJRCsXOTDmc0fLhWEyQ=;
	b=RcuvFVm/MoW4k/90hBgf4RQKcdKo9cw78NQLcuxBG4l7Xv+Y/RUff/H5UbusUlESvL90m1
	gBFWZrIxld+KzLJN+4hUz+94wc2+/NjQXH+pHnv3lAr4mA3zAZ/vKreVBOVaGtQ3Aed7//
	utC5qnCYPO8eh6CxsgX52tE3NE6OvqhUjkzjeTl5I7jHixIEzMkHqN8BUAmhJpwXYnVpVA
	ai6L1p1QvC3grastd5mUdK0lgpxJvszn09l9pqlKvQsUpG3iR0U7i6PpS1wz/CtSx5sB0h
	rdZT6jJd9CEwbjbi8TaMUV7iPVq4ZykKoSS9y3oc0Y2nVZCJ9Q/RK7LIwUlX3g==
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
Subject: [PATCH] arm64: dts: imx8mn: Add missing PMIC pinctrl-names on ifm VHIP4 EvalBoard
Date: Thu, 31 Dec 2026 00:21:26 +0100
Message-ID: <20261230232135.376914-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_152149_695417_A2E51CD0 
X-CRM114-Status: UNSURE (   8.07  )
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

Add missing pinctrl-names into PMIC node.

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
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index 9ef2bdefd1dbb..d3e77e924c10b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -163,6 +163,7 @@ &i2c3 {
 	ifm_pmic: pmic@4b {
 		compatible = "rohm,bd71847";
 		reg = <0x4b>;
+		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		rohm,reset-snvs-powered;
 
-- 
2.53.0


