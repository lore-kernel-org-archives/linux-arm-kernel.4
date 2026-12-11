Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0ED606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JqXwxu/w;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=PrV1f2BH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oYKuSewkVPurkFZRAKkWQuUQv0+EqkObHytmdBaWSAk=; b=JqXwxu/wWVNLgA
	teTgg0FLnvBv8nJW2vB53lx41oMdTbsdqjRKyJnf6UbbkXpGbDuCixEu9gDbjxLk296lL09nFAwqA
	r4zTccas8H1dy5kfJSEt1NKb7kSDLQihuBU+oTMaOr2CC3WZrLrRY7PkFr7SZGsFiNkEWEonsEOIa
	jt2w2mUOBLkwcEQhpp5GgVMUqoZp9OjuSRnjv2pWkWb9Aitk9pghnjnfEsXT4wXE70Oc06pr20kx6
	xzmKSPJSZ5CBXO+7a8DCZsX2CJW/U38sn/zYVDe8/xqRpNJhXYOktNBwufJNdxRyvqbM1U5jEjxE0
	pB5vf0qnJgtg9bhOBeCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HS-00000001Qn1-0zgl;
	Fri, 11 Dec 2026 17:19:38 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HE-00000001QdG-2bI2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:25 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 69E8B234CB;
	Fri, 11 Dec 2026 18:19:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009558;
	bh=oYKuSewkVPurkFZRAKkWQuUQv0+EqkObHytmdBaWSAk=; h=From:To:Subject;
	b=PrV1f2BH+CpklZczjUd08kMPMzmEMtPlblp4DuVLS5R0puZhrCi7rvijCuYrhL0fD
	 a2Rspzuq44B0H6quRvMuDv90h42WsfoJR/vX6afTdpCA3GZYDtWdrsoXM6zZmQrcZu
	 mMf45ZVM0gf3PDRGzYZ1sCafnlTROp8eadl+KyWloG40M80I3lZ50ZgPu30D3RS59u
	 xrcpeuU5ABxgzyZPzedcvPdBvNFu6UTI10ySVuMJcnqfeLHhjxxM9s+IH+Nl6GI3yW
	 lbk8j5yOjhQ2bv/G3tlEUyOK+XQ7QuqZLdLRXRGRoXXoMOZUJ9+OOQqpdwuIC2PHz5
	 s8crtz5k4PkZQ==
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
Subject: [PATCH v1 3/8] arm64: dts: ti: k3-am62p-verdin: Fix pin comments
Date: Fri, 11 Dec 2026 18:17:38 +0100
Message-ID: <20261211171745.213077-4-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091924_819490_9693AD9F 
X-CRM114-Status: GOOD (  10.12  )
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

Verdin CAN_2 is on SODIMM 26 (RX) and SODIMM 24 (TX), SODIMM 22 and 20
are CAN_1. On Zinnia, the SODIMM 143 pad in GPIO mode is MCU_GPIO0_11,
not GPIO0_11, which is the main domain GPIO on SODIMM 54.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi | 2 +-
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
index 84ae99dcdda3..ce8a754c8a44 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
@@ -146,7 +146,7 @@ AM62PX_IOPAD(0x002c, PIN_INPUT, 7) /* (M25)  OSPI0_CSn0.GPIO0_11    */ /* SODIMM
 &mcu_pmx0 {
 	pinctrl_zinnia_spi1_cs0_gpio: mcu-gpio0-11-default-pins {
 		pinctrl-single,pins = <
-			AM62PX_MCU_IOPAD(0x002c, PIN_INPUT,  7) /* (C7) WKUP_UART0_CTSn.GPIO0_11 */ /* SODIMM 143 */
+			AM62PX_MCU_IOPAD(0x002c, PIN_INPUT,  7) /* (C7) WKUP_UART0_CTSn.MCU_GPIO0_11 */ /* SODIMM 143 */
 		>;
 	};
 };
diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index ebf16ef121e4..e125e1ac0724 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -764,8 +764,8 @@ AM62PX_MCU_IOPAD(0x0048, PIN_INPUT_PULLUP, 0) /* (D11) MCU_I2C0_SDA */ /* SODIMM
 	/* Verdin CAN_2 */
 	pinctrl_mcu_mcan0: mcu-mcan0-default-pins {
 		pinctrl-single,pins = <
-			AM62PX_MCU_IOPAD(0x0038, PIN_INPUT,  0) /* (D6) MCU_MCAN0_RX */ /* SODIMM 22 */
-			AM62PX_MCU_IOPAD(0x0034, PIN_OUTPUT, 0) /* (E8) MCU_MCAN0_TX */ /* SODIMM 20 */
+			AM62PX_MCU_IOPAD(0x0038, PIN_INPUT,  0) /* (D6) MCU_MCAN0_RX */ /* SODIMM 26 */
+			AM62PX_MCU_IOPAD(0x0034, PIN_OUTPUT, 0) /* (E8) MCU_MCAN0_TX */ /* SODIMM 24 */
 		>;
 	};
 
-- 
2.47.3


