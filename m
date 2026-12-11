Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF534606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YGP3txrU;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=f07vQWgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TOducyG0eKKBUDuAxJsnnAETmSWw7WU9dD8WHnUQjRc=; b=YGP3txrUXiJHsL
	hERueFdv7svou4sMMFhhkrlZcPG0kURE7kGEafybROmZZ6GCvPXgL6VMGpDcyTFUwii1r+JYU86q1
	0xixEebjj0mHsP03VqwOLbFSygdMUNAxIGwT2IpccniYo9NKwVRZ1sVFt00CQjJxaF5OPVPUSwTre
	KU/AylTUYUThfirGTAaNYEwemuqiLLg571Ojk+0W0q1gUAbCioRBaiyJQWMXSS5uAm9FXoo1YCPme
	X+3bp+UwrF0vgTXg53x+VKLJp3JaUrNzjmwYNEib2Gc069xD893OXXfX5u8fdXd1/0LIusiQo/OGn
	hTfmwkUwYAQSp/hw/y1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mr-00000001SRW-3eL0;
	Fri, 11 Dec 2026 17:25:13 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mk-00000001SNJ-1BSh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:08 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 20310234C2;
	Fri, 11 Dec 2026 18:25:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009904;
	bh=TOducyG0eKKBUDuAxJsnnAETmSWw7WU9dD8WHnUQjRc=; h=From:To:Subject;
	b=f07vQWggObsKGRaKEsv09oUpSriYXs9S4Aet9ZfMu5+34CcyK0W/0XjY5VTEcaG+6
	 QLqQuW5CYSoh/7ckwV0zk8WqYepgjbp3leQQNa0oz9SRdUoCtdHR1Z+pTllp8ypG5M
	 W5fh2IfMibMnNsOgeS3yq1Fy0wur+xgwO4birvDjchUWoTSIsG3VZ+t/SroD7a0iTX
	 i4YQJVVhETTROsafU+sSL65RJt/thRVWVtz84qSkMx22FNUyjTlR86FotN+SESZWe8
	 yDmNeh/1kPhORZ9yB+fuJd06dRoE/rwf+ji/5mywAx6MGrXmgJGV+OsTpI731Kike+
	 U5OVJ5Fzm+vnw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/6] arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
Date: Fri, 11 Dec 2026 18:24:49 +0100
Message-ID: <20261211172456.218207-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092506_478368_AA241B7F 
X-CRM114-Status: GOOD (  10.15  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

The Zinnia SODIMM 143 GPIO pin group uses the node name uart8ctsgrp,
the same as the SoM UART_2 CTS group, so dtc merges the two and
pinctrl_uart8_cts muxes the pad as GPIO instead of LPUART8_CTS_B.

Fixes: 828a9ac30954 ("arm64: dts: freescale: imx95-verdin: Add Zinnia")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
index 6409a6ead713..5717e6a8db16 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
@@ -412,7 +412,7 @@ &usdhc2 {
 };
 
 &scmi_iomuxc {
-	pinctrl_uart8_cts_gpio: uart8ctsgrp {
+	pinctrl_uart8_cts_gpio: uart8ctsgpiogrp {
 		fsl,pins = <IMX95_PAD_GPIO_IO14__GPIO2_IO_BIT14	0x51e>; /* SODIMM 143 */
 	};
 
-- 
2.47.3


