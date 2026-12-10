Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F63160A2627
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oK2UBifn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZVuM8BK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMeWFQkZKYEyXyKDr6fl05L5+g6tAZ9PjMBQBtEaYpc=; b=oK2UBifnumBSQL0AVqcVHvhHqX
	HK8P4/pdo1zkDIPObAcJzAm2g5Mp8vdo2RMcLo8888LmUrqBfvAjB6OAjtXJjXz1d3KOeohO95Qog
	X98Ty8Yj+fgN7Sy3g4CzdGRvX/8B6THIe7z/Yxh4MwJMrj71KEK6GLAzBL/Y+Qq1T6dLSlFHUf7Bz
	M7+wAaQrwuwhHRsEShOT/uD7wRZ1CGmI80ew11Wdn1UC/qE6NFVQHQ2WNtbiCMJ/UTfUvg2ZGtDPF
	v7fih0iOOlyJaB0EyisXp/rTcFOiPADkSri7NSGCYx1ALh9eVOUgjqu1uOSi1FrvIzj7kE7U9SR/A
	inb3aciQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIH-0000000EkHa-0hvI;
	Thu, 10 Dec 2026 11:26:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcI3-0000000EjuA-2UBq;
	Thu, 10 Dec 2026 11:26:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 423EE40604;
	Thu, 10 Dec 2026 11:26:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901983;
	b=K4U8HjzV+/rNNMdyVxUZ58fkEtotjC7PsV/aw1zCAaIHYF+1eW2/yi9rnn6xfJWpO/SH
	 0oWSMaThz5oO3BsTk6P6arYFsFPr9BDkUIETYooeli5FJDIXdfp15tGPTtk+Lyp1tBF8U
	 ZCovdVY+GgDleGeI8QsvF+kz+uoHQVy+YAsATetNS/TCzYu24yymqMOAFkBZRChNm00Qr
	 WSWk8CaDW3D9+sQbRhD4sz9LZtbqR3aAqdDFNtMuiy91VsO23vWZRNgEvnR8lZYgaWOmd
	 oo8y1jYJU27TMqbxNtFijCBOobM7DV43PyXSvPtwF18oQzQgHG3Ha1yeXnpIGbSil6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901983;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YMeWFQkZKYEyXyKDr6fl05L5+g6tAZ9PjMBQBtEaYpc=;
	b=xMStusw4sRdOje0pDsd1WGi4QwMZkcpUKnYwFXgvao9Wjx7MF6qyzcFihjOSolXrs3jc
	 8SDpUyDPyd3jwCk9BPbtzHYQHKUn70Q2sOVbf72vdX/USggX3F70ae3WxWcm++txu9n2b
	 hGJ5GTQfdkRzakc01b99PJI1KRxy4rDLBE77+vpvvjQ4sm2IInC3OH4Q2bDCuR/zv8cB4
	 yWP5jfwLSGoejXkgQ6E03Y2QdlBJLA5Mhs1xptgd6gEK0xi+u+h5VsCG5PbmErFJDcJsO
	 l1ZqHoJ58GsE2TKsqSapcFa4vucyHb2+pJWtmqzUw1Yz0Sf3H9tuVgwgNnbp5Zi+i1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3FDF1F00A24;
	Thu, 10 Dec 2026 11:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901983;
	bh=YMeWFQkZKYEyXyKDr6fl05L5+g6tAZ9PjMBQBtEaYpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oZVuM8BKPqNEjlaEdXe27JM0/PxOUtM6QfbPg0p1X4TU1FE9D3dyv80gFoaf9b15j
	 iHCN7Jm3J/o/s0WzaTW20FnEiO0BpSG6PGKTIIRAHoWCu0V57KL0p79wUlAJgRBUPD
	 a27kiU2ZdvJIkJKjRtqX9NulwuWSmncGr7xofLUz6z0EeHCIfKMMrHzY0Aa44x6XYJ
	 RqHMO9l68OLt+knoawzVYEjCzQbNb+RMklZt/RmvVCEf/odqGL7HQC56Utu3KTZ296
	 PhRZ2PvNQZWPgOGU7MrKW84NR1MxIFWBKO0MTSB+PGOOV0vE5HrJ4bAf0EWXGVoLwD
	 yr8eQRHYKLnRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A0AA51F9E;
	Thu, 10 Dec 2026 11:26:17 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:47 +0800
Subject: [PATCH RFT v4 12/14] clk: meson: s7: Model the PLL pre-divider as
 a divider clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-meson_refactor_n-v4-12-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
In-Reply-To: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=2297;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=TAyMh5ih0xugv3voJvTII4MZIYYcSa78M73koAr3w1k=;
 b=tRcS8tKIo/F964OMJUbI3gItTv6GTL9hWgjZ1p0mZvg0l3MNUnAk/sS5C3DNxYnxmqU3/GIA4
 RqrlY7vHBP0Am8b8o58F907C/xGhFNahqTOxvswZGNSDp04hUCNOHbC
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/clk/meson/s7-pll.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
index 5b115c3ff35e..1330f7d56742 100644
--- a/drivers/clk/meson/s7-pll.c
+++ b/drivers/clk/meson/s7-pll.c
@@ -38,6 +38,27 @@
 #define HDMIPLL_CTRL3			0x1cc
 #define HDMIPLL_STS			0x1dc
 
+static struct clk_regmap s7_fixed_pll_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = FIXPLL_CTRL0,
+		.shift	= 11,
+		.width	= 5,
+		/*
+		 * The fixed PLL always runs at 2 GHz. The pre-divider is fixed
+		 * to 3 on this SoC, so the PLL input is 8 MHz.
+		 */
+		.flags	= CLK_DIVIDER_ONE_BASED,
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
@@ -50,11 +71,6 @@ static struct clk_regmap s7_fixed_pll_vco = {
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
@@ -69,8 +85,8 @@ static struct clk_regmap s7_fixed_pll_vco = {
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
@@ -631,6 +647,7 @@ static struct clk_regmap s7_hdmi_pll_pix = {
 };
 
 static struct clk_hw *s7_pll_hws[] = {
+	[CLKID_FIXED_PLL_PREDIV]	= &s7_fixed_pll_prediv.hw,
 	[CLKID_FIXED_PLL_VCO]		= &s7_fixed_pll_vco.hw,
 	[CLKID_FIXED_PLL]		= &s7_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]		= &s7_fclk_div2_div.hw,

-- 
2.47.1



