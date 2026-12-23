Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE9B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=soXu36/T;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=pULSCbmD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7a2nQjPG1OSUvGuZsGzu1KyNO32NIpm8ObuEol3wyJA=; b=soXu36/Tel1ILc
	3QS/9jq9eldRP6AR9ShkAgVq/6Vs9xP7xs99zlhT2nyAzwHkmhkRv+lyetjo7iLNRiFwFCRE6zH3V
	YK0VVwZC4WkQf3GMz89WMKdnzmr+oGaTgFH8bvCsw7+eoNT0/V8fc/dzA5Lmlhf5OkGKS8wZdQxY6
	WYYEiY7fKfTNjXVyQ7jOT+qWcz+MwyNqGOdyH7FkNyB54x3tcFD1viMlmSCjflHNr3Rf0DhMJFOrO
	FIPEHguLifDFRzB8cWbHMiTbQGD0qLXKvs40EM4/XvRluEkhJK1E39bc/EmrfyO4wb8fVNINOyLCx
	29ebjJIUkK7aMAGK6DFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnf-0000000D0Gf-3cwy;
	Wed, 23 Dec 2026 10:42:27 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnB-0000000D06b-1KXx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:42:01 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 4B91622D29;
	Wed, 23 Dec 2026 11:41:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022511;
	bh=7a2nQjPG1OSUvGuZsGzu1KyNO32NIpm8ObuEol3wyJA=; h=From:To:Subject;
	b=pULSCbmDifEkWzp7GTWjbXANmBCzRe7DXwAgOzLul5EGaXmLwwHmdqhuNRmOE8BIs
	 AZpRYB3YO8Kr7jyex4h/wXNxwM8sS1wzRrG6jb8Ih1DOrWBlsb0x4fuYTsGTTuWvCd
	 gGk9i77qq8vBE757w5Q33v2xJ22GHv+SK1xof7YJDRfn49Wwxmj+sRi7E/P2HbgEOE
	 GagklO/TkmE3xSJYE3qjL0a0TbD4gpSleZaJbSKMgotH0qAmVLuXm5SVKETCDo4asr
	 ILWNy7IYUklUQkeno6/75pY+zgQAmLtTSpwTTl8M8slK2F2AJw56vkHjC/+f03fbwE
	 Wzej9lkJtiuyQ==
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
Subject: [PATCH v1 3/3] arm64: dts: imx8x-colibri: configure LCDIF pad compensation
Date: Wed, 23 Dec 2026 11:41:39 +0100
Message-ID: <20261223104142.130916-4-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_024158_264894_437EFD3A 
X-CRM114-Status: GOOD (  12.61  )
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

Configure the GPIORHB compensation control pad for 3.3V operation
together with the parallel RGB LCD pins.

On Colibri iMX8X the ESAI0 and SPDIF0 pads used for the LCD data lines
are tri-voltage I/O supplied with 3.3V (VDD_ESAI_SPDIF_1P8_2P5_3P3). For
3.3V operation the i.MX 8QuadXPlus datasheet (IMX8QXPIEC Rev. 1,
Table 30, note 1) requires PSW_OVR = 0 and COMP = 0b000 in the
associated compensation control register, GPIORHB, which resets to
0x14b0, with PSW_OVR = 1 selecting 2.5V operation.

GPIORHB is set correctly today only because U-Boot configures it before
Linux starts. The setting takes effect when the LCD pinctrl group is
used.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
The reference manual does not list the pads served by each COMP_CTL
register; NXP pointed to GPIORHB for ESAI0 and SPDIF0 pads in:
https://community.nxp.com/t5/i-MX-Processors/GPIO-Toggling-Issue-in-i-MX8-DX6-Board/m-p/899623
https://community.nxp.com/t5/i-MX-Processors/i-MX8QXP-Pinmux-problem-with-SPDIF0-RX-TX/m-p/1266665

U-Boot on Colibri iMX8X has written 0x000514a0 to GPIORHB since 2019,
and these pads have been tested and working in the field with it since
then; imx8dxl-evk.dts and imx8dxl-sr-som.dtsi use the same value. The
extra bits 16 and 18 are in the read-only READ_NASRC field, so the value
is equivalent to 0x000014a0: with U-Boot writing 0x000514a0, the
register reads back 0x000654a0 on a Colibri iMX8QXP.
---
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
index 4531633f76b6..5f62038d00e6 100644
--- a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
@@ -793,7 +793,8 @@ pinctrl_i2c1: i2c1grp {
 
 	/* Colibri Parallel RGB LCD Interface */
 	pinctrl_lcdif: lcdifgrp {
-		fsl,pins = <IMX8QXP_MCLK_OUT0_ADMA_LCDIF_CLK			0x60>,		/* SODIMM  56 */
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB_PAD		0x000014a0>,
+			   <IMX8QXP_MCLK_OUT0_ADMA_LCDIF_CLK			0x60>,		/* SODIMM  56 */
 			   <IMX8QXP_SPI3_CS0_ADMA_LCDIF_HSYNC			0x60>,		/* SODIMM  68 */
 			   <IMX8QXP_MCLK_IN0_ADMA_LCDIF_VSYNC			0x60>,		/* SODIMM  82 */
 			   <IMX8QXP_MCLK_IN1_ADMA_LCDIF_EN			0x40>,		/* SODIMM  44 */
-- 
2.47.3


