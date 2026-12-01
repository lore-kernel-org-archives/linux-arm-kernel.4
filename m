Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0446B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gI/aRFKP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv1PVDUt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=; b=gI/aRFKP8QMNvpb5JagKsl3Zs0
	5pVNPEPpASU8aYzffwgN1AMwLXbzoXDtiFJ6+bipbgBy3Cop+wqdMUiIsBvsLr8xloEjjV4dTWgzf
	et7y+0V6GUU2m9DyCgJA82CLJQ4ZDNRtrEd6BuBmh/aC6t3cAi5Zgesdqv6cYWyVLL+PvXOU50Hqw
	XAWVnSHINl0EVFVI/m6yPdo5tCn8t21q74qG1cITOBw1SPwqy6lNXFpOR/L0G8OlVreprz01AZLrz
	H1m0c3zeqjeYFDeklt0mC4l3YiuQuDFiMfOyNhfXLF2/arPtVFHqDrPkvsYcjC5T3EBRjh4e8S6V8
	eDxj+T6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfS-000000075xW-4ANW;
	Tue, 01 Dec 2026 08:56:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfR-000000075vT-2ZWl;
	Tue, 01 Dec 2026 08:56:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5E8B34170F;
	Tue,  1 Dec 2026 08:56:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115413;
	b=kpN0hYtuXzv7DkewkPx6N/8bp8VstZNJ3lg3H7mqh3yMRZU+oMtDp7YzvLpeBUA1o89c
	 sL1h/P/okxOiQ8cn+BJ71RtAJCfx8I7GzN2D7cRCAoesDKg/0/8sM8WarTKpXwPpsFUGk
	 GxJoQHotXYmODBalyOfTXSUjZ3uqrnXzkVN1gL1gQJLABfaaH0BACjKeGy4VmCKtmSIh0
	 DCHvRI5+KDS6PLOo13BXyDPVvsQlVO5IocVaYNqPQ4OJOtdrXIX2dvsZ4JWXYkgAxmK7A
	 lhyg7HBsFFtKkY1NMoa1QFpBhE0VW5PEbTsFeaHPlxris0HQd6zKW/N18gLug1HgIXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115413;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=;
	b=iIJucgw/Gqf+GpjNq3VkSknpRglkSkGKTWLu1D9vRb5CnAUGxL8Gt7yH4WqeBCgayAA6
	 +M1Llix5/q0+U0gKdbxClx2MHcyTFdg7t9+I3B4BiQtsC3J+6KLUzqPqoMkEwyoD/piEv
	 7f8cdNMH7PH47NtFv6mu7O6Bngyq0ujEzWM2Kcv3rgHZjSlhEvKhtq7YejHD3lR5GRqDx
	 7mbXjMYQqIf/EhRCpjNOxmnIkN3nCTGQOXq06OrnQHpPmW4ElQ0Ur9v7IxrMerDt0zRq3
	 Nu1r48tH+pIYjqiIttc3It+vaXT/0CU1enPvbcrnDqeMECtsrEgCzNS9g/jCLEZc0Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 109F01F00893;
	Tue,  1 Dec 2026 08:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115413;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dv1PVDUtFlVbLPh2JkO4xx8qithgOxPfPt6UyUxLZbP0EWoIr8p4O4MkePTxjy9Fb
	 wa5pCGpeIFKrZw+Enq9SfDJ0MAHi4Ookv2RiBeRg9uE9wTVN78s78oKL2h6vTT3bd2
	 2q3BokciqVjxMzcjeKUBTNd4fpWKXfusUHKQPidmI/N/BUeA21bhU2Xp0suIVX3K/k
	 tkg06/xfTL0wTwbplD6fWanw6AWaFCSUxBtQZ2MbGwJpWPzaF9bzEavBrU7O1V2XuU
	 U5Gdx6LtAjZlFDuCrbvKwvt7sZnUzCwawiv692O7/u2IS/ZW64YNW7hoOFMl6rRSnD
	 6b3eZivGIDBCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D284A4EC92;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:18 +0800
Subject: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL pre-divider
 as a divider clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115398; l=4283;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=RJ6fYYGtfMNK/T0cFCA3dnPy6u9hOeYvzPVajZS/7O4=;
 b=K8ZFKA+Eplc7BVUhhaE2MdUVbfZcQajftnv+JXrDPVLcj25zYcov6oSXOoLd0BxfMBOIc+y8u
 UYj+hzWAaqRAD8fhx5xG5MoM1f1t3miF3T+lPkzzI2AsTNQp9aqElTz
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
 drivers/clk/meson/a1-pll.c | 69 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 55 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/meson/a1-pll.c b/drivers/clk/meson/a1-pll.c
index 100c4221256e..5fa8db728aed 100644
--- a/drivers/clk/meson/a1-pll.c
+++ b/drivers/clk/meson/a1-pll.c
@@ -25,6 +25,29 @@
 
 #include <dt-bindings/clock/amlogic,a1-pll-clkc.h>
 
+static struct clk_regmap a1_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_FIXPLL_CTRL0,
+		.shift  = 10,
+		.width  = 5,
+		/*
+		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
+		 * itself, so a value of 1 gives a divisor of 1 and the PLL
+		 * input is not divided. The hardware keeps this pre-divider
+		 * at 1, which minimizes the PLL jitter.
+		 */
+		.flags  = CLK_DIVIDER_ONE_BASED,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "fixed_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "fixpll_in",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap a1_fixed_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -37,11 +60,6 @@ static struct clk_regmap a1_fixed_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_FIXPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = ANACTRL_FIXPLL_CTRL1,
 			.shift   = 0,
@@ -61,8 +79,8 @@ static struct clk_regmap a1_fixed_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "fixed_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "fixpll_in",
+		.parent_hws = (const struct clk_hw *[]) {
+			&a1_fixed_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -83,6 +101,31 @@ static struct clk_regmap a1_fixed_pll = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table a1_hifi_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap a1_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_HIFIPLL_CTRL0,
+		.shift = 10,
+		.width = 5,
+		.table = a1_hifi_pll_prediv_div_table,
+		/* CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration. */
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "hifipll_in",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct pll_mult_range a1_hifi_pll_range = {
 	.min = 32,
 	.max = 64,
@@ -108,11 +151,6 @@ static struct clk_regmap a1_hifi_pll = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = ANACTRL_HIFIPLL_CTRL1,
 			.shift   = 0,
@@ -140,10 +178,11 @@ static struct clk_regmap a1_hifi_pll = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hifi_pll",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "hifipll_in",
+		.parent_hws = (const struct clk_hw *[]) {
+			&a1_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -281,6 +320,7 @@ static struct clk_regmap a1_fclk_div7 = {
 
 /* Array of all clocks registered by this provider */
 static struct clk_hw *a1_pll_hw_clks[] = {
+	[CLKID_FIXED_PREDIV]	= &a1_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]	= &a1_fixed_pll_dco.hw,
 	[CLKID_FIXED_PLL]	= &a1_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]	= &a1_fclk_div2_div.hw,
@@ -291,6 +331,7 @@ static struct clk_hw *a1_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV3]	= &a1_fclk_div3.hw,
 	[CLKID_FCLK_DIV5]	= &a1_fclk_div5.hw,
 	[CLKID_FCLK_DIV7]	= &a1_fclk_div7.hw,
+	[CLKID_HIFI_PREDIV]	= &a1_hifi_prediv.hw,
 	[CLKID_HIFI_PLL]	= &a1_hifi_pll.hw,
 };
 

-- 
2.47.1



