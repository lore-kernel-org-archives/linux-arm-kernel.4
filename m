Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9320A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KzjAffyl;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=j5wqv2JG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OgaGfSYMnkLyxlC3+gdYCplN0x5ZPmUfkNCeBNTFf+s=; b=KzjAffylCwLEwE07XcpYk1EwPX
	4M5ehc4n7C1yloS+ExHEls9YiuwYjszeqmX/R9rIXVntt4gZLCwSIROyxlEDQPezj9BabteTVP/Gg
	LVi3v7wGzqnDNrTMhpaubpGpJ47NSldgo/Xz5C5XblGnB7TU9Lx1c5CHjT2v0AjF+PJy8IIkz1jqw
	v90O45ZIjVCKgFSYmXCPrOSMPD1kaCFUfLJDWai4LZu2Gv29UUxlVZXQmLsT6y9HUNytBVy7N6rbU
	U9isJBI16phdti5patBMhg78wFZ6DWdOwTDlw5rD6BtmKEbsu+lJ0VYvrXc29EY/bgoj2EwcrpR0E
	/88+pU4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZTe-00000005wOt-1Qoc;
	Mon, 07 Dec 2026 14:14:02 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZTc-00000005wO6-0PGr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:14:01 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id B2F751FC02;
	Mon,  7 Dec 2026 15:13:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796652837;
	bh=OgaGfSYMnkLyxlC3+gdYCplN0x5ZPmUfkNCeBNTFf+s=; h=From:To:Subject;
	b=j5wqv2JG6T5vfViokUu4oBlfKgYbotvUWM3N09iWNBRDDHsF2fWIx4NiFbfUqkxPv
	 gHli36O2NYb3kHcGYWDQVY276i0eJzIxfnhDo7NhRlPgWyms3xi0roAFXIWO9FbjRR
	 gqkN/RrpW5jI4Cfkd3lPNM7Y7gDSm9vh3hSfHmXaxyeL6FXvgV4HQd0SHfF542eJRh
	 zHWzCf8HrVOXuXQur6NDe6T+bas4oWA9+6qSeKaAjaYNSsSTw9FqkmXsWEHYmPscmy
	 w1XCMUUDADoGrZtBG1l7zD1+pvmnN45MdSVdQuM4jgv4xjr7NMbseekz18DXtzOqxi
	 7LVib5dMbwQQQ==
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
Subject: [PATCH] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin comments
Date: Mon,  7 Dec 2026 15:13:38 +0100
Message-ID: <20261207141340.300206-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061400_295671_5370BD90 
X-CRM114-Status: GOOD (  10.36  )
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

The pinctrl_uart1 comments have SODIMM 25 and SODIMM 27 swapped.

UART_A RTS is on SODIMM 27, connected to ball D8 (SAI2_TXC, muxed as
UART1_DTE_CTS, which is the output in DTE mode). UART_A CTS is on SODIMM
25, connected to ball D9 (SAI2_TXFS, muxed as UART1_DTE_RTS). The gpio6
gpio-line-names already match this.

Fixes: 12c8aa9b8d41 ("ARM: dts: imx7-colibri: add clarifying comments")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
index bd66745312a0..ad192d6701aa 100644
--- a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
@@ -943,8 +943,8 @@ MX7D_PAD_GPIO1_IO11__PWM4_OUT		0x79 /* SODIMM 67 */
 
 	pinctrl_uart1: uart1grp {
 		fsl,pins = <
-			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 25 */
-			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 25 */
 			MX7D_PAD_UART1_RX_DATA__UART1_DTE_TX	0x79 /* SODIMM 35 */
 			MX7D_PAD_UART1_TX_DATA__UART1_DTE_RX	0x79 /* SODIMM 33 */
 		>;
-- 
2.47.3


