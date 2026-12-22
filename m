Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F3A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 22:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5NBSZZR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOuR3Oz7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=; b=w5NBSZZRdIF738N8y3+bRK6Khq
	btEIFBl+HlsWKhRnm4xX6yxBVA5cxQS2mL/FpYRekvBkEFQuVOZgC2QaCoCRemnNyDTkAmycufyXz
	13si2y115VQwBOG0691NBr5DZqHLZnWozycjEU+Gne2pZXAoAQlczV5SlkSAKKsa/+ggwTxDtZO1u
	4sw6R2LkOAFAbrSLEF97HShAGdeoY8fZxdKLEJnMOiOlXZmU9HNhwgfkDzqe8pREEWXnjsWFExaWd
	LP/60/GqQBoron065qNf71MQ8RdqXySaFtoFVAhdhbnfaLiQeN1cD10ggCyMFFfwL3jQ3eyiUvDW8
	xQsW4XYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Ph-0000000BjJZ-07yX;
	Tue, 22 Dec 2026 22:32:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8PJ-0000000Biyz-1eWi;
	Tue, 22 Dec 2026 22:32:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CBBEA60CE2;
	Tue, 22 Dec 2026 22:32:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797978752;
	b=gCCgfgg1hy3RymPJlBgT0m9AjI7nzUApgcDoNh4KPT1zMicieSNhOf7OVL7FUE22lMX0
	 zSg+2pU388P5EJuYQl92RdJ4OsW2fW7TydHGeXSzHkIrxq1TZOxGK4t91rSriEBb2KUJb
	 dllQrHoOvz74lRyjgpVD/D3nxbjCHa07SOOq0jLVPO927G0j4IDxkkgF+HO+tno+DIjC6
	 7l1sCfi8WyfY4dot8K3pzTZ8Kp2YwyIzdeBgL2SrRsDTnskNoXu0eDTFPhOZPeG7/G6Kl
	 kF60PkCWY3gCfHAlwzJm2Ea+HgKXrMiUd8HCMo5lsv6I4kBRoEma7XO7dVgk/8PtawQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=;
	b=N2prsxlhigdyc5aJEdzjgUre97Hu1foeKmvSgHG+L+awCN1Vz/Fss7R14A9TXZVEPG/j
	 r4WHrOswT/80GZCxKDPWbtlfuUdut27uzFC5lp7HFh77FipRje4V3LPHrtBVXLuY7s39G
	 vU7M4Ok2e3yCRFuRE/vE/F8kioSEthFk2qSux+pgRiIVOVzZDFLsUcpi/v5WvpNxkFHWU
	 yLGu+yQEvb9JjhBZGkPAFNUnGaOMaixCCCWr8XMQdWnggByEDPsg0zp5zTZaxY6snikTR
	 6XZ4j8OaaF85TtiehykGGQJCk8rF9KxMdb9Ni0GsglQyyPkgPLN3USLFoT6MKuEjSNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7677E1F000D9;
	Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978752;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JOuR3Oz72aEtwnpjdfPM2HG0Nw406zett1CKCvH4G57YxyFmMdcQkduJaH3sVvE5+
	 D9hxrO+5lRvlLmDHGH8V9TM/Ug/Ch9BE4lM+hekfqsl6u5SxJOs27M+RMLu1Yfubh0
	 YyRTBZzYHKsGrblcJ2ccJE5QoFdYBYcwj4jB4fJ8guaZYANM9ACZedp6pXxWILEULq
	 +GgV/vpsQ28qXL6G5GCneYFYdtrmvuMirWydqXwYUIyFrEOMPyno/EJXdvkYrWp3TS
	 DMO1CJdFXuCbKvqwg2Cdw6jcBkhvUo0jHiK1XKu7EsDbRgfuZx3CPwJmWJgPPQ5D3I
	 RXKA4rx0V2ggg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F30FB56BC0;
	Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:54 +0100
Subject: [PATCH RFT 5/7] arm64: dts: amlogic: g12: add VPU clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
In-Reply-To: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2029;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=6G7xWzO6YvZS0ibyhugOFTIcH6M0tdwUkIt1Nv1U5lM=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr8qgXREtaZZnpf/a/a0KeB5Wd6eptO75asfT8ipBB
 w0ecrp3lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABM5u5Dhf3X5tpo4T22+FzOX
 RtV6nwk70uFgK2PvovZ3/5mVU7kdTjIyrPw4I1a9ZbLbRBGviXmLbL9cO+3zePK5v+d+lBrwpMw
 U5AQA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the video clocks the VPU driver configures through the common
clock framework: the HDMI PLL chain, vid_pll, the VCLK/VCLK2 dividers
and the ENCI/ENCP/VDAC/HDMI-TX muxes and gates.

This covers G12A, G12B and SM1, which share meson-g12-common.dtsi.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..ad6bb5d9e052 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -2172,6 +2172,30 @@ vpu: vpu@ff900000 {
 			reg = <0x0 0xff900000 0x0 0x100000>,
 			      <0x0 0xff63c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
+			clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>,
+				 <&clkc CLKID_HDMI_PLL_OD2>, <&clkc CLKID_HDMI_PLL>,
+				 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+				 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+				 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+				 <&clkc CLKID_CTS_ENCI_SEL>,
+				 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>,
+				 <&clkc CLKID_CTS_VDAC>,
+				 <&clkc CLKID_HDMI_TX>,
+				 <&clkc CLKID_VPU_INTR>;
+			clock-names = "hdmi_pll_dco", "hdmi_pll_od",
+				      "hdmi_pll_od2", "hdmi_pll",
+				      "vid_pll_div", "vid_pll",
+				      "vclk_div", "vclk2_div",
+				      "vclk_div1", "vclk2_div1",
+				      "cts_enci_sel",
+				      "cts_enci", "cts_encp",
+				      "cts_vdac",
+				      "hdmi_tx",
+				      "vsync";
+			assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+					  <&clkc CLKID_CTS_VDAC_SEL>;
+			assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+						 <&clkc CLKID_VCLK2_DIV1>;
 			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
 			#address-cells = <1>;
 			#size-cells = <0>;

-- 
2.56.1



