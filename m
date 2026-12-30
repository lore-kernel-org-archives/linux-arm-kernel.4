Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459C3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 19:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gI9fAaB8;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jeCPoZdj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Cc:To:Subject:Message-ID:Date:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F8u0Cf6HI9N1rmrT1428IcvcA6Rv77UGL5Ab0Xk9CvM=; b=gI9fAaB8UXV2SceDPIcu2DWDRm
	5QP3qAxYHPhOMDJV7BypDaVzLfvVIka17vcZVv09GEq4mRiNTmyhMoDcUDENNhZcGnEW2chSnQ314
	ejT29vkprmIkbKkFmwfdifDwXjxOPqkwvhMYpUXVr8jgQAm4J9hqOBOYcDXDk7MuP1LQGcL+/hCkW
	gnHN+KDmHwwf0cdIMS7EnZx8yUtMUgv1KHimiZSXRVc/QcILXgcKeEvwmXYMhcLB/t5UhD8RycCqR
	sHXdy0uulIszKafCTU1ff8rlDjuyeqHYOItwvY0VpDoEGtFuuRNheMahN/H4DJzuIR2Mv1QXYKW2b
	uQTWYR5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizJs-00000006HgF-0gKQ;
	Wed, 30 Dec 2026 19:26:44 +0000
Received: from smtpcmd01-sp1.aruba.it ([62.149.158.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizJj-00000006HaY-13GD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 19:26:40 +0000
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id izJbxqTpXLOpzizJbxL9Fq; Wed, 30 Dec 2026 20:26:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798658788; bh=gtytoDLRzu7ruKQgN9waKCyURQv/VLgwkvMwwxcNDnY=;
	h=From:Date:Subject:To:MIME-Version:Content-Type;
	b=jeCPoZdjkXCrju4VWcz19GzEEfFVORAmeMa5L4TMxnAY8edhabePkBiZ1vJOBcT6s
	 VfGQMslt+1rHTh4AnKfKaBZisnCLwFLUXXP8ketz/8HLPUXeOiWomc0Y196IWtV65X
	 bJ+Y5IqCbzXYiLfX4rHOAy8oBklX/BceLRXEcW4mnVOm/BgZV6dsXZsc6Wdb0RDdMw
	 onLhFo/92k9i2dJwjRIroMsfoGkomw/8kHGiilCZDTgKM2efwPVxFeQzdzP9J0WpvN
	 xOQ8dsvxi9FzmNcYYO4fDrZJu27uP9TXsfNLX2wPJWJOLlmQBZiMh7Yw6W1DdBjJyM
	 JGCvz/n9dkjvA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 30 Dec 2026 20:26:27 +0100
Message-ID: <179865878744.3228316.14019903568936645892@benettiengineering.com>
Subject: [PATCH] clk: sunxi-ng: h616: Fix the gate of the PLL derived 32 KHz
 clock
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfCxsU/Z8s7f0VHmtX7i4oGNDZ+PZiW7ma7fALWFM98+kdqX4ytfmj0ntdrKtDrQmFgRYp4pgELlERiRlze0eu4yQEWdgd4fLHjYJRPaOBFApsCf/Fuvq
 HwRBQHZ3wr1mjU/cQhkgdncVpcCGW9sOAc2FRU4TGuqFIAJyQuAfG9unJMh6uWEtxSbthtk4FOOcXb11GWv+gtOxMJNWSGaCx+IWwzZ28RhilvndQ2SmaR4p
 rfec6lhlWORiUh28hBKLShFK703ys5I9p8U12WiILGj4cIpd441by9heJ+WBw2rR4aBfJMZO6LZL04v8EsyrS9VkoELKWWxg42dL8eo66vebhzJ/OBNl98yJ
 TRrUAJe9UrzIiJ83M66Fmjrq+yc2zNXA3Ogl0sU8ogKybxluH/kg4b4fFAYHyUOVNb3TIPr+sh1KQKpKp1DytWw04FUsY8yQDiTlj/RXm7ZGcpKOdMr8/NC1
 epnRJ7+wUNXDB2gZX+LdJ1ZrNU6iiMl/GcUgfQstaU3oS3GxQop3g9hfI3eilHJzGX/GdmoeRuhj96i45A9qAmT/i4y5xAbRmy5K1jjSB4RmAImYS5Uq9YNC
 pEcUANL2XlazvamirFqH80gC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112635_776000_11037590 
X-CRM114-Status: GOOD (  11.33  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pll-system-32k is described as a fixed factor clock, but the hardware
gates it: bit 30 of the HDMI CEC clock register switches the 32 KHz
output of PLL_PERIPH0(2X). The bit is only set as part of the hdmi-cec
clock. Without an HDMI driver, a user of pll-system-32k gets no clock,
even though the clock framework reports it as enabled.

This breaks boards which feed a WiFi/Bluetooth module from the 32 KHz
fanout pin (PG10) with this clock as the parent. On the Rongpin PRO-T507
with an AP6236 module, WiFi fails with "HT Avail timeout" and Bluetooth
with "Reset failed (-110)". Both work as soon as bit 30 is set by hand.

Describe pll-system-32k as a gate with a fixed divider, and make it the
parent of hdmi-cec. This leaves only bit 31 as the gate of hdmi-cec, so
that disabling it doesn't stop the 32 KHz clock for the other users.

Fixes: 31ab5169803e ("clk: sunxi-ng: h616: Add PLL derived 32KHz clock")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
index 8f53605eaafa..c123d0d62d42 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
@@ -624,26 +624,15 @@ static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_clk, "hdmi", hdmi_parents, 0xb00,
 
 static SUNXI_CCU_GATE(hdmi_slow_clk, "hdmi-slow", "osc24M", 0xb04, BIT(31), 0);
 
-static const char * const hdmi_cec_parents[] = { "osc32k", "pll-periph0-2x" };
-static const struct ccu_mux_fixed_prediv hdmi_cec_predivs[] = {
-	{ .index = 1, .div = 36621 },
-};
+static const char * const hdmi_cec_parents[] = { "osc32k", "pll-system-32k" };
 
 #define SUN50I_H616_HDMI_CEC_CLK_REG		0xb10
 static struct ccu_mux hdmi_cec_clk = {
-	.enable		= BIT(31) | BIT(30),
-
-	.mux		= {
-		.shift	= 24,
-		.width	= 2,
-
-		.fixed_predivs	= hdmi_cec_predivs,
-		.n_predivs	= ARRAY_SIZE(hdmi_cec_predivs),
-	},
+	.enable		= BIT(31),
+	.mux		= _SUNXI_CCU_MUX(24, 2),
 
 	.common		= {
 		.reg		= 0xb10,
-		.features	= CCU_FEATURE_FIXED_PREDIV,
 		.hw.init	= CLK_HW_INIT_PARENTS("hdmi-cec",
 						      hdmi_cec_parents,
 						      &ccu_mux_ops,
@@ -751,8 +740,10 @@ static const struct clk_hw *pll_periph0_2x_hws[] = {
 	&pll_periph0_2x_clk.hw
 };
 
-static CLK_FIXED_FACTOR_HWS(pll_system_32k_clk, "pll-system-32k",
-			    pll_periph0_2x_hws, 36621, 1, 0);
+/* The gate of this clock is in the HDMI CEC clock register */
+static SUNXI_CCU_GATE_HWS_WITH_PREDIV(pll_system_32k_clk, "pll-system-32k",
+				      pll_periph0_2x_hws, 0xb10, BIT(30),
+				      36621, 0);
 
 static const struct clk_hw *pll_periph1_parents[] = {
 	&pll_periph1_clk.common.hw
@@ -881,6 +872,7 @@ static struct ccu_common *sun50i_h616_ccu_clks[] = {
 	&bus_keyadc_clk.common,
 	&hdmi_clk.common,
 	&hdmi_slow_clk.common,
+	&pll_system_32k_clk.common,
 	&hdmi_cec_clk.common,
 	&bus_hdmi_clk.common,
 	&bus_tcon_top_clk.common,
@@ -907,7 +899,7 @@ static struct clk_hw_onecell_data sun50i_h616_hw_clks = {
 		[CLK_PLL_DDR1]		= &pll_ddr1_clk.common.hw,
 		[CLK_PLL_PERIPH0]	= &pll_periph0_clk.common.hw,
 		[CLK_PLL_PERIPH0_2X]	= &pll_periph0_2x_clk.hw,
-		[CLK_PLL_SYSTEM_32K]	= &pll_system_32k_clk.hw,
+		[CLK_PLL_SYSTEM_32K]	= &pll_system_32k_clk.common.hw,
 		[CLK_PLL_PERIPH1]	= &pll_periph1_clk.common.hw,
 		[CLK_PLL_PERIPH1_2X]	= &pll_periph1_2x_clk.hw,
 		[CLK_PLL_GPU]		= &pll_gpu_clk.common.hw,

base-commit: b5bf2acdefc53631921a0877243bc2c9bf18143e
-- 
2.47.3


