Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64681606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loKs5UAi;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UqLiA8qd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T1tkAgDKGg84kPskfHPt8XkACt8zIoc6LaNGVmC7xqA=; b=loKs5UAilCZaxs
	0eUFo0/jRWnerJOb6m7ecvaWUge1uQ6UbOTk8Cye2cnG21ScJRvnG9OESqnRpMTutWRkckpLob1SW
	ussuqu8tU9cAX+RdjRlBxD44yhJRwiRgzugtNUQk6c/c7OmTyL8MovhOCLf8oWq9+b+0xQwT8sIT6
	Kl4S/5w2l+qx1y/HTSaGtS05Xz5N4GN6c3m3bsFTFmhTFCbl8mrLX1/J9yx3yWYWw6NzrW40L7hBx
	+6XBxVt04Q/TNQ3n1j2HLu0gL7SY66IQawu/WFh4E2JTgYRENzhWwLb8ZPPJkoRbWZOA3aqBSOSiI
	TKqEsb9gvwa2PKXZ7PBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HS-00000001Qo8-3VGt;
	Fri, 11 Dec 2026 17:19:38 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HG-00000001Qf1-1pBH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:29 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 6D7FD234CF;
	Fri, 11 Dec 2026 18:19:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009560;
	bh=T1tkAgDKGg84kPskfHPt8XkACt8zIoc6LaNGVmC7xqA=; h=From:To:Subject;
	b=UqLiA8qdjBRpXSChDm1yVfI+/qV+lQ4PL+xtCUUdoVx+K9VTCIHVxRvihHeAcY5XD
	 5Ynfe9OR92B/MU3wDQJ6TNKj3rhkWcTu8E91YsH4FmIrHz32wSOpxpaEtCDF9q+yoD
	 k+A7plIdjp8iBtIcr2BXctfRaDnoXXokOI3JPhuXjTKWFCUoGr/YHqhWY9hPurAueM
	 l29slMI87k2GPLCq1Gx4ogiB2pLKrJNjp0NhDt3e2PdLqrkuC1hYVxlcxwvkbjAv2r
	 CfWkmrMWlUSxbjTG+4ffWrX6Abxs3AgRhOyJrBjh2ggK4htv1x0Ft7CWbN2QEgFmDG
	 dxFCRmHyGA22g==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 6/8] arm64: dts: ti: k3-am62-verdin: Fix pin group node names
Date: Fri, 11 Dec 2026 18:17:41 +0100
Message-ID: <20261211171745.213077-7-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091926_731429_D869D7A0 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

The AUDIO_EXT_REFCLK1 pin group node name is misspelled as reflock1,
and the MDIO pin group is named after MDIO1 while it muxes the MDIO0
pads.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
index 3317da6c8457..8388a4d1c54e 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
@@ -528,7 +528,7 @@ AM62X_IOPAD(0x01d4, PIN_INPUT_PULLUP, 2) /* (B15) UART0_RTSn.I2C3_SDA */ /* SODI
 	};
 
 	/* I2S_1_MCLK */
-	pinctrl_i2s1_mclk: main-system-audio-ext-reflock1-default-pins {
+	pinctrl_i2s1_mclk: main-system-audio-ext-refclk1-default-pins {
 		pinctrl-single,pins = <
 			AM62X_IOPAD(0x00a0, PIN_OUTPUT, 1) /* (K25) GPMC0_WPn.AUDIO_EXT_REFCLK1 */ /* SODIMM 38 */
 		>;
@@ -563,7 +563,7 @@ AM62X_IOPAD(0x01d8, PIN_OUTPUT, 0) /* (C15) MCAN0_TX */ /* SODIMM 20 */
 	};
 
 	/* MDIO, shared by Verdin ETH_1 (On-module PHY) and Verdin ETH_2_RGMII */
-	pinctrl_mdio: main-mdio1-default-pins {
+	pinctrl_mdio: main-mdio0-default-pins {
 		pinctrl-single,pins = <
 			AM62X_IOPAD(0x160, PIN_OUTPUT, 0) /* (AD24) MDIO0_MDC  */ /* ETH_1_MDC,  SODIMM 193 */
 			AM62X_IOPAD(0x15c, PIN_INPUT, 0)  /* (AB22) MDIO0_MDIO */ /* ETH_1_MDIO, SODIMM 191 */
-- 
2.47.3


