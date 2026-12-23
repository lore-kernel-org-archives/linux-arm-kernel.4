Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07BF606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=viDpOLqk;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XAUh841G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=; b=viDpOLqkbDAB8d
	vHbEbxHNYQ2uzUut6upOiUbqH8xAhH0M9zq3tXOYbHVKZjfm2XAS6z5DzpACpfg/9qGE3geT3+C5D
	GeefRx1jiMAdytYYCYFagtkeupnCUyXNrL4hsibFphtG8/nvFCGK7qP174lCLoReLpHcQ9YimyN/m
	TTuRFBw2Tjd7FDsOrmq/lwuOPvxKsIMZCRY9Y/VIH1Bj78PGYNgF8ACAstmidxEckKuSQ4hh8ZK4+
	qzqyUCFLWmZyCKVaUJ1Be60HJq/IHVOYx2RO07+m9oLchWDzYnRlF3N2CVmQbnrRj4hRZsHcXqD1O
	qMsgKfiznN1BBLvSzq7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnF-0000000D09c-2KFD;
	Wed, 23 Dec 2026 10:42:01 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnB-0000000D06a-1XLw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:42:00 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 91B8E22B0E;
	Wed, 23 Dec 2026 11:41:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022511;
	bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=; h=From:To:Subject;
	b=XAUh841GRimpvgAS1LuEIitSmTWpZFGHd2JYhirFfkb7Hl9vy29AKzW+b07LLRdiD
	 36DySPRHLHCczHvdCQxvc/b7RtJqB1960X89KjkdVqYqpde6QGRp10fPU5ynfuwbfr
	 xCiQ46gT5BgbkazR30KDIRvMEpKEaz5WFtcV/7L73K6lgtejothU4GVV8fz4zxzR4Z
	 McbgHH/X2IBzJ5ycb76AXo+xD9RZRTgYdBM2s07bgTKrEU620/8CcBF9tw3hNXolsR
	 p5LSunkO/uliETlRTYU/pYZDoU3tXRYhHcTH/IFvmsIPIBsZY7dKbXxuYWlXYcHMcz
	 T/D88qK5Ug4eg==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 2/3] arm64: dts: imx8x-colibri: configure ENET0 pad compensation
Date: Wed, 23 Dec 2026 11:41:38 +0100
Message-ID: <20261223104142.130916-3-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_024158_276852_6875BCB4 
X-CRM114-Status: UNSURE (   9.75  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Configure the ENETB0 and ENETB1 compensation control pads for 3.3V
operation.

On Colibri iMX8X the ENET0 RGMII pads used by fec1 are tri-voltage I/O
supplied with 3.3V (VDD_ENET0_1P8_2P5_3P3 and
VDD_ENET0_VSELECT_1P8_2P5_3P3). For 3.3V operation the i.MX 8QuadXPlus
datasheet (IMX8QXPIEC Rev. 1, Table 30, note 1) requires PSW_OVR = 0 and
COMP = 0b000 in the associated compensation control register. ENETB0
and ENETB1 reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V operation,
and with that value the link comes up but no traffic passes.

Ethernet works today only because U-Boot configures both registers
before Linux starts.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
index 8f04bc3decda..4531633f76b6 100644
--- a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
@@ -664,7 +664,9 @@ pinctrl_ext_io0: extio0grp {
 
 	/* Colibri Ethernet: On-module 100Mbps PHY Micrel KSZ8041 */
 	pinctrl_fec1: fec1grp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
 			   <IMX8QXP_ENET0_MDIO_CONN_ENET0_MDIO			0x06000020>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_CONN_ENET0_RGMII_TX_CTL	0x61>,
 			   <IMX8QXP_ENET0_RGMII_TXC_CONN_ENET0_RCLK50M_OUT	0x06000061>,
@@ -677,7 +679,9 @@ pinctrl_fec1: fec1grp {
 	};
 
 	pinctrl_fec1_sleep: fec1slpgrp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
 			   <IMX8QXP_ENET0_MDIO_LSIO_GPIO5_IO10			0x06000041>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_LSIO_GPIO4_IO30		0x41>,
 			   <IMX8QXP_ENET0_RGMII_TXC_LSIO_GPIO4_IO29		0x41>,
-- 
2.47.3


