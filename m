Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29880606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzA+bGYp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwFVv+UE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=; b=kzA+bGYpnwvPBKMXcb1zH7VYID
	5ptSvic52ooV8I4PGYt6HZqieZRYB29SHM2Uc5xi/n5xBXGXq9nTsX3bv9ApBp5NrM68mO5IxETj2
	zGNEv4y/J7TzF5/yP9PPgC8lnuKkj7otrabGVsCC5bzgT57iMaSqlrOPoFlHGHNEXe9yezq4yQ3Ex
	puIcZH9XkbiegQHQ3qfBRrcBAOsNjeQnhcfJ2zrtSchSa6Vlf8ZZU9qp2Kd+DY/M5zldDpX0uIFGn
	gOrBe8xs50PhJRRVm6+Kxs8PkLKIA0uhfpBFdobK1zXvcZAMCfKNi12QC09PH0dYFW64Hhd4Ogylf
	5XzOxe9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiscm-00000005amm-3zoe;
	Wed, 30 Dec 2026 12:17:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisbK-00000005Zce-3tdY;
	Wed, 30 Dec 2026 12:16:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB5AF4390E;
	Wed, 30 Dec 2026 12:16:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632978;
	b=Mzi2x5iVIGWJemqGrUa27rBk63Wm7OuH+1oqM3dtgHmLGcn6Pu5bsIR9mwYN12v2gXM+
	 PsucmFvSwIl4NRvvuujluYWFtB/8qV9pJDHZQayaapXWK50Ba8lGBNMLE+jOXl3fJ02eY
	 559Sh8d2/K4f+whuErgZ9FnkchoQGSlG4Wh7a1pyu92BdHMVz32s3IXV4CKOACuwKuDsM
	 CU+SxUjboZpHqcKA+c99t7Pj4v3+pzgaAIBVtd12nD/p1AkouSYBhTQBG05nyToavADjD
	 wJqmHHqebvWWwGh2aZXVJGbtKXZgio6m0cBtrdxNeLM2uWTU4iTK9R90UdH67jMSe0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=;
	b=UjBtjF8j3GqW0DhnbKUsGm9mi1dzKyc7CytFTqQ4OcFzlOX0pC3kwswvNUrBdtoZ6vN5
	 A8knU2f0k5TI0/b2NgOKPIRj8w8Zb07K5Kn5orazsVPZPmt+ZcmzyOlQal5hKMscOhfbv
	 t2gOJ5eXqtjK7vGU8/szOklrpJ8c+kSEzmiZYu2nLz2vR23uvPgKChHuiX8iQjUmncPgR
	 /9EXG/bGbUqLg8kqbZJgiQOc9a2sBs7qcqYL6v00tUfz/b+cL9Ua5pxmzxTW48PzZcpEm
	 dlVvAs/S/Be3LLTeFnB3ZIP0Cq6TVIi6x5MXmRm8gpuPrczSiKcDL9zP4ktwBaw1rqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 795201F00AF9;
	Wed, 30 Dec 2026 12:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632978;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EwFVv+UEDkw5eRWrk8J3oTbvj+P412bDv208fsuoTKNIFu2VeFM1Z+3RnQ/2R7XD5
	 tgmqxJteRFQCApJYdGIRoEXODzFV9ljpGG+b2gStWNzjhca1lTbDs+JD2Z3patvZ6t
	 HX7w8HFBv9V0xBaowNi5kKmGuFu1275xVbYtEIPujOXUfLIZPfC6k0qroX/EDY8eRl
	 UmS+Iz8Q/iFLSlrPqjXwgQYs4H+2RMv3kZw9YFtF0BuiQ0GBE8FMxUxBRKgeZarwn8
	 ek0O78eCsQcMGB7HywwPCONKtFcQdWGcRuhCMbTye8uN3PxA52rG7EILykHkL+LzVt
	 p1ZSHBR0RF7iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5B6658B17;
	Wed, 30 Dec 2026 12:16:09 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:53 +0800
Subject: [PATCH RFT v5 14/16] clk: meson: s7: Model the PLL pre-divider as
 a divider clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-meson_refactor_n-v5-14-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=2185;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=o9NM/xRZ2K5CU+Tmj3qIMQMIeuTd62xPaReHHCfAsQM=;
 b=jWJ0HY5toMA81FylDyWOxF7C/8RsMxsgSa/36YdT+vad95WdbnvJMYveul/pM343RbOcTRC/Q
 HMo5SyGcLvVCxoAL0mvqtDGoBuejkd0Nl5+cUwdW+/YwvxP+HIfFQ8M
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Tested-by: Carlo Caione <ccaione@baylibre.com>
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/s7-pll.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
index 5b115c3ff35e..35ab6d13ae18 100644
--- a/drivers/clk/meson/s7-pll.c
+++ b/drivers/clk/meson/s7-pll.c
@@ -38,6 +38,23 @@
 #define HDMIPLL_CTRL3			0x1cc
 #define HDMIPLL_STS			0x1dc
 
+static struct clk_regmap s7_fixed_pll_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = FIXPLL_CTRL0,
+		.shift	= 11,
+		.width	= 5,
+		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "fixed_pll_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "fix",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap s7_fixed_pll_vco = {
 	.data = &(struct meson_clk_pll_data) {
 		.en = {
@@ -50,11 +67,6 @@ static struct clk_regmap s7_fixed_pll_vco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = FIXPLL_CTRL0,
-			.shift   = 11,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = FIXPLL_STS,
 			.shift   = 31,
@@ -69,8 +81,8 @@ static struct clk_regmap s7_fixed_pll_vco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "fixed_pll_vco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "fix",
+		.parent_hws = (const struct clk_hw *[]) {
+			&s7_fixed_pll_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -631,6 +643,7 @@ static struct clk_regmap s7_hdmi_pll_pix = {
 };
 
 static struct clk_hw *s7_pll_hws[] = {
+	[CLKID_FIXED_PLL_PREDIV]	= &s7_fixed_pll_prediv.hw,
 	[CLKID_FIXED_PLL_VCO]		= &s7_fixed_pll_vco.hw,
 	[CLKID_FIXED_PLL]		= &s7_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]		= &s7_fclk_div2_div.hw,

-- 
2.47.1



