Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A797606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bv9ij71w;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RCCBqDy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sOefVvE+SvaOJobhD9Lq+MQnOiA2mnMw/mo9LTW48Yw=; b=bv9ij71wLyDBUGDQNd3P/Dkonf
	iFTTvwyK45NneicHXBWaMnGv+m4LqVvYDwtMN2P3LlPLYQvtQ0tGEoWWXhYQf/g+dOvBJHiij1Vz5
	E3p5ARJEtgtn/LllKXC11Ye63Dwi6JcKc5O7WXcar5/Eq4lVzHYeAm1lOmmnCl3ed0Av2WH8Fu/Dz
	HXFlLD5VqHGyhiSqw7qg4CZB7RjgNmORKAVKc94NLojGKjGx0bAewrH8gIX4/AGfvhnpp7BYLRVMN
	o90gjKpWZJ5l6zmMtoGIoHXrUMDweNO/UK+AcoBDfcWgLQaAx0GblglhC3ekm8FsjvF3aCxCK7tpE
	dpbUdB9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTny-0000000At3o-3Z3R;
	Tue, 15 Dec 2026 14:47:03 +0000
Received: from mx.nabladev.com ([2a00:f820:417:0:178:251:229:89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTnv-0000000At1j-0S7K
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:47:01 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF9CB102489;
	Tue, 15 Dec 2026 15:46:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797346012; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=sOefVvE+SvaOJobhD9Lq+MQnOiA2mnMw/mo9LTW48Yw=;
	b=RCCBqDy40spNuYBI7iFTG5z9pNbBIVtO4nWpdUezMJ9r5kmZMHJ7/s7L6fTc6NGweUNm1o
	KSdeoFZ+9U4PS6HrdcQk2XAbKf6fxZE0BTrBHEbiIrbQfRMShnACJWXIh6eaVvDPQRHhi2
	N3M+fuf6ZeZcvzZqr20UyllnmpcYACET47aZvEUHZLdcwWJ3PkT1s8mtMhhsPS9DVq+1uz
	iUAlmdevQnrk/XpDI6CYRIsUVWmj6QIUomQyFj1Qjw4sGuh6z2tAzFAhI69frD+gckmlgo
	GV4vP5TsVInfvovbdNtyzu1RJD2OtBD967wfSVlTO7tFezeF8EKn4BOAuBDDNQ==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Fedor Ross <fedor.ross@ifm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Increase KSZ8794 RGMII TXC DSE on ifm VHIP4 EvalBoard
Date: Tue, 15 Dec 2026 15:46:16 +0100
Message-ID: <20261215144632.172160-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_064659_373378_96E87943 
X-CRM114-Status: GOOD (  12.81  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The drive strength on the TXC pad was set to the lowest value possible.
This was a workaround for U-Boot. Because of the missing driver in U-Boot
it was not possible to add reasonable clock delays, which could lead to
non functional Ethernet. This workaround is not needed in Linux because
there is a suitable driver for the KSZ8794 PHY. Set back DSE on TXC to
the default value.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Reported-by: Fedor Ross <fedor.ross@ifm.com>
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
 .../dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
index c1a98ec2f4382..3ff939afa63f3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
@@ -81,7 +81,7 @@ MX8MN_IOMUXC_ENET_RD3_ENET1_RGMII_RD3		0x96
 			MX8MN_IOMUXC_ENET_RD2_ENET1_RGMII_RD2		0x96
 			MX8MN_IOMUXC_ENET_RD1_ENET1_RGMII_RD1		0x96
 			MX8MN_IOMUXC_ENET_RD0_ENET1_RGMII_RD0		0x96
-			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x10
+			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x16
 			MX8MN_IOMUXC_ENET_RXC_ENET1_RGMII_RXC		0x96
 			MX8MN_IOMUXC_ENET_RX_CTL_ENET1_RGMII_RX_CTL	0x96
 			MX8MN_IOMUXC_ENET_TX_CTL_ENET1_RGMII_TX_CTL	0x16
-- 
2.53.0


