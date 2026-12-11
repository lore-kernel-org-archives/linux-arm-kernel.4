Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D110606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bbXk6iHu;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=QmkI1F8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TbJOJuwrpLX33GRAIUNCCx4gtZVKVRGeMtuhs+jCd7o=; b=bbXk6iHuayM+nS
	zcJ6yY9SWR2wm6QS3eakL18E69EZMBIKae8gzJwW90AjzMMJhQVM7JqMJ+5u9fO1/d2wCrFqSNBAf
	frslbg+lYHzB5JNbC3OhGLRPhif9R2kmwnhmH5f3A4GvS7e2QL63qs+Ig3cBWANl6QzZ4uhb0ZTIP
	3UDsiqZg+bUk7ddWqEpvJGp/AV+AwKqT978ddscdOt8DknkpGR1qISygJbKGqfVIYahsi8q7TtklK
	2i22mDJf0mZYvHR0hLlKkmlqAoXTs+566Q3FyW/GJI4DhBoRGlW+gMYbUTWPMf6lmSOQHR6ufbZz3
	tHiRq2YRCzG5UmyVHdhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ms-00000001ST1-2N8v;
	Fri, 11 Dec 2026 17:25:14 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mn-00000001SOP-0bhJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:11 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id F346C234CD;
	Fri, 11 Dec 2026 18:25:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009907;
	bh=TbJOJuwrpLX33GRAIUNCCx4gtZVKVRGeMtuhs+jCd7o=; h=From:To:Subject;
	b=QmkI1F8BcBrzN5ghp6zcV+n1dC22Olrg4fvnf4XHSRzXMIPJtnhifNtAdmmvw2c9+
	 XhKnm1uo0EvLnvdqNaxomFSaqS+fTdzejyYP+YZ11fe0Yt1mA1ur8B3d2Z3aovWeKI
	 pAhSsJU8yAszQYefaAf7JDccQU1AoJ/VwxyMcyjGRXgnKDU9oVkkdCuUFV/+MLKWBF
	 mt0dePTYK03BAjf2E0iaYZSaNxSVXKMn29La9r55BV8e2H0LtmPKJWb6K+1oUYNhMH
	 R/MQ0p5KMoVHTLu0nYD75/9Db5Y442qhz5eWgz7FULtfXY+aaYYIUmP0JNOz22XbGD
	 TzbAsBZwFmR2Q==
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
Subject: [PATCH v1 5/6] arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
Date: Fri, 11 Dec 2026 18:24:53 +0100
Message-ID: <20261211172456.218207-6-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092510_605858_19334DFA 
X-CRM114-Status: GOOD (  10.44  )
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

The on-module KSZ9131 interrupt is on GPIO1_IO10, but its pin group
pinctrl_eth_tpm_int is never applied, so the active-low line keeps the
pad reset configuration, a weak pull-down without Schmitt input,
instead of the intended pull-up.

Fixes: a39ed23bdf6e ("arm64: dts: freescale: add initial support for verdin imx8m plus")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
index ae8aba856240..7988a89b3b65 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
@@ -260,7 +260,7 @@ &eqos {
 	phy-handle = <&ethphy0>;
 	phy-mode = "rgmii-id";
 	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_eqos>;
+	pinctrl-0 = <&pinctrl_eqos>, <&pinctrl_eth_tpm_int>;
 	snps,force_thresh_dma_mode;
 	snps,mtl-rx-config = <&mtl_rx_setup>;
 	snps,mtl-tx-config = <&mtl_tx_setup>;
-- 
2.47.3


