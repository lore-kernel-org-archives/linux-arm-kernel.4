Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27C2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bCBLOFZc;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=S4QT0Qdw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K9Krkjf4R1H2dLZQ/EAjBxLix3yJF6Cv+J/OGCaiMq4=; b=bCBLOFZcqAO8WjRWLAJ7XBNANl
	q6PqAJFsxKEUzZn4NUZeO4ZQp+ZWh5VUZP5n67mwWt9IaXE+7y1XWt3+BUN0aH7G4tiq8JFieI+eM
	yU+DehlF8DtchIOZN96fjZ8TOn48PojsX7d+5NgXsy9LKRvjiwxBIW8Qq4mqA4TNwKC383DbE3tsU
	zJlq2812lkaz+O5jX8Y5/ejvMraK25Bn/twgh2mb0ApMYc1KLSU2nWdbuC7TXUnWQ8KEPtoYNSEv/
	ztm1wYTT/622uH7ui6nNgtgnKE2Ty0q9uFrrBaStl8LgcGuHIvClwbNG/amQOq9T9NpiWm7M7Tyi1
	J+z4JZ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabLd-00000006Qf5-0Bjh;
	Mon, 07 Dec 2026 16:13:53 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabLR-00000006QZN-2KXj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:13:51 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 2028C1F8DA;
	Mon,  7 Dec 2026 17:13:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796660019;
	bh=K9Krkjf4R1H2dLZQ/EAjBxLix3yJF6Cv+J/OGCaiMq4=; h=From:To:Subject;
	b=S4QT0QdwWQ/kcaTZJXfaxaAYfHoYmTUSMyphr1HpgC/f76WzN89GYR0ZPetU/XDEh
	 xaR4DT5LKgOk2JHWsgFg7cFpWuZFnDmqIU+L2AAKo+Tm1q4j8E/FJbuGvG2bIxJS20
	 lMjXFviGlZHF6FoywMDzMpIyh+jgH43fCq03Lely0XsNRfWCmYtVFBQxtDQWepi7p6
	 /YvCtYpSTW3IYFYsXsgiWxEx9gBpfwfWj8PkAUhOg7MSBi5xPHRpXIIs4A4hkw8SQH
	 q+AUiDJqLqWLE/BudM6az+RdPoFLYEnO9DjA+dR8yiIe1kDy6NlJpyhJw1s5NRXQDO
	 Ny+cJp9rKTW6Q==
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin comments
Date: Mon,  7 Dec 2026 17:13:34 +0100
Message-ID: <20261207161335.353425-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081342_300705_59AE3483 
X-CRM114-Status: GOOD (  10.14  )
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

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v2: dropped Fixes tag (Frank)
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


