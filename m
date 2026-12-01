Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E087C606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JbTMsU4j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obVdHPDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fLL5S/KVlepiImV8UWeFRSzX4UQicdWBWO+J4ryfeLo=; b=JbTMsU4j5HKn4aqdNfrZTi8Eel
	0JBBmdoJK2DtHmOYAfsFV/rzMB+TIgZz/kvmcJICUmWGIA13XvmLpwmQZ4eMqMYnknx095XWflElz
	1NrVT3T0SLSPmtMlJBkuN9RzUAyev2Vb/lSvRGBMLzlJaXNOFvVlXrSAS4deDmkDYIlFG3Xh+MLFu
	meEBRFBa3odjZYeTqb/kKqh3zjS/LaDBn10RNqYwBtUXwGGJpXa9dtk0U/V8auIthcQu7Bg8MxUkO
	Nd+6ZBmxzxENB3+S8EKH7Htl09IjnqEIJT6VX9Dh94mawTAPPU40rkocdbXIpgcRi/RsTrxxx0N0c
	WEPVoQfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfV-00000007627-1uUV;
	Tue, 01 Dec 2026 08:56:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfS-000000075xJ-49XO;
	Tue, 01 Dec 2026 08:56:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7075436E8;
	Tue,  1 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115414;
	b=1ofSA49NED8nSRn/zf8TwfNVPTmNIyZfZUigOp7Kfb1EJ3qemiBSYwq7dOGVkPGuU6S/
	 pSza8qIcqj5VW89h3p7/vLSX39VhdZkXUzdmiq/aiADrY61ttDKTayeHBhRKvjJYagAhd
	 XvQTPVlwnwCMPxZXrBstU9dTEc3+QaO2Kstto4VTWNm48m2gpqLcWgOXAEqVP1o8LcEGu
	 hcPNxUgLgm6Y/I9xxjRg7AjxzCw6zQMP3PtvxytlKQ2rbpz8oH6OwDKlcnnhTQybvgIY+
	 JUSfmkNTu0yQ87qjUO5kUEX9WQVCp6t1c0R+k1shvs9hrJH3/9UYKhsKmTrPjamtNhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115414;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fLL5S/KVlepiImV8UWeFRSzX4UQicdWBWO+J4ryfeLo=;
	b=20hMs0qHLr30JSv6d6cKEO9cNrwX6zKUA6+tLa7uheaXrCSnIae6MsddCWTvARKT8M38
	 mbNmoM+jUt3LRp2ppPFXk2cwFxMykMZXuKkSfAr+eBQLToRHzFaaKONglveL2lazuNdSj
	 N+kNmfZZAlM+cljxRGoVTLBiOiq3KvPTKiFVXDnXQYXF8PGOGV0mCJbc2G7nOTNu1GbO0
	 YV9EbYcKgHj1aEtAZ4DyrD8kumfuRGvpjs6pCIRuGdhhUlSebZxUeh1P4eg5ZBbwnCC5n
	 Xb5OY0J9MajriJMbGGN800rNhU1RlwvU3Jw2pCgvaagwH86kwXsIBxDxTMjnfFm0XoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 105E11F000C1;
	Tue,  1 Dec 2026 08:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115414;
	bh=fLL5S/KVlepiImV8UWeFRSzX4UQicdWBWO+J4ryfeLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=obVdHPDvQUuTnHPKI0SRoGUU+M+LkEGSfKHTYanlmM5dpCqG9r/UEusRq6lSkdxTM
	 nzp9xjZQrDwVAFuIKYh4mBWM7Hjwc2dnBBVoZEk1PMc7F2Q/fVr7vuaux+M62JtNUB
	 mUNYCFq2HpRbfSTHvDo6zTQe9VlKacXegWrKf2HL83fX9JWKM5XusX1ZoduTCdgvYP
	 1xp/Utku3RdPL0lM2yZKgwSQ0BdGdKvdTtXcgg59cH7Ev6ttlZoCZj4D7Gepi+Kwtu
	 Htpdn+wmwf6DM0WTbe8y+LS8rgTA5ppY/h68xd1DZIN1hChOEJq+HFEq298pJYl1hm
	 /Hkj00wdjK3Tw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01CAF4EC96;
	Tue,  1 Dec 2026 08:56:42 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:19 +0800
Subject: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL pre-divider
 as a divider clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
In-Reply-To: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115398; l=5633;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=SPGJ8SHyf8jg8eV4a2k/lkTXX7KCwrothnYj+Af+siQ=;
 b=dXyLraLzf7Y2YTP3Us2iY6Pygsm+wsvpLFle8fX2NoaoFSNd/hyP9T2wAQSSGauQIK+NQR76V
 /wwHORWXE2GCNgyZrgYc8pHtl6beNemFE3B6uYXVtVeRD/4J+uwafwd
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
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
Reply-To: jian.hu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jian Hu <jian.hu@amlogic.com>

The pre-divider is currently described by a dedicated n parameter,
although it is a plain divider between the input clock and the DCO.

Model it as a regular divider clock and make it the parent of the DCO.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 76 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
index dd047d17488c..984f43f1c76c 100644
--- a/drivers/clk/meson/c3-pll.c
+++ b/drivers/clk/meson/c3-pll.c
@@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table c3_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap c3_gp0_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_GP0PLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= c3_pll_prediv_div_table,
+		/*
+		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
+		 * The same applies below.
+		 */
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "gp0_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "top",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_gp0_pll_init_regs[] = {
 	{ .reg = ANACTRL_GP0PLL_CTRL2,	.def = 0x0 },
 	{ .reg = ANACTRL_GP0PLL_CTRL3,	.def = 0x48681c00 },
@@ -260,11 +288,6 @@ static struct clk_regmap c3_gp0_pll_dco = {
 			.shift   = 0,
 			.width   = 19,
 		},
-		.n = {
-			.reg_off = ANACTRL_GP0PLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_GP0PLL_CTRL0,
 			.shift   = 31,
@@ -282,10 +305,11 @@ static struct clk_regmap c3_gp0_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "gp0_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "top",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_gp0_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -318,6 +342,24 @@ static struct clk_regmap c3_gp0_pll = {
 	},
 };
 
+static struct clk_regmap c3_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_HIFIPLL_CTRL0,
+		.shift = 10,
+		.width = 5,
+		.table = c3_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "top",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_hifi_pll_init_regs[] = {
 	{ .reg = ANACTRL_HIFIPLL_CTRL2,	.def = 0x0 },
 	{ .reg = ANACTRL_HIFIPLL_CTRL3,	.def = 0x6a285c00 },
@@ -343,11 +385,6 @@ static struct clk_regmap c3_hifi_pll_dco = {
 			.shift   = 0,
 			.width   = 19,
 		},
-		.n = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_HIFIPLL_CTRL0,
 			.shift   = 31,
@@ -366,10 +403,11 @@ static struct clk_regmap c3_hifi_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "hifi_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "top",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -391,6 +429,24 @@ static struct clk_regmap c3_hifi_pll = {
 	},
 };
 
+static struct clk_regmap c3_mclk_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_MPLL_CTRL0,
+		.shift = 16,
+		.width = 5,
+		.table = c3_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "mclk_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "mclk",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_mclk_pll_init_regs[] = {
 	{ .reg = ANACTRL_MPLL_CTRL1,	.def = 0x1420500f },
 	{ .reg = ANACTRL_MPLL_CTRL2,	.def = 0x00023041 },
@@ -415,11 +471,6 @@ static struct clk_regmap c3_mclk_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_MPLL_CTRL0,
-			.shift   = 16,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_MPLL_CTRL0,
 			.shift   = 31,
@@ -437,10 +488,11 @@ static struct clk_regmap c3_mclk_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "mclk_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "mclk",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_mclk_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -636,10 +688,13 @@ static struct clk_hw *c3_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV5]	= &c3_fclk_div5.hw,
 	[CLKID_FCLK_DIV7_DIV]	= &c3_fclk_div7_div.hw,
 	[CLKID_FCLK_DIV7]	= &c3_fclk_div7.hw,
+	[CLKID_GP0_PREDIV]	= &c3_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]	= &c3_gp0_pll_dco.hw,
 	[CLKID_GP0_PLL]		= &c3_gp0_pll.hw,
+	[CLKID_HIFI_PREDIV]	= &c3_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]	= &c3_hifi_pll_dco.hw,
 	[CLKID_HIFI_PLL]	= &c3_hifi_pll.hw,
+	[CLKID_MCLK_PREDIV]	= &c3_mclk_prediv.hw,
 	[CLKID_MCLK_PLL_DCO]	= &c3_mclk_pll_dco.hw,
 	[CLKID_MCLK_PLL_OD]	= &c3_mclk_pll_od.hw,
 	[CLKID_MCLK_PLL]	= &c3_mclk_pll.hw,

-- 
2.47.1



