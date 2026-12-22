Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE7A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aqc1Qjyv;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=INl42ofB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JmPCKEKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sFO/Xc6KSodjeBsKbYG6WopDx9lVXZWk5TCxxb9y9Vo=; b=Aqc1QjyveUJibp
	nEurIVojenSOWhN+bET4QHIxk2qTmt4Ucytw873BimRGdQvAjg7PdvyYKYQTb9tI7A+9GbyCaMhlT
	VHKKt8hMCukcwpQBryhwkUq6QHosunD5duO3D0Bhii84Yn4SdBe18DYiXVi5s6X2Auw81fOHNnnaM
	rJ5UMMc/g5+xU4ABJVT6HTsAKCwlRSfRNu/44+W5G9l5/6ZFsLxO4wYExTa601isbebMKGZJxPRag
	3yYlEGGcvCesVhsmq7YpZ05A9P6NFrAllM/XMwRI3E45Suys2zrtgpAD8mkSKaJgKPMwtk0+/VXP2
	QXb1wzlNsOU4Bc38MEeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsTC-00000009lOV-39GH;
	Tue, 22 Dec 2026 05:31:30 +0000
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsT8-00000009lKl-1jGx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:31:29 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 9E786EC02D7
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:31:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 00:31:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917485; x=
	1798003885; bh=sFO/Xc6KSodjeBsKbYG6WopDx9lVXZWk5TCxxb9y9Vo=; b=I
	Nl42ofBENhFB3Qrb1uuVlosfP4JIX4rY57X9176/f4ndhfbtF8QRfLzMmxcXPOww
	6wekn+EqKCq7DF55A/lTdr5DxlEXSP0JZriIGbme38iEBp1Hkrbpwiifilw4uw3N
	D3VutO9t03Igo/oJsaG3tChCCnprhZv4Mnpz3FO7SdhVd+fCMDi0HLiGswa0Ckpu
	cod65cKNEnQ+etVCOBFVNcYQAel9pfuf2qCFgXmEnTtR/pSopgFoTRP6S2njQ9Fj
	4I1ppVe52T3obf5qr5SS49KQAxTzAqofL7hNHCD8Ut0kcSVQkfMSfUp1IEKB0HlJ
	HbSaEZ1eQ53P8Gw/7rn7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917485; x=1798003885; bh=s
	FO/Xc6KSodjeBsKbYG6WopDx9lVXZWk5TCxxb9y9Vo=; b=JmPCKEKyiA7XtiWdO
	MlGVLfHcIUWgs6zvxkmArx1Meg+lBmdjXqMV4Cr5jNXBGBpPaGSnI9e/acdbo58j
	rqPbNUzQP4GoOyVXZ8nJj+Of90UO2/sn3dUrb5ju/CLZakEQQSsjumxC1fddENfk
	l/HektMWaMBKrMX4w6iSJqcWw2IAMRZTrFvoDYu5nqaSW7VuSX4gHcwkvQI/Ip7r
	lZecEg5dFACrzzK+Y4YcW4BbqwmOgCzh0ThyU8eUbja7jpozAGf27onFeNYbK9sx
	zYPDGhwwkmRuFb9lyOKxUJFc4dWnlTHb0kHrG5Sc/PwEpexnwL1Z4Ytc3IJ78U+2
	AITNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917485; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:CFlkRZOauwYVxi5Tsi4prA6k/7l/OQsJF0qBVLO8fUUoE03
	muB55nf+oR6mbmy4x1KabXq5YP9mzE2nYxyHviRguFZnxseVPZaBjPnvwA1gt0H/
	BuX6c+pL4i+yR3YwyaWrj9bTe6V7Jx7bjLA+fVEoQuYUda37Qq1UQh8xXHGFR8j9
	TKIYsgtv83Zm4whUMQZpY5ZGyQxfPmjG/PNTl2SZoUOocjj0q23mq6jfIane+8OP
	8N7TTdawZ/HfnDxo9tHR4hrQ2aWQSTfkumc7QjxS7LwFc3tP0Bse5e+eetgEOQIU
	PolNGFoU4jpCqpo5pycsxIwJHDroq2YAw3FfLkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:avhf0KBTkqlQbGp2WrvtmattiUhFGl9NdWilP8A9Y6I=:GcAJCn0uKaSsSv3b/XbJgROHqqQbc3S93D9Vz79WXq0=;
X-ME-Sender: <xms:LQsqa_-BDhIwspx46J6dYr_uj7UiYHVo0HCvCd1V2i-TOsWHH3FQ4w>
    <xme:LQsqa2FbfVBML_ur6Mc-ayB-yBH8YkoaJxrb0qbIYhC1G9X20YilMRI79mByjZJBg
    Qu6v69Y-RoY0qoYfLOeCHrl5EpgZX266fYREZDInFQNNdOXH59mQV4Y>
X-ME-Received: <xmr:LQsqa4mPvtxsrDDhXX0dk8K7PjH2W38Jp4fgPMGvabn261glJisvjYGXFJq7GENSsMnqLjFWY9zwqph1hkCBAhqSDa5d7B0YGKxg8ZyhFQ>
X-ME-Proxy-Cause: dmFkZTEEGDuwBJMoAHgz3zHBrLROyGraQE+NVxnhGUQb7rYYYLSSwERLbKwumTv/n1UrSR
    q4ptM+y7ep1Uj4WRfKVhighwMqF0TXiio4EhybCSep96cXv6/i2cqDU7YT3c+fWMeeIwUL
    VqTJBqOVZ+lmeA3jGXF5+DyTJFQZgYuE1VA4PKhj0xwVlG3sZsbdIF1RF2KM2YfMWGtqMb
    q1NhuLXLJoxTGeO1yS39tWwgSLHSLXwwlwwwywmjVNm25DixtUHkre+pJqpJCPjwDaIVJ3
    CR2MwpfmDNN/zKRwu438j8bAS0SoJ6NSMYPcBToF0lJ0M9H80cjb5MvdRdpfam7HX61ic9
    Uoo4tgoi6W+caZYqZ2QLf1nUBXNRJoFoAQ6iHTzBu2NPCuAp/Z5M1717nM02+YQdPu8iCq
    7ddic9yOgctHcXpWN7EqMv9AuxuwmPSvkFodBQF6nd9y1cE/LZp7cDvsvhoRl3V+BO6Fv5
    abtsl0fZ9L0pZBRWLuk23C8z1TT4e/CbcmPTxtK2ppoKqC3eONP2U1BUOilyrJPgVzkyaw
    O1sgVv+J9kQJgK850z6jXJCbbtmumMsj7mIKb+FFAvpklVwEgFYhBnnZQKH1o6tPWLPrOg
    aNn07EwT6+xBJ6kD9vnKl2NxZ4X6vrymIElBvMX6wwBRcQGVwx9Xk7mS1odw
X-ME-Proxy: <xmx:LQsqa1fuA6AbMbB6wJqMKpttaWCBUe6r15DeGoQ7EHoG0nEALWvAVg>
    <xmx:LQsqa-A2O6M4wWS3FICcJicD0_5ZRXU8lV6El_I3aJmzZ_Tzmn-kcA>
    <xmx:LQsqa8xpK1yxEzygIsxnBKoL0U1UVP4tXt5LEDdccomkPE5lxpBAzw>
    <xmx:LQsqa-gLgbm48PNYVQEDq-UQu8LAFZ7dkYGeJZqzvdAONMNbD_hpoQ>
    <xmx:LQsqawoS_tnsnkFXEFzZLZ9KbQTc7Gqg_a2UaaEclK27_lZK31D0Et_U>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:31:17 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 6/7] arm64: dts: rockchip: add NPU (RKNN) nodes to rk3576
Date: Tue, 22 Dec 2026 18:29:45 +1300
Message-ID: <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_213128_110122_CDB270F7 
X-CRM114-Status: GOOD (  11.70  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the two NPU cores and their IOMMUs, disabled by default. Core 0 is
in PD_NPU0, core 1 in PD_NPU1. Label PD_NPU so that boards can give it
the NPU supply.

Set CLK_RKNN_DSU0 to 594 MHz for now. The Radxa ROCK 4D boots with this
clock at 786 MHz and the NPU rail at 750 mV, which gives wrong results;
the vendor OPP table only goes up to 700 MHz at that voltage. The rocket
driver does not control the voltage yet, so 594 MHz (GPLL/2) is the
highest rate the clock tree can give within that operating point.
Voltage and frequency scaling can be added later to match the vendor
driver more closely.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/rockchip/rk3576.dtsi | 70 +++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
index f8bc79ac47ac..e82a3ff923e6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
@@ -1131,7 +1131,7 @@
 				#address-cells = <1>;
 				#size-cells = <0>;
 
-				power-domain@RK3576_PD_NPU {
+				pd_npu: power-domain@RK3576_PD_NPU {
 					reg = <RK3576_PD_NPU>;
 					#power-domain-cells = <1>;
 					#address-cells = <1>;
@@ -1350,6 +1350,74 @@
 			};
 		};
 
+		rknn_core_0: npu@27700000 {
+			compatible = "rockchip,rk3576-rknn-core";
+			reg = <0x0 0x27700000 0x0 0x1000>,
+			      <0x0 0x27701000 0x0 0x1000>,
+			      <0x0 0x27703000 0x0 0x1000>;
+			reg-names = "pc", "cna", "core";
+			interrupts = <GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cru ACLK_RKNN0>, <&cru HCLK_RKNN_ROOT>,
+				 <&cru CLK_RKNN_DSU0>, <&cru PCLK_NPUTOP_ROOT>,
+				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
+			clock-names = "aclk", "hclk", "npu", "pclk",
+				      "aclk_cbuf", "hclk_cbuf";
+			assigned-clocks = <&cru CLK_RKNN_DSU0>;
+			assigned-clock-rates = <594000000>;
+			resets = <&cru SRST_A_RKNN0>;
+			reset-names = "srst_a";
+			power-domains = <&power RK3576_PD_NPU0>;
+			iommus = <&rknn_mmu_0>;
+			status = "disabled";
+		};
+
+		rknn_mmu_0: iommu@27702000 {
+			compatible = "rockchip,rk3576-npu-iommu", "rockchip,rk3568-iommu";
+			reg = <0x0 0x27702000 0x0 0x100>,
+			      <0x0 0x27702100 0x0 0x100>;
+			interrupts = <GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cru ACLK_RKNN0>, <&cru HCLK_RKNN_ROOT>,
+				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
+			clock-names = "aclk", "iface", "aclk_cbuf", "hclk_cbuf";
+			#iommu-cells = <0>;
+			power-domains = <&power RK3576_PD_NPU0>;
+			status = "disabled";
+		};
+
+		rknn_core_1: npu@27708000 {
+			compatible = "rockchip,rk3576-rknn-core";
+			reg = <0x0 0x27708000 0x0 0x1000>,
+			      <0x0 0x27709000 0x0 0x1000>,
+			      <0x0 0x2770b000 0x0 0x1000>;
+			reg-names = "pc", "cna", "core";
+			interrupts = <GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cru ACLK_RKNN1>, <&cru HCLK_RKNN_ROOT>,
+				 <&cru CLK_RKNN_DSU0>, <&cru PCLK_NPUTOP_ROOT>,
+				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
+			clock-names = "aclk", "hclk", "npu", "pclk",
+				      "aclk_cbuf", "hclk_cbuf";
+			assigned-clocks = <&cru CLK_RKNN_DSU0>;
+			assigned-clock-rates = <594000000>;
+			resets = <&cru SRST_A_RKNN1>;
+			reset-names = "srst_a";
+			power-domains = <&power RK3576_PD_NPU1>;
+			iommus = <&rknn_mmu_1>;
+			status = "disabled";
+		};
+
+		rknn_mmu_1: iommu@2770a000 {
+			compatible = "rockchip,rk3576-npu-iommu", "rockchip,rk3568-iommu";
+			reg = <0x0 0x2770a000 0x0 0x100>,
+			      <0x0 0x2770a100 0x0 0x100>;
+			interrupts = <GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cru ACLK_RKNN1>, <&cru HCLK_RKNN_ROOT>,
+				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
+			clock-names = "aclk", "iface", "aclk_cbuf", "hclk_cbuf";
+			#iommu-cells = <0>;
+			power-domains = <&power RK3576_PD_NPU1>;
+			status = "disabled";
+		};
+
 		gpu: gpu@27800000 {
 			compatible = "rockchip,rk3576-mali", "arm,mali-bifrost";
 			reg = <0x0 0x27800000 0x0 0x20000>;
-- 
2.43.0


