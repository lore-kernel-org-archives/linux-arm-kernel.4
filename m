Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6415606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RvwGhsQd;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Sad3dosL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SLwnqo6i6ektxaUE+fVINP17Km4A+T2a9FW3d6hAoBE=; b=RvwGhsQdWIKN+j
	eJQAyVETaiAv3S2aEmI4O63w7js+iaMYPzl4rufMNbX1WcESAB1HkFHGscoFtHB/lcm+5rnwsVCXC
	9FdA++0O8wU8KmnPgu8oBZO87aZfTdiXoqlNfjlwbyHy/girQpsLHSc3xsHmGFUzXvpAb3XvLlufD
	Gzu8+Duz06BjI7IqJyWmoCQK2hZL7/WrjmTnYaGiM2NZXpjIAkELnKKecMuaL/7nG/pGVyGy+Cwej
	rZ/AalwCpujyNHdEjXWWOyQAi1EhC/fM/NGeMwD6Nu3sAq5UP+caOCioWu+5cLLvceRqJ/1NQobJT
	SEt9+e3uddk6eLF7DXJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HS-00000001QnE-1n8Z;
	Fri, 11 Dec 2026 17:19:38 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HG-00000001Qet-1G2a
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:28 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 11487234CD;
	Fri, 11 Dec 2026 18:19:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009559;
	bh=SLwnqo6i6ektxaUE+fVINP17Km4A+T2a9FW3d6hAoBE=; h=From:To:Subject;
	b=Sad3dosLmUxryItE0rSm3Zn4Nj7P1KiXHfcVAD/xGVxY3bs1uQ3YDsNrYCtDbUOzM
	 PPmAdOEL+PzLSrBIke1xQVOZFjkaCZVdkQb6fhi6BcUDxUQtlgdc9Siq4rWikwBVRn
	 HIxPS9VU8rujfLGpGnIsOT3dgd/eBmF6ziXSLJPwREzYXYjsVTZC9vyEqJ6aa1uFiW
	 lgarudWQXs+mWmQRGqYbqc/0/kyeY1rnZs7x4y8yVRgZyuENoVVtzTWU8alzCfMstJ
	 1fkt65EU2TUc4Bs5d7xugvSj4Ip6b3fbgYyFpLv+TEmShafgBUiDZPChnQYijkEAtf
	 b4yhPC51PL5uQ==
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
Subject: [PATCH v1 4/8] arm64: dts: ti: k3-am62p-verdin: Fix pin group name typos
Date: Fri, 11 Dec 2026 18:17:39 +0100
Message-ID: <20261211171745.213077-5-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091926_503350_94B89A42 
X-CRM114-Status: UNSURE (   9.25  )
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

The label pinctl_msp29_gpio is misspelled, every other pin group label
uses the pinctrl_ prefix. The label has no user, so renaming it is
safe. The AUDIO_EXT_REFCLK0 pin group node name is misspelled as
reflock0.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index e125e1ac0724..10e1227ff873 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -477,7 +477,7 @@ AM62PX_IOPAD(0x0240, PIN_INPUT_PULLUP, 7) /* (D23) MMC1_SDCD.GPIO1_48 */ /* SODI
 	};
 
 	/* Verdin MSP_29 as GPIO */
-	pinctl_msp29_gpio: main-gpio1-49-default-pins {
+	pinctrl_msp29_gpio: main-gpio1-49-default-pins {
 		pinctrl-single,pins = <
 			AM62PX_IOPAD(0x0244, PIN_INPUT, 7) /* (D24) MMC1_SDWP.GPIO1_49 */ /* SODIMM 154 */
 		>;
@@ -632,7 +632,7 @@ AM62PX_IOPAD(0x001c, PIN_OUTPUT, 1) /* (N21) OSPI0_D4.SPI1_CS0 */ /* SODIMM 202
 	};
 
 	/* Verdin I2S_1 MCLK */
-	pinctrl_i2s1_mclk: main-system-audio-ext-reflock0-default-pins {
+	pinctrl_i2s1_mclk: main-system-audio-ext-refclk0-default-pins {
 		pinctrl-single,pins = <
 			AM62PX_IOPAD(0x00c4, PIN_OUTPUT, 5) /* (Y23) VOUT0_DATA3.AUDIO_EXT_REFCLK0 */ /* SODIMM 38 */
 		>;
-- 
2.47.3


