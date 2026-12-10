Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D84606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWYpCqwK;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=zTVCPj7i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Jf2PZPrllQwMUjUC5GGWVAMsP9hZtUw5Kz/ow5yx+c=; b=BWYpCqwKuDk0ad
	yT+K7vE4ijAdCLL94hrq1U/LdkHGTqckb25+lrrXM/ixouBsZ2EssNrRo/nJFweAdxsoqkJUEOkkC
	dtcjM9tkSpM3o3xueXBFZV8qPYyvW5wB0ipJhVQLIGsUCYr7Rw8Qch+V0HnJKbznI4+IESil/UEsd
	ZjmSXNzXrVSLohq3b7ZcqQnWtIrOWnk19sIz7y0O1HixhtaOJyEkDN29bkhqgg2LKBCjn7qG+y93S
	RCO9rRRiu8F0BharWnSjxc85YL031eMzcs1MUbIVttequnldFW4JlJgK4EwyEUXj9gEqeQZzCbSyb
	3b74gZk2VTtAJr+4f45g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6R-0000000FVlb-3Yhn;
	Thu, 10 Dec 2026 14:26:35 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6E-0000000FVTH-0g4i
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:23 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6Jf2PZPrllQwMUjUC5GGWVAMsP9hZtUw5Kz/ow5yx+c=;
	b=zTVCPj7iTtQGY+SiDt5b2m/+0hBmlaW3EFWI+hVoh3v1yC2OdQP5EC4ECEIK020Laj8PlM
	KL6Khx80etyeqCKhipP2d2fVKyjHCcFp4yexKah3gKfy3NqZ1pSbNq3TqrwS00fHEZT6r3
	4FBvWn8hYX/WaLWJ0A8z367tw1shlmMZoBtu700ZFz43e5w1P2MRGkdmSyTwEGdquZUAdX
	rHnbi/OegmXLGUfWf48e9nxIoOtQDmA+BRJQTFmZDMdhyRRs4AYk3f+j5D8mT9WX5/L/Dr
	dEToc0SMIDWNms7vMGFJERwTmoLCvtfo7pjkfEz0gEjSghbcpGwD43CajDRA3Q==
Date: Thu, 10 Dec 2026 15:25:59 +0100
Subject: [PATCH v2 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-3-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=8lhUtznlP2F5faCLsOpYKtqiaAKmFoy57eFKFwV2x8A=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9esWPfLAel7b2xdwmHQuSTDPi/w4CGma4tF2Z6aN
 vltbU/pKGVhEONikBVTZJHit3htaxbrI3+sOgpmDisTyBAGLk4BmEhNJsMfjsJOyazjBu/e3Vp5
 qfJSPkPXjS1Oziqn+CbmlmUaxPK3MvwzMr99KfTNJqGtPW48uyZceSRbfeb0lT97L9YXrijcfje
 MBwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062622_360708_5C320F6C 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eberhard Stoll <eberhard.stoll@kontron.de>

Add names for LTE_BOOT and LTE_DTR GPIOs of the LTE extension board
and configure the pads in GPIO mode.

Signed-off-by: Eberhard Stoll <eberhard.stoll@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
index 324004b0eca3e..47341f277c1b3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
@@ -98,7 +98,7 @@ &gpio3 {
 	gpio-line-names = "", "", "", "",
 			  "", "", "", "",
 			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
-			  "TPM_RESET# ", "", "", "",
+			  "TPM_RESET# ", "LTE_BOOT", "", "",
 			  "", "LTE_LED1_B", "LTE_LED1_G", "",
 			  "";
 
@@ -122,7 +122,7 @@ &gpio4 {
 	pinctrl-0 = <&pinctrl_gpio4>;
 	gpio-line-names = "", "", "LTE_RESET", "",
 			  "", "", "", "",
-			  "", "", "", "LTE_PWRKEY",
+			  "", "", "LTE_DTR", "LTE_PWRKEY",
 			  "", "", "", "",
 			  "", "", "", "",
 			  "LTE_PWR_EN";
@@ -142,12 +142,14 @@ &iomuxc {
 	pinctrl_gpio3: gpio3grp {
 		fsl,pins = <
 			MX8MM_IOMUXC_NAND_DATA04_GPIO3_IO10		0x19 /* VDD_IO_REF */
+			MX8MM_IOMUXC_NAND_DATA07_GPIO3_IO13		0x19 /* LTE_BOOT */
 		>;
 	};
 
 	pinctrl_gpio4: gpio4grp {
 		fsl,pins = <
 			MX8MM_IOMUXC_SAI1_RXD0_GPIO4_IO2		0x19 /* LTE_RESET */
+			MX8MM_IOMUXC_SAI1_TXFS_GPIO4_IO10		0x19 /* LTE_DTR */
 			MX8MM_IOMUXC_SAI1_TXC_GPIO4_IO11 		0x19 /* LTE_PWRKEY */
 			MX8MM_IOMUXC_SAI1_MCLK_GPIO4_IO20		0x19 /* LTE_PWR_EN */
 		>;

-- 
2.56.1


